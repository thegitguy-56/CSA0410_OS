# Task 1 – Operating requirements
The starting line has 12 stations, 40 trains and 600 cameras. A late notice on a display may confuse passengers. A late brake command can put passengers in danger. These two delays need different treatment.
## Priorities by environment
Each row ranks all five requirements from highest to lowest. Response means the delay for one request. Throughput means the amount of work completed per second. Battery includes backup power on fixed equipment.
|Environment|Priority order|Reason for the ranking
|---|---|---|
|Train control|Response, reliability, security, throughput, battery|Braking must start within 5 ms of a hazard signal. The input and controller must remain trustworthy. A small, predictable workload runs on train power with backup.
|Platform display|Reliability, response, security, throughput, battery|Passengers need current, authorised notices. A simple display handles few messages and normally uses mains power.
|Ticket kiosk|Security, reliability, response, throughput, battery|Protect card details and issue one ticket per successful payment. Short waits and rapid sales matter during queues. Backup power supports recovery.
|Staff handheld|Battery, security, reliability, response, throughput|A 10-hour shift needs sleep modes. A lost device must lock. Offline work is useful during coverage gaps, and individual messages are small.
|Control room|Reliability, security, response, throughput, battery|Keep the timetable and positions available during maintenance. Reject false changes and show fresh positions. Backup power supports the servers.
|CCTV analytics|Throughput, reliability, security, response, battery|Sustain 600 streams, retain evidence and restrict viewing. Alert analysis needs prompt results. Mains and backup power serve the rack.
|Inter-line link|Security, reliability, response, throughput, battery|Authenticate partner updates and recover after outages. Freshness matters more than bulk speed for position messages. Gateways have fixed power.
## Conflicts and lessons from OS history
Batch processing fits overnight fare totals. Multiprogramming lets CCTV workers process other frames while one waits for disk. Time-sharing keeps operator consoles responsive. Personal computers made kiosk and display interfaces practical. Mobile systems add sleep and offline storage for handhelds. Distributed systems let partner lines exchange updates and the control room replicate data.
A busy CCTV job must never compete with the brake handler. Radio retries improve delivery but use handheld battery. Stronger replication protects records but can slow a sale. Local hazard sensing and the brake deadline are directly safety-critical. Stale position data also matter for safe supervision, so the console must display its age.
## Alternative – one desktop OS everywhere
A desktop scheduler offers no specified worst-case wait for the brake task. For a hard real-time design, budget interrupt delay + scheduling + controller work + actuator interface at or below 5 ms under worst-case load. This is a design condition to verify on the train. With n devices, one desktop image of size D uses about nD storage plus runtime RAM per device. Role-specific images use the sum of their individual sizes and can omit the GUI from every brake unit. One image simplifies patch preparation, but deployment and checks still touch O(n) devices.

## Executed demonstration

Run `python3 deadline.py`.

![Output](demonstration.png)
