op=brakefault
dbc=brakefault-maker
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=000-mdx-dailydriver
dbc=mdx-dailydriver
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=stopsign
dbc=combined_stop_sign
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=long-tune-bosch-newtest
dbc=combined_long_tune_newpid
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=000-mdx-staging
dbc=combined-honda-spacelab
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=long-tune-bosch
dbc=combined_long_tune_old_finger
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=099-honda-morecars
dbc=combined-honda
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=0101-honda-downtoride
dbc=combined-honda-new
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=wheeljerk-baseline
dbc=wheeljerk-baseline
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=0910-honda-vfof
dbc=combined-honda
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=pilot-test
dbc=canfd-pilot
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=lanelines
dbc=lanelines-test
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=serialtest
dbc=serialtest
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=sp-honda-test
dbc=sp-honda-test
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=ody-sg
dbc=odyssey-singapore
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=rdx-2022
dbc=RDX_2022_new
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=mdx-2022
dbc=mdx-2022
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=mdx-2022-notja
dbc=mdx-2022-notja
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=integra
dbc=integra
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=0101-honda-nevada
dbc=combined-honda-new
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=spacelab-test
dbc=combined-honda-spacelab-serialtest
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=sp-clarity-test
dbc=sp-clarityfix
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=16-crv
dbc=16-crv
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=accord-2025
dbc=accord-2025-finger
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=sp-mdxtest
dbc=sp-mdxhybrid-test
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=sp-mdx-c3test
dbc=sp-mdx-premmr-c3test
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=rlx-test1
dbc=rlx-step21
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=rlx-test2
dbc=rlx-steeronly1
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=crv-sa
dbc=crv-south-africa
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=bosch-c-longfix
dbc=bosch-c-longfix
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=0101-honda-spacelab
dbc=combined-honda-spacelab
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=op-honda-100
dbc=op-honda-100
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=op-honda-100-dev
dbc=op-honda-100-dev
panda=op-honda-100-dev
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b $panda https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
git add panda
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=sp-honda-202508
dbc=sp-honda-202508
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=sp-honda-202612
dbc=sp-honda-202612
panda=sp-honda-202612
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b $panda https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
git add panda
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=sp-honda-dev-2027001
dbc=sp-honda-202612
panda=sp-honda-202612
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b $panda https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
git add panda
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=mtcivichatch
dbc=mtcivichatch
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=peter
dbc=peter
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=steermax
dbc=steermax
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=steermax10
dbc=steermax10
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=steerline
dbc=steerline
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=steermax-c3
dbc=steermax-c3
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=ody-tw
dbc=ody-tw
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=sp-stoptest-202511
dbc=sp-stoptest-202511
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=fit-taiwan
dbc=fit-taiwan
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=sp-nidec-test
dbc=sp-nidec-long
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=rlx-sp-test
dbc=rlx-sp-test
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=rlx-sp-test2
dbc=rlx-sp-test2
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=crvsteer
dbc=minsteerspeed
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=fit-mt
dbc=fit-mt
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=22tlx
dbc=22tlx
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=braketest
dbc=sp-braketest
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=hondae
dbc=hondae
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=crveu
dbc=crveu
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=15accord5
dbc=accordau_new5
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=mdx-2022-brake
dbc=mdx-2022-brake
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=new-lkas-lines
dbc=new-lkas-lines
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=rdxgas
dbc=rdxgas
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=pedal25before
dbc=pedal25before
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=pedal25after
dbc=sp-fix-pedal-sng
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=rdx-2026
dbc=rdx-2026
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=24si
dbc=24si
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=rdxgasop
dbc=rdxgasop
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=steertest
dbc=steertest
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=learn
dbc=learn
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=odyssey-minsteer
dbc=odyssey-minsteer
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=deeprl-honda
dbc=0110-op-honda
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=nbox22
dbc=nbox22
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=brakepressureSP-ci
dbc=brakepressure
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=sp-radtest
dbc=sp-radtest2
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=n
dbc=0111-op-mdx
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=o
dbc=0111-op-mdx
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=25civ
dbc=25civtest
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=boschc
dbc=0111-clear
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=m
dbc=12ksteer
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=mdx-25-alphalong
dbc=canfd-timer
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=26si
dbc=26si-v2
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=21tlx
dbc=tlx-alert
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=20civsi
dbc=20civsi
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=fault-clear
dbc=fault-clear
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=sp-steer
dbc=sp-steer
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=crv-steer
dbc=crv-steer
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=25city
dbc=25city
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=alphatogglesp
dbc=alphatogglesp
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=alphatoggle
dbc=alphatoggle
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=odytest
dbc=odytest
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=0111-op-honda
dbc=0111-op-honda
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=0111-op-honda-dev
dbc=0111-op-honda-dev
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=26civic
dbc=26civic
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=pilottest
dbc=pilottest
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=slowsteer3
dbc=slowsteer3
panda=slowsteer3
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b $panda https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
git add panda
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=000-rdx-slowsteerop
dbc=rdx-slowsteer
panda=cursor/pt-steer-bypass-comma-base-d5d4
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b $panda https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
git add panda
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=000-mdx-sp
dbc=sp-acura-mdx-3g
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=mdx-alphalong-op
dbc=mdx4g-alphalong-op
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=mdx-alphalong-sp
dbc=mdx4g-alphalong-sp
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=jpne
dbc=jpne
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=26civ
dbc=26accord
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=steermax
dbc=steermaxnew
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=accordth
dbc=accordth
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=23tlx
dbc=23tlx
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=18rlx
dbc=18rlxhybrid
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=rlxlead
dbc=cursor/rlx-hud-passthrough-test-0510
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=odyjdm
dbc=odyjdm
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=000-mdx-pedaltest
dbc=mdx-pedaltest
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git reset --hard
git clean -ffdx
fix_gitmodules_shallow
git fetch --all
git switch -f $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=op-steer
dbc=op-steer
panda=op-honda-100-dev
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b $panda https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
git add panda
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=sp-steer
dbc=sp-steer
panda=sp-honda-dev-202608
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b $panda https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
git add panda
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op


op=alphatest
dbc=alphatest
panda=cursor/honda-bosch-radar-long-race-ed2d
fix_gitmodules_shallow(){
[ -f .gitmodules ]||return 0
while IFS= read -r key
do
[ -z "$key" ]&&continue
sect="${key%.path}"
git config -f .gitmodules "${sect}.shallow" true
done < <(git config -f .gitmodules --name-only --get-regexp '^submodule\..*\.path$' 2>/dev/null)
}
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git reset --hard
git clean -ffdx
git checkout HEAD -- .gitmodules
fix_gitmodules_shallow
git fetch --all
git switch $op
git pull
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
rm -rf opendbc_repo
rm -rf opendbc
rm -rf .git/modules/opendbc
rm -rf .git/modules/opendbc_repo
rm -rf panda
rm -rf .git/modules/panda
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null
fix_gitmodules_shallow
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b $panda https://github.com/mvl-boston/panda panda
fix_gitmodules_shallow
git add .gitmodules
git add opendbc_repo
git add panda
fix_gitmodules_shallow
git commit -m "repointing opendbc_repo and panda"
fix_gitmodules_shallow
git submodule sync --recursive
git submodule update --init --recursive --force
fix_gitmodules_shallow
git remote set-url origin git@github.com:mvl-boston/openpilot.git
fix_gitmodules_shallow
git push origin HEAD:$op

