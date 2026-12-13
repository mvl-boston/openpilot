git remote set-url origin git@github.com:mvl-boston/openpilot.git
git config pull.rebase true

op=brakefault
dbc=brakefault-maker
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=000-mdx-dailydriver
dbc=mdx-dailydriver
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=stopsign
dbc=combined_stop_sign
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=long-tune-bosch-newtest
dbc=combined_long_tune_newpid
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=000-mdx-staging
dbc=combined-honda-spacelab
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=long-tune-bosch
dbc=combined_long_tune_old_finger
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=099-honda-morecars
dbc=combined-honda
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=0101-honda-downtoride
dbc=combined-honda-new
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=wheeljerk-baseline
dbc=wheeljerk-baseline
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=0910-honda-vfof
dbc=combined-honda
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=pilot-test
dbc=canfd-pilot
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=lanelines
dbc=lanelines-test
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=serialtest
dbc=serialtest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=sp-honda-test
dbc=sp-honda-test
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=ody-sg
dbc=odyssey-singapore
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=rdx-2022
dbc=RDX_2022_new
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=mdx-2022
dbc=mdx-2022
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=mdx-2022-notja
dbc=mdx-2022-notja
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=integra
dbc=integra
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=0101-honda-nevada
dbc=combined-honda-new
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=spacelab-test
dbc=combined-honda-spacelab-serialtest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=sp-clarity-test
dbc=sp-clarityfix
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=16-crv
dbc=16-crv
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=accord-2025
dbc=accord-2025-finger
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=sp-mdxtest
dbc=sp-mdxhybrid-test
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=sp-mdx-c3test
dbc=sp-mdx-premmr-c3test
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=rlx-test1
dbc=rlx-step21
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=rlx-test2
dbc=rlx-steeronly1
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=000-mdx-pedaltest
dbc=mdx-pedaltest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=crv-sa
dbc=crv-south-africa
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=bosch-c-longfix
dbc=bosch-c-longfix
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=0101-honda-spacelab
dbc=combined-honda-spacelab
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=0112-op-honda
dbc=0112-op-honda
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=sp-honda-202508
dbc=sp-honda-202508
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=sp-honda-202607
dbc=sp-honda-202607
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=sp-honda-dev-202608
dbc=sp-honda-dev-202608
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=sp-pedal-fix
dbc=sp-fix-pedal-sng
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=mtcivichatch
dbc=mtcivichatch
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=peter
dbc=peter
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=steermax
dbc=steermax
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=steermax10
dbc=steermax10
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=steerline
dbc=steerline
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=steermax-c3
dbc=steermax-c3
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=ody-tw
dbc=ody-tw
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=sp-stoptest-202511
dbc=sp-stoptest-202511
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=fit-taiwan
dbc=fit-taiwan
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=sp-nidec-test
dbc=sp-nidec-long
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=rlx-sp-test
dbc=rlx-sp-test
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=rlx-sp-test2
dbc=rlx-sp-test2
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=crvsteer
dbc=minsteerspeed
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=fit-mt
dbc=fit-mt
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=22tlx
dbc=22tlx
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=braketest
dbc=sp-braketest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=hondae
dbc=hondae
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=crveu
dbc=crveu
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=15accord5
dbc=accordau_new5
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=mdx-2022-brake
dbc=mdx-2022-brake
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=new-lkas-lines
dbc=new-lkas-lines
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=rdxgas
dbc=rdxgas
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=pedal25before
dbc=pedal25before
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=pedal25after
dbc=sp-fix-pedal-sng
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=rdx-2026
dbc=rdx-2026
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=24si
dbc=24si
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=rdxgasop
dbc=rdxgasop
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=steertest
dbc=steertest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=learn
dbc=learn
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=odyssey-minsteer
dbc=odyssey-minsteer
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=deeprl-honda
dbc=0110-op-honda
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=nbox22
dbc=nbox22
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=26accord
dbc=26accord
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=brakepressureSP-ci
dbc=brakepressure
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=sp-radtest
dbc=sp-radtest2
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=n
dbc=0111-op-mdx
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=o
dbc=0111-op-mdx
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=25civ
dbc=25civtest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=boschc
dbc=0111-clear
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=m
dbc=12ksteer
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=mdx-25-alphalong
dbc=canfd-timer
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=26si
dbc=26si-v2
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=21tlx
dbc=tlx-alert
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=20civsi
dbc=20civsi
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=fault-clear
dbc=fault-clear
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=sp-steer
dbc=sp-steer
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=crv-steer
dbc=crv-steer
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=25city
dbc=25city
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=alphatogglesp
dbc=alphatogglesp
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=alphatoggle
dbc=alphatoggle
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=odytest
dbc=odytest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=0111-op-honda
dbc=0111-op-honda
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=0111-op-honda-dev
dbc=0111-op-honda-dev
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=26civic
dbc=26civic
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=pilottest
dbc=pilottest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=slowsteer1
dbc=slowsteer1
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=slowsteer2
dbc=slowsteer2
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=slowsteer3
dbc=slowsteer1
panda=slowsteer3
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b $panda https://github.com/mvl-boston/panda panda
git commit -m "repointing opendbc_repo and panda" .gitmodules opendbc_repo panda
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=000-rdx-slowsteerop
dbc=rdx-slowsteer
panda=cursor/pt-steer-bypass-comma-base-d5d4
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo panda .git/modules/panda
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.panda 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo
git submodule add --force --name panda -b $panda https://github.com/mvl-boston/panda panda
git commit -m "repointing opendbc_repo and panda" .gitmodules opendbc_repo panda
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=000-mdx-sp
dbc=sp-acura-mdx-3g
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=mdx-alphalong-op
dbc=mdx4g-alphalong-op
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=mdx-alphalong-sp
dbc=mdx4g-alphalong-sp
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=jpne
dbc=jpne
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=26civ
dbc=26accord
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=steermax
dbc=steermaxnew
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=accordth
dbc=accordth
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=23tlx
dbc=23tlx
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=18rlx
dbc=18rlxhybrid
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

op=rlxlead
dbc=rlxlead
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $op && git pull && {
git submodule sync --recursive
git submodule update --init --recursive --force
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $dbc https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git submodule sync --recursive
git submodule update --init --recursive --force
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$op
}

