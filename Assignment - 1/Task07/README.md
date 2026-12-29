# Task 7 – Building and starting the OS
|System program category|Example and purpose
|---|---|
|File management|cp copies a timetable file and mv installs a prepared version.
|Status information|ps shows running or zombie jobs and df shows free disk space.
|File modification|A text editor changes a station configuration.
|Language support|gcc compiles the C labs and a debugger helps locate errors.
|Program loading|The shell requests exec and the dynamic loader maps shared libraries.
|Communication|An SSH client gives authorised staff a remote maintenance session.
|Background service|A service manager restarts a failed display process and records the event.
## Policy and mechanism
A scheduling policy gives the brake task first priority. The timer, interrupt handling and context switch are mechanisms that enforce that choice. A memory policy says the kiosk UI cannot read payment memory. Page tables and the memory-management unit enforce the decision.
## Boot sequence
Power on → firmware checks hardware → boot loader selects and verifies the kernel → kernel initialises memory and drivers → first user process (PID 1) starts services.
A loadable module adds compatible code, such as a driver, to the running kernel. It runs with kernel privilege. Check the version and signature before loading. A driver that is busy may need a maintenance window before removal.
## Boot observations on Linux
![Command output](results.png)
The running kernel reports Linux 6.18.64. PID 1 in this environment is codex. The host boot log and module list are unavailable, and systemd-analyze could not measure boot time. The diagram describes the usual host sequence. A full Linux run of boot.sh is needed to verify the host stages.
## Language choice and all-assembly alternative
Use C for most train-kernel code, with small assembly routines for processor entry and context switches. Restrict features that make timing difficult to bound. For control-room Linux, C fits the established kernel. C++ can organise user-space services, while Rust can reduce memory-management errors in supported components. Toolchain support and qualification affect what can be used on the train.
With all assembly, each low-level routine can be tuned, but speed and code size must be measured on the target. The same loop over n events is still O(n) in either language. An instruction-set change can require rewriting most assembly routines. C keeps most logic portable and makes review, testing and fault repair easier.
