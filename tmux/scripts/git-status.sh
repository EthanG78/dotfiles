#!/bin/sh
# Git summary for the tmux status bar.
# Usage: git-status.sh <path>
#
#   main ✓          clean
#   main ●2 +3      2 files staged, 3 files with changes left to stage
#   main !1 +1      1 merge conflict, 1 file left to stage

# --no-optional-locks: don't take index.lock while you run git commands yourself.
git --no-optional-locks -C "${1:-.}" status \
    --porcelain=v2 --branch --untracked-files=normal 2>/dev/null |
awk '
    /^# branch.oid /  { oid = substr($3, 1, 7) }
    /^# branch.head / { branch = $3 }
    /^[12] / {
        if (substr($2, 1, 1) != ".") staged++
        if (substr($2, 2, 1) != ".") unstaged++
    }
    /^\? / { unstaged++ }     # untracked
    /^u /  { conflicts++ }    # unmerged
    END {
        if (branch == "") exit                      # not a git work tree
        if (branch == "(detached)") branch = "@" oid
        out = branch
        if (conflicts) out = out " !" conflicts
        if (staged)    out = out " ●" staged
        if (unstaged)  out = out " +" unstaged
        if (!conflicts && !staged && !unstaged) out = out " ✓"
        print out 
    }'
