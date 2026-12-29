# Task 5 – Reading a train-event log
|System-call category|Linux example|Metro use
|---|---|---|
|Process control|fork, execve, waitpid|Start an operator command and collect its status.
|File management|openat, read, write, close|Open, count and close a train log.
|Device management|ioctl|Ask a device driver to apply a supported setting.
|Information maintenance|getpid, clock_gettime|Identify a process or timestamp an event.
|Communication|pipe, sendto, recvfrom|Move a message between services.
|Protection|fchmod, setuid|Restrict a file or drop privileges after startup.
## What happens during read(fd, buf, size)?
1. The program calls the C library wrapper with a file descriptor, buffer address and byte limit.
2. The wrapper places the call number and arguments where the platform expects them. Linux on x86-64 uses registers for these three arguments. Other interfaces may pass a pointer to an argument block or fetch arguments from the user stack.
3. A system-call instruction transfers control to a kernel entry point and changes the CPU privilege level. The same thread can continue running.
4. The kernel checks the descriptor and destination, obtains available bytes from the file cache or device, and copies them into the user buffer. A waiting thread may sleep.
5. The kernel returns to user mode. A positive result gives the byte count, zero means end of file, and the wrapper reports an error as −1 with errno set.
## Measured buffer sizes
![Command output](results.png)
For 69 bytes, the 64-byte buffer returns 64, 5 and 0 bytes. The last read counts. The 8-byte buffer makes ten calls and the 4096-byte buffer makes two. All three runs count five newline characters. The 64-byte result matches the assignment.
## Alternative – library buffering
Open the file with fopen, repeat fgets until it returns NULL, count bytes and newline characters in each returned chunk, then fclose. A line longer than the application buffer needs several chunks. For n bytes and buffer b, direct reading uses about ceil(n/b) + 1 reads on a regular file. A library buffer of 4096 bytes gives roughly n/4096 refills plus EOF. Both scan O(n) bytes. Direct space is O(b), while stdio uses its own buffer plus the caller’s line buffer.
## Checking with strace
strace -c summarises all system calls. strace -e trace=read,write,openat shows individual arguments and results. Identify the descriptor returned for events.log and count reads on that descriptor. On a dynamically linked system, startup may also read libraries, so the process-wide read total can exceed the three log reads. Linux denied the tracing operation here. The screenshot records that error. The ZIP includes both commands for a full Linux run.
![Command output](trace.png)
## Completed program
Source: [count.c](count.c)
