# Task 6 – Starting and collecting shell jobs
A shell calls fork to create a child with a new PID. In the child it can configure pipes or redirection before exec replaces the child’s program while keeping its PID. The parent calls waitpid for the correct child and decodes the returned status. A normal exit supplies a code. A signal termination supplies a signal number. A successful exec never returns to the old program.
## Process paths
|Job|Child path after fork|What the parent sees
|---|---|---|
|A|Child → exec true → normal exit 0|waitpid → WIFEXITED → status 0
|B|Child → exec sh → shell exits 7|waitpid → WIFEXITED → status 7
|C|Child → raise SIGKILL → termination|waitpid → WIFSIGNALED → signal 9
## What the process list shows
![Command output](results.png)
The first three lines match the expected output. In the second run the parent slept for 30 seconds without waiting. The separate ps process saw three children marked Z. A zombie has finished and released its address space, but keeps a PID, termination status and accounting information until its parent reaps it. An orphan is a child whose parent exited first. Linux reparents it to a subreaper or PID 1, which is responsible for reaping it when it exits.
fflush(stdout) writes pending output before fork duplicates the C library’s buffers. Otherwise both processes could later flush the same text. The child uses _exit(127) if exec fails, so it avoids flushing inherited streams.
## Alternative – spawn or threads
For 1,000 sequential /bin/true commands, median elapsed time was 1.782 s for fork + exec + wait and 1.266 s for posix_spawn + wait. Creating and joining 1,000 empty threads took 0.228 s. The thread test measures a smaller job. Threads share memory and cannot independently exec a new program without replacing the entire process. Use them for trusted in-process work. Use spawn for ordinary commands or fork when custom setup is needed.
All three loops take O(j) operations for j jobs. Fork initially shares data pages by copy-on-write, but duplicates page-table metadata and copies modified pages. A thread adds a stack and shares the address space. Spawn can avoid some setup before exec.
## Completed program
Source: [jobs.c](jobs.c)
