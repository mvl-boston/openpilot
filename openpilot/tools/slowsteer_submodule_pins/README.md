# Minimal PT steer bypass submodule pins (PR #236)

Pins for **000-rdx-slowsteerop** slowsteer delta (one commit per submodule on the rdx base).

## Local diff summary

**openpilot** (`origin/000-rdx-slowsteerop` → `cursor/slowsteer-onto-rdx-d5d4`): `.gitmodules`, `opendbc_repo` / `panda` gitlinks, patch files under this directory.

**opendbc** (`d5303984a` → `2b0b4fa`): 9 files, +635 / −10 — `radar_steer_bypass.py`, honda car/safety, tests.

**panda** (`a59195163` → `d5d9320b`): 2 files, +69 / −1 — `can_common.h`, `fdcan.h` (bus-1 `0xE4` delayed TX).

```bash
git diff origin/000-rdx-slowsteerop...cursor/slowsteer-onto-rdx-d5d4 --stat
cd opendbc_repo && git diff d5303984a..2b0b4fa --stat
cd panda && git diff a59195163..d5d9320b --stat
```

## Submodule commits (on GitHub)

| Repo | Parent (rdx) | Bypass commit | Push ref |
|------|----------------|---------------|----------|
| opendbc | `d5303984a5347bfaa668030cec60ccac30566dbf` | `2b0b4fa76d5d51c8e22bfd6a5934af510570244b` | `cursor/opendbc-pt-bypass-0112-a3b3` |
| panda | `a59195163c32a3a375ea6c86715dc08fd0984c1b` | `d5d9320b3bdb49b20980126ee6889a399b502adf` | `cursor/pt-steer-bypass-comma-base-d5d4` |

Published branches (already on GitHub):

- [opendbc `cursor/opendbc-pt-bypass-0112-a3b3`](https://github.com/mvl-boston/opendbc/tree/cursor/opendbc-pt-bypass-0112-a3b3)
- [panda `cursor/pt-steer-bypass-comma-base-d5d4`](https://github.com/mvl-boston/panda/tree/cursor/pt-steer-bypass-comma-base-d5d4)

After push, `git submodule update` on the openpilot PR branch resolves these SHAs on GitHub.

## Compare & commit links

Submodule compares 404 until the bypass commits are pushed; openpilot links work now.

- [openpilot `000-rdx-slowsteerop`…`cursor/slowsteer-onto-rdx-d5d4`](https://github.com/mvl-boston/openpilot/compare/000-rdx-slowsteerop...cursor/slowsteer-onto-rdx-d5d4)
- [opendbc `d5303984a`…`2b0b4fa`](https://github.com/mvl-boston/opendbc/compare/d5303984a5347bfaa668030cec60ccac30566dbf...2b0b4fa76d5d51c8e22bfd6a5934af510570244b)
- [panda `a59195163`…`d5d9320b`](https://github.com/mvl-boston/panda/compare/a59195163c32a3a375ea6c86715dc08fd0984c1b...d5d9320b3bdb49b20980126ee6889a399b502adf)
- [opendbc commit `2b0b4fa`](https://github.com/mvl-boston/opendbc/commit/2b0b4fa76d5d51c8e22bfd6a5934af510570244b)
- [panda commit `d5d9320b`](https://github.com/mvl-boston/panda/commit/d5d9320b3bdb49b20980126ee6889a399b502adf)
- [PR #236](https://github.com/mvl-boston/openpilot/pull/236)

## Recreate bypass commits from patches (optional)

```bash
cd opendbc_repo && git checkout d5303984a && git am ../openpilot/tools/slowsteer_submodule_pins/opendbc-pt-bypass.patch
cd panda && git checkout a59195163 && git am ../openpilot/tools/slowsteer_submodule_pins/panda-pt-bypass.patch
```

Recreating should yield the same commit SHAs if applied on the same parent trees.