git remote set-url origin git@github.com:mvl-boston/openpilot.git
git config pull.rebase true

P=brakefault
D=brakefault-maker
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=000-mdx-dailydriver
D=mdx-dailydriver
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=stopsign
D=combined_stop_sign
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=long-tune-bosch-newtest
D=combined_long_tune_newpid
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=000-mdx-staging
D=combined-honda-spacelab
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=long-tune-bosch
D=combined_long_tune_old_finger
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=099-honda-morecars
D=combined-honda
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=0101-honda-downtoride
D=combined-honda-new
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=wheeljerk-baseline
D=wheeljerk-baseline
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=0910-honda-vfof
D=combined-honda
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=pilot-test
D=canfd-pilot
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=lanelines
D=lanelines-test
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=serialtest
D=serialtest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=sp-honda-test
D=sp-honda-test
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=ody-sg
D=odyssey-singapore
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=rdx-2022
D=RDX_2022_new
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=mdx-2022
D=mdx-2022
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=mdx-2022-notja
D=mdx-2022-notja
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=integra
D=integra
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=0101-honda-nevada
D=combined-honda-new
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=spacelab-test
D=combined-honda-spacelab-serialtest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=sp-clarity-test
D=sp-clarityfix
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=16-crv
D=16-crv
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=accord-2025
D=accord-2025-finger
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=sp-mdxtest
D=sp-mdxhybrid-test
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=sp-mdx-c3test
D=sp-mdx-premmr-c3test
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=rlx-test1
D=rlx-step21
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=rlx-test2
D=rlx-steeronly1
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=000-mdx-pedaltest
D=mdx-pedaltest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=ody-sg
D=test-sg
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=crv-sa
D=crv-south-africa
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=bosch-c-longfix
D=bosch-c-longfix
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=0101-honda-spacelab
D=combined-honda-spacelab
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=0112-op-honda
D=0112-op-honda
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=sp-honda-202508
D=sp-honda-202508
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=sp-honda-202607
D=sp-honda-202607
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=sp-honda-dev-202608
D=sp-honda-dev-202608
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=sp-pedal-fix
D=sp-fix-pedal-sng
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=mtcivichatch
D=mtcivichatch
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=peter
D=peter
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=steermax
D=steermax
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=steermax10
D=steermax10
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=steerline
D=steerline
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=steermax-c3
D=steermax-c3
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=ody-tw
D=ody-tw
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=sp-stoptest-202511
D=sp-stoptest-202511
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=fit-taiwan
D=fit-taiwan
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=sp-nidec-test
D=sp-nidec-long
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=rlx-sp-test
D=rlx-sp-test
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=rlx-sp-test2
D=rlx-sp-test2
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=crvsteer
D=minsteerspeed
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=fit-mt
D=fit-mt
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=22tlx
D=22tlx
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=braketest
D=sp-braketest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=hondae
D=hondae
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=crveu
D=crveu
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=15accord5
D=accordau_new5
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=mdx-2022-brake
D=mdx-2022-brake
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=new-lkas-lines
D=new-lkas-lines
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=rdxgas
D=rdxgas
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=pedal25before
D=pedal25before
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=pedal25after
D=sp-fix-pedal-sng
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=rdx-2026
D=rdx-2026
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=24si
D=24si
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=rdxgasop
D=rdxgasop
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=steertest
D=steertest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=learn
D=learn
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=odyssey-minsteer
D=odyssey-minsteer
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=deeprl-honda
D=0110-op-honda
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=nbox22
D=nbox22
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=26accord
D=26accord
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=brakepressureSP-ci
D=brakepressure
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=sp-radtest
D=sp-radtest2
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=n
D=0111-op-mdx
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=o
D=0111-op-mdx
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=25civ
D=25civtest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=boschc
D=0111-clear
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=m
D=12ksteer
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=mdx-25-alphalong
D=canfd-timer
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=26si
D=26si-v2
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=27hrv
D=27hrv
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=21tlx
D=tlx-alert
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=20civsi
D=20civsi
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=fault-clear
D=fault-clear
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=sp-steer
D=sp-steer
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=crv-steer
D=crv-steer
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=25city
D=25city
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=alphatogglesp
D=alphatogglesp
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=alphatoggle
D=alphatoggle
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=odytest
D=odytest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=0111-op-honda
D=0111-op-honda
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=0111-op-honda-dev
D=0111-op-honda-dev
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=26civic
D=26civic
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=pilottest
D=pilottest
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=slowsteer1
D=slowsteer1
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=slowsteer2
D=slowsteer2
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}

P=000-mdx-sp
D=sp-acura-mdx-3g
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git reset -q
git checkout HEAD -- .gitmodules
git fetch --all
git switch $P && git pull && {
rm -rf opendbc_repo opendbc .git/modules/opendbc .git/modules/opendbc_repo
git checkout HEAD -- opendbc 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc_repo 2>/dev/null
git config -f .gitmodules --remove-section submodule.opendbc 2>/dev/null
git submodule add --force --name opendbc -b $D https://github.com/mvl-boston/opendbc opendbc_repo && git commit -m "repointing opendbc_repo" .gitmodules opendbc_repo
git remote set-url origin git@github.com:mvl-boston/openpilot.git
git push origin HEAD:$P
}
