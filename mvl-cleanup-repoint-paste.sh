# mvl-cleanup-repoint-paste.sh — each block must start with REPOINT_PASTE_VER=10
# https://raw.githubusercontent.com/mvl-boston/openpilot/cursor/mvl-cleanup-repoint-script-83de/mvl-cleanup-repoint-paste.sh
op=brakefault
dbc=brakefault-maker
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=000-mdx-dailydriver
dbc=mdx-dailydriver
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=stopsign
dbc=combined_stop_sign
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=long-tune-bosch-newtest
dbc=combined_long_tune_newpid
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=000-mdx-staging
dbc=combined-honda-spacelab
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=long-tune-bosch
dbc=combined_long_tune_old_finger
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=099-honda-morecars
dbc=combined-honda
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=0101-honda-downtoride
dbc=combined-honda-new
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=wheeljerk-baseline
dbc=wheeljerk-baseline
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=0910-honda-vfof
dbc=combined-honda
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=pilot-test
dbc=canfd-pilot
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=lanelines
dbc=lanelines-test
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=serialtest
dbc=serialtest
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-honda-test
dbc=sp-honda-test
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=ody-sg
dbc=odyssey-singapore
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rdx-2022
dbc=RDX_2022_new
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=mdx-2022
dbc=mdx-2022
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=mdx-2022-notja
dbc=mdx-2022-notja
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=integra
dbc=integra
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=0101-honda-nevada
dbc=combined-honda-new
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=spacelab-test
dbc=combined-honda-spacelab-serialtest
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-clarity-test
dbc=sp-clarityfix
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=16-crv
dbc=16-crv
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=accord-2025
dbc=accord-2025-finger
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-mdxtest
dbc=sp-mdxhybrid-test
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-mdx-c3test
dbc=sp-mdx-premmr-c3test
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rlx-test1
dbc=rlx-step21
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rlx-test2
dbc=rlx-steeronly1
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=crv-sa
dbc=crv-south-africa
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=bosch-c-longfix
dbc=bosch-c-longfix
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=0101-honda-spacelab
dbc=combined-honda-spacelab
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=op-honda-100
dbc=op-honda-100
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=op-honda-100-dev
dbc=op-honda-100-dev
REPOINT_PASTE_VER=10
panda=op-honda-100-dev
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
git_nolfs submodule deinit -f panda 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git_nolfs submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc panda
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo and panda"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-honda-202508
dbc=sp-honda-202508
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-honda-202612
dbc=sp-honda-202612
REPOINT_PASTE_VER=10
panda=sp-honda-202612
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
git_nolfs submodule deinit -f panda 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git_nolfs submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc panda
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo and panda"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-honda-dev-2027001
dbc=sp-honda-202612
REPOINT_PASTE_VER=10
panda=sp-honda-202612
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
git_nolfs submodule deinit -f panda 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git_nolfs submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc panda
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo and panda"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=mtcivichatch
dbc=mtcivichatch
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=peter
dbc=peter
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=steermax
dbc=steermax
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=steermax10
dbc=steermax10
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=steerline
dbc=steerline
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=steermax-c3
dbc=steermax-c3
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=ody-tw
dbc=ody-tw
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-stoptest-202511
dbc=sp-stoptest-202511
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=fit-taiwan
dbc=fit-taiwan
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-nidec-test
dbc=sp-nidec-long
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rlx-sp-test
dbc=rlx-sp-test
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rlx-sp-test2
dbc=rlx-sp-test2
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=crvsteer
dbc=minsteerspeed
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=fit-mt
dbc=fit-mt
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=22tlx
dbc=22tlx
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=braketest
dbc=sp-braketest
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=hondae
dbc=hondae
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=crveu
dbc=crveu
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=15accord5
dbc=accordau_new5
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=mdx-2022-brake
dbc=mdx-2022-brake
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=new-lkas-lines
dbc=new-lkas-lines
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rdxgas
dbc=rdxgas
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=pedal25before
dbc=pedal25before
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=pedal25after
dbc=sp-fix-pedal-sng
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rdx-2026
dbc=rdx-2026
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=24si
dbc=24si
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rdxgasop
dbc=rdxgasop
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=steertest
dbc=steertest
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=learn
dbc=learn
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=odyssey-minsteer
dbc=odyssey-minsteer
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=deeprl-honda
dbc=0110-op-honda
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=nbox22
dbc=nbox22
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=brakepressureSP-ci
dbc=brakepressure
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-radtest
dbc=sp-radtest2
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=n
dbc=0111-op-mdx
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=o
dbc=0111-op-mdx
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=25civ
dbc=25civtest
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=boschc
dbc=0111-clear
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=m
dbc=12ksteer
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=mdx-25-alphalong
dbc=canfd-timer
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=26si
dbc=26si-v2
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=21tlx
dbc=tlx-alert
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=20civsi
dbc=20civsi
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=fault-clear
dbc=fault-clear
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-steer
dbc=sp-steer
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=crv-steer
dbc=crv-steer
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=25city
dbc=25city
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=alphatogglesp
dbc=alphatogglesp
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=alphatoggle
dbc=alphatoggle
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=odytest
dbc=odytest
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=0111-op-honda
dbc=0111-op-honda
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=0111-op-honda-dev
dbc=0111-op-honda-dev
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=26civic
dbc=26civic
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=pilottest
dbc=pilottest
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=slowsteer3
dbc=slowsteer3
REPOINT_PASTE_VER=10
panda=slowsteer3
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
git_nolfs submodule deinit -f panda 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git_nolfs submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc panda
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo and panda"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=000-rdx-slowsteerop
dbc=rdx-slowsteer
REPOINT_PASTE_VER=10
panda=cursor/pt-steer-bypass-comma-base-d5d4
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
git_nolfs submodule deinit -f panda 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git_nolfs submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc panda
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo and panda"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=000-mdx-sp
dbc=sp-acura-mdx-3g
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=mdx-alphalong-op
dbc=mdx4g-alphalong-op
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=mdx-alphalong-sp
dbc=mdx4g-alphalong-sp
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=jpne
dbc=jpne
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=26civ
dbc=26accord
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=steermax
dbc=steermaxnew
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=accordth
dbc=accordth
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=23tlx
dbc=23tlx
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=18rlx
dbc=18rlxhybrid
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rlxlead
dbc=cursor/rlx-hud-passthrough-test-0510
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=odyjdm
dbc=odyjdm
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=000-mdx-pedaltest
dbc=mdx-pedaltest
REPOINT_PASTE_VER=10
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=op-steer
dbc=op-steer
REPOINT_PASTE_VER=10
panda=op-honda-100-dev
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
git_nolfs submodule deinit -f panda 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git_nolfs submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc panda
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo and panda"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-steer
dbc=sp-steer
REPOINT_PASTE_VER=10
panda=sp-honda-dev-202608
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
git_nolfs submodule deinit -f panda 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git_nolfs submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc panda
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo and panda"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=alphatest
dbc=alphatest
REPOINT_PASTE_VER=10
panda=cursor/honda-bosch-radar-long-race-ed2d
(
set -e
test "${REPOINT_PASTE_VER:-0}" = 10 || { echo "Stale paste: curl raw mvl-cleanup-repoint-paste.sh — need REPOINT_PASTE_VER=10 on the line after dbc="; exit 1; }
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
export GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 GIT_TERMINAL_PROMPT=0
git_nolfs(){ git -c filter.lfs.process= -c filter.lfs.required=false -c core.hooksPath=/dev/null "$@"; }
rm_leftover_worktree(){
rm -rf sunnypilot sunnypilot/neural_network_data 2>/dev/null || true
}
restore_opendbc_link(){
[ -e opendbc_repo/opendbc ]&&ln -sfn opendbc_repo/opendbc opendbc
}
restore_sunnypilot_tree(){
git_nolfs submodule update --init openpilot/sunnypilot/neural_network_data sunnypilot/neural_network_data -q 2>/dev/null || true
git_nolfs ls-files openpilot/sunnypilot 2>/dev/null | while IFS= read -r f; do case "$f" in *neural_network_data*)continue;;esac;git_nolfs checkout HEAD -- "$f" 2>/dev/null || true;done
}
ensure_clean_worktree(){
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f opendbc 2>/dev/null || true
if ! git_nolfs diff --quiet -- opendbc; then
git_nolfs checkout HEAD -- opendbc 2>/dev/null || restore_opendbc_link
git_nolfs add -f opendbc
fi
test -z "$(git_nolfs status --porcelain)" || { echo "repoint: worktree not clean after relink:"; git_nolfs status; exit 1; }
}
git_nolfs remote set-url origin git@github.com:mvl-boston/openpilot.git
git_nolfs fetch --prune origin "$op"
rm_leftover_worktree
git_nolfs clean -ffdx -q
rm_leftover_worktree
git_nolfs checkout -f -B "$op" "origin/$op"
git_nolfs reset --hard "origin/$op"
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
rm_leftover_worktree
git_nolfs reset --hard "origin/$op"
test "$(git_nolfs branch --show-current)" = "$op"
test "$(git_nolfs rev-parse HEAD)" = "$(git_nolfs rev-parse "origin/$op")"
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
git_nolfs submodule foreach --recursive 'GIT_LFS_SKIP_SMUDGE=1 GIT_LFS_SKIP_PUSH=1 git -c core.hooksPath=/dev/null -c filter.lfs.process= -c filter.lfs.required=false reset --hard'
git_nolfs submodule foreach --recursive git clean -ffdx -q
fix_gitmodules_shallow
git_nolfs submodule deinit -f opendbc_repo 2>/dev/null || true
git_nolfs submodule deinit -f panda 2>/dev/null || true
rm -rf opendbc_repo .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
[ ! -L opendbc ]&&rm -rf opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git_nolfs submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git_nolfs submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
restore_opendbc_link
restore_sunnypilot_tree
git_nolfs add -f .gitmodules opendbc_repo opendbc panda
if ! git_nolfs diff --cached --quiet; then git_nolfs commit -m "repointing opendbc_repo and panda"; else ensure_clean_worktree; fi
fix_gitmodules_shallow
git_nolfs submodule sync --recursive
git_nolfs submodule update --init --recursive --force -q
restore_sunnypilot_tree
ensure_clean_worktree
fix_gitmodules_shallow
test "$(git_nolfs branch --show-current)" = "$op"
git_nolfs fetch origin "$op"
git_nolfs push --force-with-lease="refs/heads/${op}:$(git_nolfs rev-parse "origin/$op")" origin "HEAD:${op}"
)
