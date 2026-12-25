# 1. Context: Package Count Priority

Machine: Arch Linux · KDE Plasma (Wayland)
Verified on: 2026-10-24

## Rule
Prioritize minimizing the number of installed packages, not disk usage.

- If X is 1 package and reuses dependencies already on the system, choose X over Y even if X is 100 MiB and Y is 1 MiB.
- If Y pulls 12 new packages with different dependency trees, avoid it in favor of X.
- Disk space is not a concern. Transitive dependencies and net package count delta are the only things that matter here.
- Prefer single-package replacements over chains of new packages.
- Prefer tools that piggyback off packages already installed.
- There is also a python script compare_package to know the amount of package to install

## Scope
Applies to replacing GUI apps (image viewers, editors, launchers, screenshot tools, file managers, media players, etc). 


# 2.
