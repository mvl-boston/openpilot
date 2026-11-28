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
git push origin HEAD:brakefault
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
git push origin HEAD:000-mdx-dailydriver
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
git push origin HEAD:stopsign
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
git push origin HEAD:long-tune-bosch-newtest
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
git push origin HEAD:000-mdx-staging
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
git push origin HEAD:long-tune-bosch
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
git push origin HEAD:099-honda-morecars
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
git push origin HEAD:0101-honda-downtoride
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
git push origin HEAD:wheeljerk-baseline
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
git push origin HEAD:0910-honda-vfof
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
git push origin HEAD:pilot-test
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
git push origin HEAD:lanelines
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
git push origin HEAD:serialtest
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
git push origin HEAD:sp-honda-test
}

P=master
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
git push origin HEAD:ody-sg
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
git push origin HEAD:rdx-2022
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
git push origin HEAD:mdx-2022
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
git push origin HEAD:mdx-2022-notja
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
git push origin HEAD:integra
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
git push origin HEAD:0101-honda-nevada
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
git push origin HEAD:spacelab-test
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
git push origin HEAD:sp-clarity-test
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
git push origin HEAD:16-crv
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
git push origin HEAD:accord-2025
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
git push origin HEAD:sp-mdxtest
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
git push origin HEAD:sp-mdx-c3test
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
git push origin HEAD:rlx-test1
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
git push origin HEAD:rlx-test2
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
git push origin HEAD:000-mdx-pedaltest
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
git push origin HEAD:ody-sg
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
git push origin HEAD:crv-sa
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
git push origin HEAD:bosch-c-longfix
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
git push origin HEAD:0101-honda-spacelab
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
git push origin HEAD:0112-op-honda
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
git push origin HEAD:sp-honda-202508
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
git push origin HEAD:sp-honda-202607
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
git push origin HEAD:sp-honda-dev-202608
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
git push origin HEAD:sp-pedal-fix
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
git push origin HEAD:mtcivichatch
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
git push origin HEAD:peter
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
git push origin HEAD:steermax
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
git push origin HEAD:steermax10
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
git push origin HEAD:steerline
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
git push origin HEAD:steermax-c3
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
git push origin HEAD:ody-tw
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
git push origin HEAD:sp-stoptest-202511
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
git push origin HEAD:fit-taiwan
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
git push origin HEAD:sp-nidec-test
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
git push origin HEAD:rlx-sp-test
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
git push origin HEAD:rlx-sp-test2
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
git push origin HEAD:crvsteer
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
git push origin HEAD:fit-mt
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
git push origin HEAD:22tlx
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
git push origin HEAD:braketest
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
git push origin HEAD:hondae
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
git push origin HEAD:crveu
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
git push origin HEAD:15accord5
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
git push origin HEAD:mdx-2022-brake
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
git push origin HEAD:new-lkas-lines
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
git push origin HEAD:rdxgas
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
git push origin HEAD:pedal25before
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
git push origin HEAD:pedal25after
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
git push origin HEAD:rdx-2026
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
git push origin HEAD:24si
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
git push origin HEAD:rdxgasop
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
git push origin HEAD:steertest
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
git push origin HEAD:learn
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
git push origin HEAD:odyssey-minsteer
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
git push origin HEAD:deeprl-honda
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
git push origin HEAD:nbox22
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
git push origin HEAD:26accord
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
git push origin HEAD:brakepressureSP-ci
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
git push origin HEAD:sp-radtest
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
git push origin HEAD:n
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
git push origin HEAD:o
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
git push origin HEAD:25civ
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
git push origin HEAD:boschc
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
git push origin HEAD:m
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
git push origin HEAD:mdx-25-alphalong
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
git push origin HEAD:26si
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
git push origin HEAD:27hrv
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
git push origin HEAD:21tlx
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
git push origin HEAD:20civsi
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
git push origin HEAD:fault-clear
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
git push origin HEAD:sp-steer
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
git push origin HEAD:crv-steer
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
git push origin HEAD:25city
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
git push origin HEAD:alphatogglesp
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
git push origin HEAD:alphatoggle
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
git push origin HEAD:odytest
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
git push origin HEAD:0111-op-honda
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
git push origin HEAD:0111-op-honda-dev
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
git push origin HEAD:26civic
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
git push origin HEAD:pilottest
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
git push origin HEAD:slowsteer1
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
git push origin HEAD:slowsteer2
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
git push origin HEAD:000-mdx-sp
}
