# Lab 2 notes — Slack alerts

<!-- Everything marked TODO is for me to write in my own words. -->

## Lab

Instance ID used: i-0314b1771e327b7e7 (booted 2026-11-17 03:15:58 UTC)

Workspace URL: https://newworkspace-5er1288.slack.com — channel `balerica-alerts` — app `Balerica AI Alerts`

Exact output line: `SUCCESS: Chewbacca approves!`

Difference between `SLACK_WORKSPACE_URL` and `SLACK_WEBHOOK_URL` (2–3 sentences): TODO

One question I asked Claude Code, and how I checked the answer myself: TODO

## Homework — questions the scripts printed

All seven scripts were run on i-0314b1771e327b7e7 on 2026-11-16 (America/Chicago). The questions below are copied from the terminal output; the "What my run showed" lines are copied from my terminal and Slack screenshots.

**hw1_hello_slack.py**
What my run showed: `Hello from Benjamin! I sent this alert myself, from my own EC2 instance.` (INFO, HW-001) arrived in Slack.

**hw2_severity_tour.py** — "Question to answer in your notes: which severities arrived, and WHY those?"
What my run showed: with `SLACK_ALERT_SEVERITY=INFO`, the INFO, WARNING and ERROR alerts are visible in my Slack screenshots (HW-002).
My answer: TODO

**hw3_server_time.py** — "In your notes: how many hours apart are server time and YOUR wall clock?"
What my run showed: `Time check from EC2: it is Tuesday November 17, 2026 at 05:45:24 UTC here. Servers speak UTC!` (INFO, HW-003)
My answer: TODO

**hw4_disk_watch.py** — "In your notes: why is a quiet INFO here GOOD design, not a failure?"
What my run showed: `Disk is 25.6% used -> severity INFO.` Slack: `Disk check on / : 25.6% used, 5.9 GB free. Severity chosen by MY code.` (HW-004)
My answer: TODO

**hw5_load_check.py** — "In your notes: what would make this number spike on the Balerica bank?"
What my run showed: `Load average: 0.00 (1m), 0.00 (5m), 0.00 (15m) on 2 CPU(s).` (INFO, HW-005)
My answer: TODO

**hw6_incident_drill.py** — "In your notes: which of these fake incidents deserves to wake a human at 3 AM?"
What my run showed: `(DRILL — not real) payment_post returned code 8: business rejection rate above 5%.` (ERROR, DRILL-3599)
My answer: TODO

**hw7_morning_report.py** — "You just wrote a monitoring report generator. Screenshot the Slack message!"
What my run showed (terminal and Slack, HW-007):

```
ec2-user
Mon Nov 16 23:54:04 CST 2026
instance-id: i-0314b1771e327b7e7
MORNING REPORT — Balerica AI server
- Time: 2026-11-17 05:54:04 UTC
- Host: ip-172-31-1-211.eu-west-2.compute.internal (Linux x86_64)
- Python: 3.9.25
- Disk on / : 25.6% used
- Load (1m): 0.00
- Status: all checks ran. The bank greets the day.

Delivered!
```

## Experiments

1. `SLACK_ALERT_SEVERITY=CRITICAL`, rerun script 2.
   - My prediction (written before running): TODO
   - What actually arrived (`screenshots/exp1_critical_terminal.jpg`):

     ```
     INFO     -> skipped by your threshold
     WARNING  -> skipped by your threshold
     ERROR    -> skipped by your threshold
     CRITICAL -> DELIVERED to Slack
     ```

2. `SLACK_ALERTS_ENABLED=false`, run script 1 (`screenshots/exp2_alerts_disabled_terminal.jpg`).
   - What happened: `Skipped. Check .env: SLACK_ALERTS_ENABLED must be true and SLACK_ALERT_SEVERITY=INFO (see homework README).`
   - Why a kill switch is useful during maintenance windows: TODO
3. Lowered the WARNING threshold in `hw4_disk_watch.py` below my disk usage (`screenshots/exp3_hw4_warning_in_slack.jpg`).
   - Before: `Disk is 25.6% used -> severity INFO.`
   - After: `Disk is 25.6% used -> severity WARNING.` and `Delivered!`
   - What this shows: TODO
4. Put everything back. Checked with `grep` (`screenshots/experiments_full_terminal.jpg`):

   ```
   SLACK_ALERTS_ENABLED=true
   SLACK_ALERT_SEVERITY=INFO
   ```
