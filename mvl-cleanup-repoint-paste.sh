op=brakefault
dbc=brakefault-maker
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=000-mdx-dailydriver
dbc=mdx-dailydriver
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=stopsign
dbc=combined_stop_sign
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=long-tune-bosch-newtest
dbc=combined_long_tune_newpid
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=000-mdx-staging
dbc=combined-honda-spacelab
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=long-tune-bosch
dbc=combined_long_tune_old_finger
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=099-honda-morecars
dbc=combined-honda
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=0101-honda-downtoride
dbc=combined-honda-new
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=wheeljerk-baseline
dbc=wheeljerk-baseline
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=0910-honda-vfof
dbc=combined-honda
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=pilot-test
dbc=canfd-pilot
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=lanelines
dbc=lanelines-test
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=serialtest
dbc=serialtest
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-honda-test
dbc=sp-honda-test
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=ody-sg
dbc=odyssey-singapore
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rdx-2022
dbc=RDX_2022_new
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=mdx-2022
dbc=mdx-2022
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=mdx-2022-notja
dbc=mdx-2022-notja
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=integra
dbc=integra
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=0101-honda-nevada
dbc=combined-honda-new
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=spacelab-test
dbc=combined-honda-spacelab-serialtest
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-clarity-test
dbc=sp-clarityfix
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=16-crv
dbc=16-crv
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=accord-2025
dbc=accord-2025-finger
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-mdxtest
dbc=sp-mdxhybrid-test
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-mdx-c3test
dbc=sp-mdx-premmr-c3test
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rlx-test1
dbc=rlx-step21
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rlx-test2
dbc=rlx-steeronly1
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=crv-sa
dbc=crv-south-africa
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=bosch-c-longfix
dbc=bosch-c-longfix
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=0101-honda-spacelab
dbc=combined-honda-spacelab
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=op-honda-100
dbc=op-honda-100
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=op-honda-100-dev
dbc=op-honda-100-dev
panda=op-honda-100-dev
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules opendbc_repo panda
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-honda-202508
dbc=sp-honda-202508
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-honda-202612
dbc=sp-honda-202612
panda=sp-honda-202612
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules opendbc_repo panda
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-honda-dev-2027001
dbc=sp-honda-202612
panda=sp-honda-202612
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules opendbc_repo panda
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=mtcivichatch
dbc=mtcivichatch
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=peter
dbc=peter
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=steermax
dbc=steermax
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=steermax10
dbc=steermax10
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=steerline
dbc=steerline
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=steermax-c3
dbc=steermax-c3
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=ody-tw
dbc=ody-tw
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-stoptest-202511
dbc=sp-stoptest-202511
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=fit-taiwan
dbc=fit-taiwan
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-nidec-test
dbc=sp-nidec-long
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rlx-sp-test
dbc=rlx-sp-test
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rlx-sp-test2
dbc=rlx-sp-test2
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=crvsteer
dbc=minsteerspeed
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=fit-mt
dbc=fit-mt
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=22tlx
dbc=22tlx
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=braketest
dbc=sp-braketest
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=hondae
dbc=hondae
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=crveu
dbc=crveu
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=15accord5
dbc=accordau_new5
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=mdx-2022-brake
dbc=mdx-2022-brake
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=new-lkas-lines
dbc=new-lkas-lines
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rdxgas
dbc=rdxgas
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=pedal25before
dbc=pedal25before
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=pedal25after
dbc=sp-fix-pedal-sng
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rdx-2026
dbc=rdx-2026
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=24si
dbc=24si
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rdxgasop
dbc=rdxgasop
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=steertest
dbc=steertest
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=learn
dbc=learn
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=odyssey-minsteer
dbc=odyssey-minsteer
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=deeprl-honda
dbc=0110-op-honda
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=nbox22
dbc=nbox22
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=brakepressureSP-ci
dbc=brakepressure
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-radtest
dbc=sp-radtest2
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=n
dbc=0111-op-mdx
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=o
dbc=0111-op-mdx
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=25civ
dbc=25civtest
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=boschc
dbc=0111-clear
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=m
dbc=12ksteer
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=mdx-25-alphalong
dbc=canfd-timer
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=26si
dbc=26si-v2
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=21tlx
dbc=tlx-alert
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=20civsi
dbc=20civsi
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=fault-clear
dbc=fault-clear
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-steer
dbc=sp-steer
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=crv-steer
dbc=crv-steer
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=25city
dbc=25city
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=alphatogglesp
dbc=alphatogglesp
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=alphatoggle
dbc=alphatoggle
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=odytest
dbc=odytest
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=0111-op-honda
dbc=0111-op-honda
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=0111-op-honda-dev
dbc=0111-op-honda-dev
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=26civic
dbc=26civic
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=pilottest
dbc=pilottest
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=slowsteer3
dbc=slowsteer3
panda=slowsteer3
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules opendbc_repo panda
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=000-rdx-slowsteerop
dbc=rdx-slowsteer
panda=cursor/pt-steer-bypass-comma-base-d5d4
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules opendbc_repo panda
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=000-mdx-sp
dbc=sp-acura-mdx-3g
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=mdx-alphalong-op
dbc=mdx4g-alphalong-op
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=mdx-alphalong-sp
dbc=mdx4g-alphalong-sp
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=jpne
dbc=jpne
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=26civ
dbc=26accord
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=steermax
dbc=steermaxnew
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=accordth
dbc=accordth
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=23tlx
dbc=23tlx
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=18rlx
dbc=18rlxhybrid
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=rlxlead
dbc=cursor/rlx-hud-passthrough-test-0510
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=odyjdm
dbc=odyjdm
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=000-mdx-pedaltest
dbc=mdx-pedaltest
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules opendbc_repo
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=op-steer
dbc=op-steer
panda=op-honda-100-dev
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules opendbc_repo panda
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=sp-steer
dbc=sp-steer
panda=sp-honda-dev-202608
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules opendbc_repo panda
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)


op=alphatest
dbc=alphatest
panda=cursor/honda-bosch-radar-long-race-ed2d
(
set -e
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git fetch --prune origin "$op"
git clean -ffdx
git checkout -f -B "$op" "origin/$op"
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs install --local; git lfs pull; fi
rm -f openpilot/common/tests/fixtures/qrcode_*.npz 2>/dev/null || true
git reset --hard "origin/$op"
if command -v git-lfs >/dev/null; then git lfs pull; fi
test "$(git branch --show-current)" = "$op"
test "$(git rev-parse HEAD)" = "$(git rev-parse "origin/$op")"
git submodule sync --recursive
git submodule deinit -f --all 2>/dev/null || true
git submodule update --init --recursive --force
git submodule foreach --recursive git reset --hard
git submodule foreach --recursive git clean -ffdx
fix_gitmodules_shallow
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null || true
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null || true
fix_gitmodules_shallow
git submodule add --force --name opendbc -b "$dbc" https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b "$panda" https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules opendbc_repo panda
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
test "$(git branch --show-current)" = "$op"
git fetch origin "$op"
git push --force-with-lease="refs/heads/${op}:$(git rev-parse "origin/$op")" origin "HEAD:${op}"
)
