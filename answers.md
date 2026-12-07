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

## Part 3, Task 3
Commands:
git checkout -b feature/part3
echo "Branch workflow added." >> README.md
git add README.md
git commit -m "Part 3 (task 3): Add feature branch update to README"

Output:
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ cd ~/devops-assignment-1
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ git checkout -b feature/part3
Switched to a new branch 'feature/part3'
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ echo "Branch workflow added." >> README.md
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ git add README.md
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ git commit -m "Part 3 (task 3): Add feature branch update to README"
[feature/part3 49ac4eb] Part 3 (task 3): Add feature branch update to README
 1 file changed, 1 insertion(+)


Explanation:
Created and switched to a new Git branch named feature/part3 so changes could be developed in isolation from main, appended a line to README.md, staged the file with git add, and recorded the change with git commit.

## Part 3, Task 4
Commands:
git checkout main
git merge feature/part3 --no-ff -m "Part 3 (task 4): Merge feature/part3 into main"
git log --oneline --graph

Output:
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ git checkout main
Switched to branch 'main'
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ git merge feature/part3 --no-ff -m "Part 3 (task 4): Merge feature/part3 into main"
Merge made by the 'ort' strategy.
 README.md | 1 +
 1 file changed, 1 insertion(+)
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ git log --oneline --graph
*   3f4f20e (HEAD -> main) Part 3 (task 4): Merge feature/part3 into main
|\
| * 49ac4eb (feature/part3) Part 3 (task 3): Add feature branch update to README
|/
* 132076d Part 2: Linux CLI tasks and screenshots
* 068d8ba Part 1 and Part 3 (tasks 1-2): DevOps concepts, repo setup, and gitignore

Explanation:
Switched back to the main branch, merged feature/part3 using --no-ff to preserve a clear merge commit in history, and verified the branch and merge history using git log --oneline --graph.


## Part 2, Task 1

Commands:
cd ~
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux

Output:
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ cd ~
hasnain@DESKTOP-LTQGLH0:~$ mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
hasnain@DESKTOP-LTQGLH0:~$ ls -R ~/assignment/linux
/home/hasnain/assignment/linux:
data

/home/hasnain/assignment/linux/data:
archive  reports

/home/hasnain/assignment/linux/data/archive:

/home/hasnain/assignment/linux/data/reports:

Explanation:
Created the nested directories data/reports and data/archive under ~/assignment/linux using mkdir -p and listed the directory tree with ls -R.

## Part 2, Task 2

Commands:
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l report.txt run.sh

Output:
-rw-r----- 1 hasnain hasnain 0 Dec  7 21:02 report.txt
-rwxr-xr-- 1 hasnain hasnain 0 Dec  7 21:02 run.sh

screenshot:
screenshots/p2t2.png

Explanation:
Used mode 640 (rw-r-----) for report.txt so the owner (6 = read+write) can read and modify it, group members (4 = read) can only read it, and others (0) have no access. Used mode 754 (rwxr-xr--) for run.sh so the owner (7 = read+write+execute) has full permissions including execution, group members (5 = read+execute) can read and run it, and others (4 = read) can only read it.

## Part 2, Task 3

Commands:
cd ~/assignment/linux
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep 'ERROR' server.log | wc -l
grep 'WARN' server.log | wc -l
grep 'ERROR' server.log | grep 'disk'

Output:
hasnain@DESKTOP-LTQGLH0:~/assignment/linux$ grep 'ERROR' server.log | wc -l
5
hasnain@DESKTOP-LTQGLH0:~/assignment/linux$ grep 'WARN' server.log | wc -l
2
hasnain@DESKTOP-LTQGLH0:~/assignment/linux$ grep 'ERROR' server.log | grep 'disk'
ERROR disk full
ERROR disk full
ERROR disk full

Explanation:
Wrote the sample log entries to server.log, piped grep matches into wc -l to count ERROR lines (3) and WARN lines (2), and chained grep commands to filter lines containing both ERROR and disk.

## Part 2, Task 4

Commands:
sleep 600 &ps -fp $!kill $!
sleep 600 &
PID2=$!kill -9 $PID2

Output:
hasnain@DESKTOP-LTQGLH0:~/assignment/linux$ sleep 600 &
[1] 1217
hasnain@DESKTOP-LTQGLH0:~/assignment/linux$ ps -fp $!
UID          PID    PPID  C STIME TTY          TIME CMD
hasnain     1217     361  0 21:05 pts/0    00:00:00 sleep 600
hasnain@DESKTOP-LTQGLH0:~/assignment/linux$ kill $!
[1]+  Terminated                 sleep 600
hasnain@DESKTOP-LTQGLH0:~/assignment/linux$ sleep 600 &
[1] 1246
hasnain@DESKTOP-LTQGLH0:~/assignment/linux$ PID2=$!
hasnain@DESKTOP-LTQGLH0:~/assignment/linux$ kill -9 $PID2
[1]+  Killed                     sleep 600

screenshot:
screenshots/p2t4.png

Explanation:
Plain kill sends SIGTERM so the process can exit cleanly and perform cleanup, whereas kill -9 sends SIGKILL which forces immediate termination by the kernel without cleanup. Use plain kill first for normal shutdowns, and reserve kill -9 for stuck or unresponsive processes that ignore SIGTERM.

## Part 2, Task 5

Commands:
whoami
groups
sudo apt update

Output:
hasnain@DESKTOP-LTQGLH0:~/assignment/linux$ whoami
hasnain
hasnain@DESKTOP-LTQGLH0:~/assignment/linux$ groups
hasnain adm dialout cdrom floppy sudo audio dip video plugdev users netdev
hasnain@DESKTOP-LTQGLH0:~/assignment/linux$ sudo apt update
[sudo: authenticate] Password:
Fetched 5261 kB in 5s (1163 kB/s)
90 packages can be upgraded. Run 'apt list --upgradable' to see them.

Explanation:
Running commands with sudo grants elevated privileges only for that specific action rather than keeping a permanent root shell where accidental commands or typos could damage the whole system. It also helps trace privileged actions and encourages safer day-to-day operation as a normal user.


## Part 4, Task 1
Commands:
cd ~/devops-assignment-1
cat << 'EOF' > scripts/health_check.sh
#!/usr/bin/env bash
set -euo pipefail

echo "=== System & Repo Health Check ==="
echo "User: $(whoami)"
echo "Date: $(date)"
echo "Current Directory: $(pwd)"
echo "Git Branch: $(git rev-parse --abbrev-ref HEAD)"
echo "Latest Commit: $(git log -1 --oneline)"
EOF
chmod +x scripts/health_check.sh
./scripts/health_check.sh

Output:
=== System & Repo Health Check ===
User: hasnain
Date: Mon Dec  7 22:05:34 PKT 2026
Current Directory: /home/hasnain/devops-assignment-1
Git Branch: main
Latest Commit: 268050f Part 3 (tasks 3-4): Document branching and merge in answers.md

Explanation:
Created an executable Bash script at scripts/health_check.sh with set -euo pipefail so errors and unset variables stop execution immediately, made it executable with chmod +x, and ran it to verify user, timestamp, working directory, active Git branch, and latest commit.

## Part 4, Task 2
Commands:
cd ~/devops-assignment-1cat << 'EOF' > scripts/backup_repo.sh#!/usr/bin/env bashset -euo pipefailBACKUP_DIR="/tmp/devops-backups"mkdir -p "$BACKUP_DIR"TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_NAME="devops-assignment-1_${TIMESTAMP}.tar.gz"tar -czf "${BACKUP_DIR}/${ARCHIVE_NAME}"--exclude=".git".echo "Backup created: ${BACKUP_DIR}/${ARCHIVE_NAME}"ls -lh "$BACKUP_DIR"EOFchmod +x scripts/backup_repo.sh./scripts/backup_repo.sh

Output:

Backup created: /tmp/devops-backups/devops-assignment-1_20261207_224202.tar.gz
total 80K
-rw-r--r-- 1 hasnain hasnain 78K Dec  7 22:42 devops-assignment-1_20261207_224202.tar.gz

Explanation:
Created a second Bash automation script at scripts/backup_repo.sh that generates a timestamped .tar.gz backup of the project files under /tmp/devops-backups while excluding .git, made it executable with chmod +x, and ran it to verify the archive creation.

## Part 4, Task 3
Commands:
cd ~/devops-assignment-1
cat << 'EOF' > scripts/cleanup_tmp.sh
#!/usr/bin/env bash
set -euo pipefail

BACKUP_DIR="/tmp/devops-backups"
mkdir -p "$BACKUP_DIR"

echo "Current backups in $BACKUP_DIR:"
ls -1t "$BACKUP_DIR" 2>/dev/null || true

Remove older backups and keep only the latest archive
ls -1t "$BACKUP_DIR"/*.tar.gz 2>/dev/null | tail -n +2 | xargs -r rm -f

echo "Remaining backups after cleanup:"
ls -lh "$BACKUP_DIR"
EOF
chmod +x scripts/cleanup_tmp.sh
./scripts/cleanup_tmp.sh

Output:

Backup created: /tmp/devops-backups/devops-assignment-1_20261207_224202.tar.gz
total 80K
-rw-r--r-- 1 hasnain hasnain 78K Dec  7 22:42 devops-assignment-1_20261207_224202.tar.gz
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ cp /mnt/c/Users/hasna/OneDrive/Desktop/answers.md ~/devops-assignment-1/answers.md
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ git add scripts/backup_repo.sh answers.md
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ git commit -m "Part 4 (task 2): Add backup_repo script and document in answers.md"
[main f7519ca] Part 4 (task 2): Add backup_repo script and document in answers.md
 2 files changed, 24 insertions(+)
 create mode 100755 scripts/backup_repo.sh
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ git status
On branch main
Your branch is ahead of 'origin/main' by 1 commit.
  (use "git push" to publish your local commits)

nothing to commit, working tree clean
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ git push origin main
Username for 'https://github.com': Hasnainmehdii
Password for 'https://Hasnainmehdii@github.com':
Enumerating objects: 8, done.
Counting objects: 100% (8/8), done.
Delta compression using up to 4 threads
Compressing objects: 100% (5/5), done.
Writing objects: 100% (5/5), 1.14 KiB | 166.00 KiB/s, done.
Total 5 (delta 2), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (2/2), completed with 2 local objects.
To https://github.com/Hasnainmehdii/devops-assignment-1.git
   173ca82..f7519ca  main -> main
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ cat << 'EOF' > scripts/cleanup_tmp.sh
> #!/usr/bin/env bash
> set -euo pipefail
> BACKUP_DIR="/tmp/devops-backups"
> mkdir -p "$BACKUP_DIR"
> echo "Current backups in $BACKUP_DIR:"
> ls -1t "$BACKUP_DIR" 2>/dev/null || true
> # Remove older backups and keep only the latest archive
> ls -1t "$BACKUP_DIR"/*.tar.gz 2>/dev/null | tail -n +2 | xargs -r rm -f
> echo "Remaining backups after cleanup:"
> ls -lh "$BACKUP_DIR"
> EOF
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ chmod +x scripts/cleanup_tmp.sh
hasnain@DESKTOP-LTQGLH0:~/devops-assignment-1$ ./scripts/cleanup_tmp.sh
Current backups in /tmp/devops-backups:
devops-assignment-1_20261207_224202.tar.gz
Remaining backups after cleanup:
total 80K
-rw-r--r-- 1 hasnain hasnain 78K Dec  7 22:42 devops-assignment-1_20261207_224202.tar.gz

Explanation:
Created a third Bash automation script at scripts/cleanup_tmp.sh that lists backup archives in /tmp/devops-backups, removes older archives beyond the most recent one using tail and xargs, and displays the remaining files.

## Part 4, Task 4
Commands:
cd ~/devops-assignment-1
cat << 'EOF' > scripts/run_all.sh
#!/usr/bin/env bash
set -euo pipefail

echo "=== 1. Running health_check.sh ==="
./scripts/health_check.sh

echo ""
echo "=== 2. Running backup_repo.sh ==="
./scripts/backup_repo.sh

echo ""
echo "=== 3. Running cleanup_tmp.sh ==="
./scripts/cleanup_tmp.sh

echo ""
echo "All Part 4 automation scripts completed successfully."
EOF
chmod +x scripts/run_all.sh
./scripts/run_all.sh

Output:
=== 1. Running health_check.sh ===
=== System & Repo Health Check ===
User: hasnain
Date: Mon Dec  7 22:51:18 PKT 2026
Current Directory: /home/hasnain/devops-assignment-1
Git Branch: main
Latest Commit: b166930 Part 4 (task 3): Add cleanup_tmp script and document in answers.md

=== 2. Running backup_repo.sh ===
Backup created: /tmp/devops-backups/devops-assignment-1_20261207_225119.tar.gz
total 160K
-rw-r--r-- 1 hasnain hasnain 78K Dec  7 22:42 devops-assignment-1_20261207_224202.tar.gz
-rw-r--r-- 1 hasnain hasnain 79K Dec  7 22:51 devops-assignment-1_20261207_225119.tar.gz

=== 3. Running cleanup_tmp.sh ===
Current backups in /tmp/devops-backups:
devops-assignment-1_20261207_225119.tar.gz
devops-assignment-1_20261207_224202.tar.gz
Remaining backups after cleanup:
total 80K
-rw-r--r-- 1 hasnain hasnain 79K Dec  7 22:51 devops-assignment-1_20261207_225119.tar.gz

All Part 4 automation scripts completed successfully.

Explanation:
Created a master orchestration script at scripts/run_all.sh that runs health_check.sh, backup_repo.sh, and cleanup_tmp.sh sequentially with fail-fast error handling (set -euo pipefail), made it executable with chmod +x, and verified the full end-to-end run.









