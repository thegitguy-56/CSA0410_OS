# Task 3 – Kernel structures
|Structure|Performance and fault behaviour|Updating and fit
|---|---|---|
|Simple monolithic|Drivers and services call each other inside one kernel. Short paths are fast. A bad driver can overwrite kernel data.|A built-in change commonly needs a rebuilt kernel and restart.
|Layered|Each level uses the one below. Clear interfaces help testing, while extra layers may add work. Fault isolation depends on memory boundaries.|A layer can change if its interface stays stable. Useful for organising a large system.
|Microkernel|A small privileged core schedules threads and passes messages. User-space services can fail independently. Messages add dispatch and copying costs.|A supervised service may restart separately. Fits the train if its worst-case path meets the deadline.
|Modular monolithic|Loadable drivers run at kernel privilege with low call overhead. A defective module can crash the host.|Compatible modules can load at runtime. Fits a control-room Linux cluster with varied storage and network hardware.
|Hybrid|A mix of architectural approaches keeps selected services in the kernel for speed. Faults in privileged code still affect the system.|Update scope depends on where a component runs. Windows NT uses this approach.
## Examples and choice
Linux is modular monolithic. Android places its app framework and system services above a Linux kernel. Windows NT combines a kernel, executive and kernel-mode drivers with user-mode subsystems. QNX uses a microkernel with many drivers and services running as separate processes. For trains, choose a safety-qualified real-time configuration and validate the installed hardware. For the control room, update one Linux node at a time while its partner serves requests.
## Alternative – one monolithic train kernel
A sensor request could enter the kernel once and call its driver directly. A microkernel may send a request to a driver process and receive a reply. For a fixed service and a fixed message both paths are O(1) in request count, with different constant costs. Copying k bytes adds O(k) if copying is required. Built-in drivers enlarge privileged memory. Separate driver processes add stacks and mappings, so a smaller kernel does not automatically mean less total RAM. A failed user-space driver can still make a sensor unavailable. The train needs a defined safe response to that loss.

## Executed demonstration

Run `python3 paths.py`.

![Output](demonstration.png)
