# Task 10 – Linux measurements
Debian GNU/Linux 13, Linux 6.18.64, GCC 14.2.0. The file test reused Task 5’s count_file function. Each input was a regular file. The timing test used Bash time, three runs per mode, -O0 to keep the ordinary function call, and a volatile accumulator so its result was consumed.
## Reads counted by the program, including EOF
|Input bytes|8-byte buffer|64-byte buffer|4096-byte buffer
|---|---|---|---|
|69|10|3|2
|8,192|1,025|129|3
|65,536|8,193|1,025|17
![Command output](buffers.png)
A 4096-byte buffer needed 17 reads for 65,536 bytes. Increasing the buffer reduces entries into the kernel but still examines every byte. In this environment strace could not attach. These counts come directly from the executed program. On a normal Linux host, TRACE=1 bash buffers.sh also records strace -c for each combination.
## Timings in seconds
The table shows one real trial per mode, selected by its median wall time. User and system times come from that same trial and include process startup. Scheduler delays, timing resolution and other work on the machine affect short runs.
|Work repeated|Count|Wall|User|Kernel
|---|---|---|---|---|
|Call getpid|1,000,000|0.181|0.083|0.098
|Call ordinary C function|1,000,000|0.006|0.006|0.000
|Fork, exit and wait|1,000|0.355|0.141|0.119
|Fork, exec true and wait|1,000|1.782|0.994|0.401
|Spawn true and wait|1,000|1.266|0.817|0.280
|Create and join empty thread|1,000|0.228|0.005|0.059
![Command output](timing.png)
The measured average was about 181 ns per getpid loop iteration and 6 ns for the ordinary loop, including loop overhead. Fork and wait averaged 0.355 ms per child. These results support reusing workers for frequent CCTV jobs. They do not establish the brake controller’s worst-case timing.
## Alternative – hypothetical vDSO getpid
A virtual dynamic shared object (vDSO) lets a library read kernel-provided information mapped into user space. If it exposed a correct PID for each process, the million successful calls could avoid a million kernel entries and returns. The per-call work stays O(1), with a smaller constant. The exact time needs a real implementation. Linux can use a vDSO for clock_gettime or gettimeofday on supported architectures. Reading a file or creating a process still needs kernel checks and state changes. The hypothetical design must remain correct after fork and across PID namespaces.
## Timing benchmark source
Source: [bench.c](bench.c)
