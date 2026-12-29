# Task 4 – OS services
|Environment|Services to include and why|Services to remove or restrict
|---|---|---|
|Train control|Start approved control tasks, reserve CPU and RAM, read sensors, drive outputs and use watchdogs to detect missed work.|Omit the desktop, printing, swap and nonessential file writes. Keep diagnostics outside the brake path.
|Display|Start a single display app. Use graphics I/O, network messages, a local notice cache and a restart watchdog.|Disable the general browser, shell access for passengers and unused device drivers.
|Kiosk|Touch and reader I/O, sales UI, payment service, transaction journal, reconciliation and controlled recovery.|Restrict removable media, software installation and access to payment data.
|Handheld|Touch UI, radio, secure local files, authentication, battery scheduling and offline sync.|Suspend background jobs and restrict app permissions to the staff role.
|Control room|Operator UI, supervised processes, database files, network communication, error alarms, resource quotas, audit accounting, access control and replication.|Restrict administrative logins and maintenance to authorised staff. Schedule heavy reports off peak.
|CCTV|Capture and disk I/O, worker scheduling, recording files, retention limits, fault alerts and access logs.|Disable general desktop applications. Limit exports to authorised operators.
|Inter-line link|Network I/O, authenticated messages, a bounded retry queue, duplicate detection, rate limits and delivery logs.|Exclude passenger-facing UI and direct access to the partner’s database.
## How the kiosk protects card data
Run the payment service and ticket UI under separate accounts and in separate address spaces. Restrict the reader device to the payment service. Give the UI a small message interface that returns an approval or rejection and a transaction reference. Do not put card data in UI logs. Page protection blocks direct reads, while device permissions prevent the UI from asking the reader for the same data.
## Alternative – enable every desktop service
If k extra services use RAM rᵢ and storage sᵢ, the extra footprint is approximately the sum of rᵢ for running services and the sum of sᵢ for installed services. With equal-sized services both grow as O(k). After a power cut, serial startup adds the sum of startup times. Parallel startup depends on the slowest chain and shared disk. Every extra installed package adds a patching decision. Reviewing k extras takes O(k) checks per cycle, although one update can cover several packages.

## Executed demonstration

Run `bash permissions.sh`.

![Output](demonstration.png)
