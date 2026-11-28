#!/usr/bin/env bash
# Delete every trace of the opendbc submodule and re-link it cleanly.
#
# Usage:
#   tools/scripts/relink_opendbc_repo.sh [PARENT_BRANCH [OPENDBC_BRANCH]]
#
#   PARENT_BRANCH   existing openpilot branch (default: current branch)
#   OPENDBC_BRANCH  existing opendbc branch   (default: same name as PARENT_BRANCH)
#
# Safe to re-run from any prior state. It either ends in the correct linked
# state (and pushes) or exits non-zero with an "ERROR:" line before pushing.
# Nothing is destroyed: old checkouts, local-only commits and uncommitted
# changes are moved to a backup / backup branch / stash and reported.
#
# Optional environment:
#   OPENDBC_URL       default https://github.com/mvl-boston/opendbc.git
#   PARENT_REMOTE     default origin
#   PUSH=0            commit but do not push
#   COMMIT=0          do not commit or push

set -euo pipefail

SUBMODULE_NAME="opendbc"
SUBMODULE_PATH="opendbc_repo"
OPENDBC_URL="${OPENDBC_URL:-https://github.com/mvl-boston/opendbc.git}"
PARENT_REMOTE="${PARENT_REMOTE:-origin}"
SENTINEL="opendbc/car/__init__.py"
COMMIT="${COMMIT:-1}"
PUSH="${PUSH:-1}"
[[ "$COMMIT" == "1" ]] || PUSH=0

TS="$(date +%Y%m%d-%H%M%S)-$$"
STASH_MSG="relink-opendbc-auto-$TS"
STASHED=0
SUCCESS=0
BACKUP_DIR=""
BACKUP_BRANCH=""

note() { echo "==> $*"; }
warn() { echo "WARNING: $*" >&2; }
die() { echo "ERROR: $*" >&2; exit 1; }

on_exit() {
  local code=$?
  [[ "$SUCCESS" == "1" ]] && return 0
  {
    echo
    echo "Relink FAILED (exit $code). The parent branch was not pushed."
    [[ "$STASHED" == "1" ]] && echo "Your uncommitted changes are in git stash '$STASH_MSG' (restore: git stash pop)."
    [[ -n "$BACKUP_BRANCH" ]] && echo "Your old local commits are on branch '$BACKUP_BRANCH'."
    [[ -n "$BACKUP_DIR" && -d "$BACKUP_DIR" ]] && echo "Old opendbc checkout was kept at: $BACKUP_DIR"
    echo "Fix the ERROR above (usually network/credentials) and simply run the script again."
  } >&2
}
trap on_exit EXIT

retry() {
  local n
  for n in 1 2 3 4; do
    "$@" && return 0
    [[ "$n" == "4" ]] && break
    warn "attempt $n failed: $*; retrying in $((n * 3))s"
    sleep $((n * 3))
  done
  return 1
}

case "$OPENDBC_URL" in
  file://*|/*|./*|../*)
    export GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0="protocol.file.allow" GIT_CONFIG_VALUE_0="always"
    ;;
esac

command -v git >/dev/null 2>&1 || die "git not found"
ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || die "run this inside the openpilot git checkout"
cd "$ROOT"
GIT_DIR_ABS="$(git rev-parse --absolute-git-dir)"

PARENT_BRANCH="${1:-${PARENT_BRANCH:-}}"
if [[ -z "$PARENT_BRANCH" ]]; then
  PARENT_BRANCH="$(git branch --show-current)"
  [[ -n "$PARENT_BRANCH" ]] || die "detached HEAD: pass the parent branch name as the first argument"
fi
OPENDBC_BRANCH="${2:-${OPENDBC_BRANCH:-$PARENT_BRANCH}}"

git check-ref-format --branch "$PARENT_BRANCH" >/dev/null 2>&1 || die "invalid parent branch name: $PARENT_BRANCH"
git check-ref-format --branch "$OPENDBC_BRANCH" >/dev/null 2>&1 || die "invalid opendbc branch name: $OPENDBC_BRANCH"
git remote get-url "$PARENT_REMOTE" >/dev/null 2>&1 || die "git remote '$PARENT_REMOTE' does not exist"

note "openpilot branch: $PARENT_BRANCH ($PARENT_REMOTE)"
note "opendbc branch  : $OPENDBC_BRANCH ($OPENDBC_URL)"

# --------------------------------------------------------------------------
# Remote checks first: fail before touching anything if a branch is missing.
# --------------------------------------------------------------------------
note "checking remotes"
retry git fetch "$PARENT_REMOTE" --prune --quiet || die "cannot fetch $PARENT_REMOTE (network or credentials)"
git show-ref --verify --quiet "refs/remotes/$PARENT_REMOTE/$PARENT_BRANCH" \
  || die "branch '$PARENT_BRANCH' does not exist on $PARENT_REMOTE"

ls_remote_opendbc() { git ls-remote --exit-code --heads "$OPENDBC_URL" "refs/heads/$OPENDBC_BRANCH"; }
REMOTE_LINE="$(retry ls_remote_opendbc 2>/dev/null)" || die "branch '$OPENDBC_BRANCH' not found at $OPENDBC_URL (or the URL is unreachable)"
OPENDBC_TIP="$(echo "$REMOTE_LINE" | awk 'NR==1{print $1}')"

# --------------------------------------------------------------------------
# Unstick git: stale locks, half-finished merge/rebase/etc, unmerged files.
# --------------------------------------------------------------------------
for lock in index.lock HEAD.lock shallow.lock; do
  if [[ -e "$GIT_DIR_ABS/$lock" ]]; then
    pgrep -x git >/dev/null 2>&1 && die "another git process is running; wait for it to finish and re-run"
    warn "removing stale $GIT_DIR_ABS/$lock"
    rm -f "$GIT_DIR_ABS/$lock"
  fi
done
git rebase --abort >/dev/null 2>&1 || true
git merge --abort >/dev/null 2>&1 || true
git cherry-pick --abort >/dev/null 2>&1 || true
git revert --abort >/dev/null 2>&1 || true
git am --abort >/dev/null 2>&1 || true
git bisect reset >/dev/null 2>&1 || true
if [[ -n "$(git ls-files -u)" ]]; then
  git reset -q >/dev/null 2>&1 || true
fi

# --------------------------------------------------------------------------
# Move the old opendbc checkout and git metadata out of the way (not deleted).
# --------------------------------------------------------------------------
related_submodule_names() {
  {
    echo "$SUBMODULE_NAME"
    echo "$SUBMODULE_PATH"
    if [[ -f .gitmodules ]]; then
      git config -f .gitmodules --get-regexp '^submodule\..*\.path$' 2>/dev/null | while read -r key value; do
        if [[ "$value" == "$SUBMODULE_PATH" ]]; then
          key="${key#submodule.}"
          echo "${key%.path}"
        fi
      done
    fi
    if [[ -d "$GIT_DIR_ABS/modules" ]]; then
      ls "$GIT_DIR_ABS/modules" 2>/dev/null | grep -E '^opendbc' || true
    fi
    git config --local --get-regexp '^submodule\..*\.url$' 2>/dev/null | awk '{print $1}' \
      | sed -e 's/^submodule\.//' -e 's/\.url$//' | grep -E '^opendbc' || true
  } | sort -u
}

backup_old_checkout() {
  local name moved=0
  BACKUP_DIR="$GIT_DIR_ABS/opendbc-relink-backups/$TS"
  for name in $(related_submodule_names); do
    if [[ -e "$GIT_DIR_ABS/modules/$name" ]]; then
      mkdir -p "$BACKUP_DIR/modules"
      mv "$GIT_DIR_ABS/modules/$name" "$BACKUP_DIR/modules/$name"
      moved=1
    fi
  done
  if [[ -e "$SUBMODULE_PATH" || -L "$SUBMODULE_PATH" ]]; then
    mkdir -p "$BACKUP_DIR"
    mv "$SUBMODULE_PATH" "$BACKUP_DIR/$SUBMODULE_PATH"
    moved=1
  fi
  if [[ -e opendbc && ! -L opendbc ]]; then
    mkdir -p "$BACKUP_DIR"
    mv opendbc "$BACKUP_DIR/opendbc_root_dir"
    moved=1
  fi
  rm -f opendbc
  if [[ "$moved" == "1" ]]; then
    note "old opendbc state saved in $BACKUP_DIR"
  else
    BACKUP_DIR=""
  fi
  find "$GIT_DIR_ABS/opendbc-relink-backups" -mindepth 1 -maxdepth 1 -mtime +14 -exec rm -rf {} + 2>/dev/null || true
}

purge_registration() {
  local name
  git submodule deinit -f -- "$SUBMODULE_PATH" >/dev/null 2>&1 || true
  git ls-files -z -- "$SUBMODULE_PATH" | xargs -0 -r git update-index --force-remove --
  for name in $(related_submodule_names); do
    git config -f .gitmodules --remove-section "submodule.${name}" >/dev/null 2>&1 || true
    git config --local --remove-section "submodule.${name}" >/dev/null 2>&1 || true
    rm -rf "$GIT_DIR_ABS/modules/$name"
  done
  rm -rf "$SUBMODULE_PATH"
}

backup_old_checkout
git reset -q -- .gitmodules "$SUBMODULE_PATH" >/dev/null 2>&1 || true
git checkout -q -- .gitmodules >/dev/null 2>&1 || true

# --------------------------------------------------------------------------
# Protect unrelated uncommitted work, then align the parent branch.
# --------------------------------------------------------------------------
BEFORE_STASH="$(git rev-parse -q --verify refs/stash || true)"
if [[ -n "$(git status --porcelain --untracked-files=all -- . ":!.gitmodules" ":!${SUBMODULE_PATH}")" ]]; then
  note "stashing your other uncommitted changes"
  git stash push --include-untracked -m "$STASH_MSG" -- . ":!.gitmodules" ":!${SUBMODULE_PATH}" >/dev/null \
    || die "could not stash your uncommitted changes"
  [[ "$(git rev-parse -q --verify refs/stash || true)" != "$BEFORE_STASH" ]] && STASHED=1
fi

REMOTE_PARENT="$PARENT_REMOTE/$PARENT_BRANCH"
if git show-ref --verify --quiet "refs/heads/$PARENT_BRANCH" \
   && ! git merge-base --is-ancestor "$PARENT_BRANCH" "$REMOTE_PARENT"; then
  BACKUP_BRANCH="backup/${PARENT_BRANCH}-$TS"
  git branch "$BACKUP_BRANCH" "$PARENT_BRANCH"
  warn "local $PARENT_BRANCH had commits not on $REMOTE_PARENT; they are kept on branch $BACKUP_BRANCH"
fi
git checkout -q -f -B "$PARENT_BRANCH" "$REMOTE_PARENT"
git branch -q --set-upstream-to="$REMOTE_PARENT" "$PARENT_BRANCH" >/dev/null 2>&1 || true

# --------------------------------------------------------------------------
# Purge and relink.
# --------------------------------------------------------------------------
note "purging old opendbc registration"
purge_registration
[[ -f .gitmodules ]] && [[ -z "$(git config -f .gitmodules --list 2>/dev/null || true)" ]] && : > .gitmodules

link_once() {
  purge_registration
  git submodule add --force --name "$SUBMODULE_NAME" -b "$OPENDBC_BRANCH" "$OPENDBC_URL" "$SUBMODULE_PATH" >/dev/null
}
note "cloning opendbc"
retry link_once || die "could not clone $OPENDBC_URL (network or credentials)"

git submodule sync -q -- "$SUBMODULE_PATH"
retry git submodule update --init --recursive -q -- "$SUBMODULE_PATH" || die "submodule update failed"
retry git -C "$SUBMODULE_PATH" fetch -q origin "$OPENDBC_BRANCH" || die "fetch of opendbc failed"
git -C "$SUBMODULE_PATH" checkout -q -f -B "$OPENDBC_BRANCH" "origin/$OPENDBC_BRANCH"
git -C "$SUBMODULE_PATH" branch -q --set-upstream-to="origin/$OPENDBC_BRANCH" "$OPENDBC_BRANCH"
git add -- .gitmodules "$SUBMODULE_PATH"
ln -sfn "$SUBMODULE_PATH/opendbc" opendbc

# --------------------------------------------------------------------------
# Verify the final state mechanically.
# --------------------------------------------------------------------------
note "verifying"
[[ "$(git branch --show-current)" == "$PARENT_BRANCH" ]] || die "not on parent branch $PARENT_BRANCH"

paths="$(git config -f .gitmodules --get-regexp '^submodule\..*\.path$' | awk -v p="$SUBMODULE_PATH" '$2==p{print $1}')"
[[ "$paths" == "submodule.${SUBMODULE_NAME}.path" ]] || die ".gitmodules must have exactly one '$SUBMODULE_NAME' entry for $SUBMODULE_PATH (found: ${paths:-none})"
[[ "$(git config -f .gitmodules --get "submodule.${SUBMODULE_NAME}.url")" == "$OPENDBC_URL" ]] || die ".gitmodules url is wrong"
[[ "$(git config -f .gitmodules --get "submodule.${SUBMODULE_NAME}.branch")" == "$OPENDBC_BRANCH" ]] || die ".gitmodules branch is wrong"
[[ "$(git config --local --get "submodule.${SUBMODULE_NAME}.url" || true)" == "$OPENDBC_URL" ]] || die ".git/config is not registered for the submodule"

index_line="$(git ls-files --stage -- "$SUBMODULE_PATH")"
[[ "$(echo "$index_line" | awk '{print $1}')" == "160000" ]] || die "$SUBMODULE_PATH is not staged as a submodule"
index_sha="$(echo "$index_line" | awk '{print $2}')"
sub_head="$(git -C "$SUBMODULE_PATH" rev-parse HEAD)"
[[ "$sub_head" == "$index_sha" ]] || die "staged commit does not match the checked-out opendbc commit"
[[ "$sub_head" == "$OPENDBC_TIP" ]] || die "linked opendbc commit ${sub_head:0:9} is not the tip of $OPENDBC_BRANCH (${OPENDBC_TIP:0:9}); remote moved, re-run"
[[ "$(git -C "$SUBMODULE_PATH" branch --show-current)" == "$OPENDBC_BRANCH" ]] || die "opendbc checkout is not on $OPENDBC_BRANCH"
[[ -z "$(git -C "$SUBMODULE_PATH" status --porcelain)" ]] || die "opendbc checkout is not clean"
[[ -f "$SUBMODULE_PATH/$SENTINEL" ]] || die "$SUBMODULE_PATH/$SENTINEL is missing (wrong repository?)"
[[ -f "$SENTINEL" ]] || die "root 'opendbc' symlink does not resolve"
case "$(git submodule status -- "$SUBMODULE_PATH" | cut -c1)" in
  " "|"+") ;;
  *) die "git submodule status reports a problem: $(git submodule status -- "$SUBMODULE_PATH")" ;;
esac

# --------------------------------------------------------------------------
# Commit and push.
# --------------------------------------------------------------------------
if [[ "$COMMIT" == "1" ]]; then
  if git diff --cached --quiet -- .gitmodules "$SUBMODULE_PATH"; then
    note "parent branch already has this exact link; nothing to commit"
  else
    git commit -q -m "Link opendbc_repo to ${OPENDBC_BRANCH} (${sub_head:0:9})" -- .gitmodules "$SUBMODULE_PATH"
    note "committed: opendbc $OPENDBC_BRANCH @ ${sub_head:0:9}"
  fi
  if [[ "$PUSH" == "1" ]]; then
    retry git push -q -u "$PARENT_REMOTE" "$PARENT_BRANCH" \
      || die "push of $PARENT_BRANCH failed (credentials, or the remote changed); the commit is saved locally, re-run the script"
    note "pushed $PARENT_REMOTE/$PARENT_BRANCH"
  fi
fi

if [[ "$STASHED" == "1" ]]; then
  git stash pop -q || warn "could not re-apply your stash automatically; run: git stash pop"
  STASHED=0
fi

SUCCESS=1
note "SUCCESS: openpilot $PARENT_BRANCH -> opendbc $OPENDBC_BRANCH @ ${sub_head:0:9}"
