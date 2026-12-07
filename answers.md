# DevOps Assignment 1

## Part 1, Task 1
Explanation:
Two major problems in this setup are long release cycles (waiting three months to deploy creates large, high-risk batches and delays user feedback) and organizational silos with a blame culture (developers and operations work separately and point fingers when releases fail). DevOps fixes slow releases by automating builds, tests, and deployments through CI/CD pipelines so smaller changes ship frequently, and fixes silos and blame by promoting shared ownership across the full lifecycle along with blameless post-mortems focused on improving the process.

## Part 1, Task 2
Explanation:
The eight stages of the DevOps lifecycle in order and a free tool used at each stage are:
1. Plan - GitHub Issues
2. Code - Git
3. Build - GitHub Actions
4. Test - GitHub Actions (with Pytest / JUnit)
5. Release - GitHub Releases
6. Deploy - Docker
7. Operate - systemd
8. Monitor - journalctl

## Part 1, Task 3
Explanation:
- Culture: Hold quick blameless retrospectives after failed builds or lab errors so teammates learn openly without fear of blame.
- Automation: Set up automated testing and linting workflows on every push so code quality is checked automatically.
- Lean: Break work into small pull requests and limit work-in-progress tasks so features finish faster without bottlenecks.
- Measurement: Track deployment frequency, build pass rates, and lead time for changes across team milestones.
- Sharing: Document setup steps clearly in README.md and share troubleshooting notes in a shared tips folder.

## Part 1, Task 4
Explanation:
(a) The four DORA metrics are Deployment Frequency and Lead Time for Changes (which measure speed), and Change Failure Rate and Failed Deployment Recovery Time / Mean Time to Restore (which measure stability).
(b)
- An automated test that fails a push within minutes -> Feedback
- A blameless review after an outage -> Continual learning
- Releasing small changes every day instead of one big release every quarter -> Flow

## Part 3, Task 1
Commands: 
mkdir -p ~/devops-assignment-1/screenshots ~/devops-assignment-1/scripts
cd ~/devops-assignment-1
git init -b main
git config user.name "Hasnain Mehdi"
git config user.email "hasnainnmehdii110@gmail.com"
git config user.name
git config user.email

Output:

Hasnain Mehdi
hasnainnmehdii110@gmail.com

Explanation:
Created the assignment directory along with screenshots and scripts subfolders, initialized a new Git repository on the main branch, and configured my Git author name and email.

## Part 3, Task 2
Commands:
printf "*.log\ntmp/\n.env\n" > .gitignore
echo "# DevOps Assignment 1" > README.md
mkdir -p tmp
touch tmp/test.txt server.log .env
git status

Output:

On branch main

No commits yet

Untracked files:
(use "git add ..." to include in what will be committed)
.gitignore
README.md

nothing added to commit but untracked files present (use "git add" to track)


Explanation:
Created a .gitignore file to exclude *.log, tmp/, and .env, added README.md, created sample ignored files and folders, and verified with git status that Git ignores them and only tracks the intended repository files.
