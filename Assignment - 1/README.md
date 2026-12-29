# Smart Metro Rail Network – CSA04 Assignment 1
V Rohan, register number 192472227, SIMATS Engineering.

## Contents
Reports/ contains the main Word report and four separate submissions. Task01 through Task12 each contain a task README. All 12 task folders include runnable evidence, recorded output and screenshots. Screenshots show saved command output. Use the text files for exact values.

## Environment and execution
Recorded on Debian GNU/Linux 13, Linux 6.18.64, with GCC 14.2.0. Use a Linux machine with Bash, GCC, ps, strace and systemd for the full run. Run commands from the listed task directory.

| Task | Command | Result |
|---|---|---|
| 1 | Read Task01/README.md | Ranked five requirements for each of seven environments. |
| 2 | Read Task02/README.md | Selected OS types and compared mainframe and cluster options. |
| 3 | Read Task03/README.md | Compared five kernel structures. |
| 4 | Read Task04/README.md | Selected essential services for each environment. |
| 5 | bash run.sh, then bash trace.sh | Five lines, 69 bytes, three reads with the 64-byte buffer. strace was denied locally. |
| 6 | bash run.sh | Exit codes 0 and 7, signal 9, and three observed zombies in the no-wait test. |
| 7 | bash boot.sh | Observed Linux version and container PID 1. Host boot log and systemd timing require a full host. |
| 8 | Read Task08/README.md | Compared 5 ms polling with interrupt delivery and explained CPU protection. |
| 9 | bash run.sh | Access times 110.800, 4.978 and 2.090 ns for the supplied cases. |
| 10 | bash run.sh, then bash buffers.sh | Recorded timings over three trials and nine file/buffer combinations. Set TRACE=1 to add a strace summary to each file test. |
| 11 | Read Task11/README.md | Selected systems for the initial line and growth to five lines. |
| 12 | Read Task12/README.md | Adapted the plan to driverless trains and shared cloud ticketing. |

Exact base compile commands:
    gcc -std=c11 -Wall -Wextra count.c -o count
    gcc -std=c11 -Wall -Wextra jobs.c -o jobs
    gcc -std=c11 -Wall -Wextra access.c -o access
    gcc -std=c11 -Wall -Wextra -O0 -pthread bench.c -o bench

Task05/run.sh generates the log from the text in count.c. Task10/buffers.sh creates its inputs at the specified sizes and compiles a separate scan program. The scripts also give the exact variant build commands. The main counter deletes its temporary input after use.

## Full-host evidence
The workflow at .github/workflows/linux-evidence.yml runs the trace and boot checks on a GitHub-hosted Linux VM when manually dispatched. Its output is stored as a downloadable workflow artifact. This ZIP contains the local evidence only. The course requires individual execution, a working repository URL and progressive task commits. The repository name specified by the brief is CSA04-192472227-Assignment1; the report uses the repository URL supplied by the student.
