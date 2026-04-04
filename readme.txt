This is the readme

Git Mini Exercise - 

Part 2 : 
mkdir my-first-repo, cd my-first-repo, git init, touch readme.txt


Part 3 : 
git status
git add readme.txt
git commit -m ""
git log

Part 4 : 
`git status` shows the branch I'm working on and files modified but not staged yet. 

Part 5 : 
- git diff shows the unstaged changes
- git log --oneline shows commit history in one line each

Part 6 : 
1. git branch --all 
6. `git branch`

Part 7 : 
"install.sh"

Part 8 : 
`install.sh` was not on main because branches are independent. 
`git merge feature-script` brought it over. 
Deleted with `git branch -d feature-script`.

Reflection : 
- The version control is useful because it tracks changes and lets you go back if something doesn't bugs
- Staging selects changes, committing saves them permanently.
- Commit regularly to keep track of reasons to change. Add good names too.
- Branches are useful when wanting to keep new work separate from the stable code
