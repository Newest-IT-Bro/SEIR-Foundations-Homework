# Module 1 / Lesson 2 - Slack Alerts from EC2
![AWS](https://img.shields.io/badge/AWS-CLOUD-F3702A?style=for-the-badge)
![EC2](https://img.shields.io/badge/EC2-eu--west--2-FF9900?style=for-the-badge&logo=amazonec2&logoColor=white)
![Slack](https://img.shields.io/badge/SLACK-INCOMING%20WEBHOOK-4A154B?style=for-the-badge&logo=slack&logoColor=white)
![Python](https://img.shields.io/badge/PYTHON-3.9.25-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Bash](https://img.shields.io/badge/BASH-SHELL-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![Status](https://img.shields.io/badge/HOMEWORK-7%2F7%20SCRIPTS-2EA44F?style=for-the-badge)

# Mission Objective
* Connect the Balerica Bank server (EC2) to Slack so it can send alerts on its own.
* Send a test alert, run the seven homework scripts, and use experiments to see how severity thresholds and the kill switch control which alerts get through.

Notes: [lab2_notes.md](lab2_notes.md)

# Checkpoints

1. [Prerequisites](#prerequisites)
2. [Step-1 - Slack Workspace, Channel and App](#step-1---slack-workspace-channel-and-app)
3. [Step-2 - Test Alert from EC2](#step-2---test-alert-from-ec2)
4. [Step-3 - Homework Scripts](#step-3---homework-scripts)
5. [Step-4 - Morning Report](#step-4---morning-report)
6. [Step-5 - Experiments](#step-5---experiments)
7. [Errors](#errors)
8. [Deliverables](#deliverables)
9. [Teardown](#-final-step---teardown-)

# Prerequisites
* An EC2 instance running the Balerica Bank install from Lesson 1 (`/opt/balerica-bank`)
* A free Slack workspace
* A Slack app with an incoming webhook, stored in `.env` on the server (never in this repo)
* Patience & lots of coffee

**Instance used:** `i-0314b1771e327b7e7` (Lesson 1, run 2), booted 2026-11-17 03:15:58 UTC. All work was done on 2026-11-16 (America/Chicago).

![Installer finished on the instance](screenshots/extra_install_complete.jpg "Installer steps 7-9 and Installation complete.")

# Step-1 - Slack Workspace, Channel and App

| Item | Value |
|------|-------|
| Workspace URL (not the webhook) | https://newworkspace-5er1288.slack.com |
| Alert channel | `balerica-alerts` (private) |
| Slack app | `Balerica AI Alerts` |

See screenshots below

![Workspace URL](screenshots/slack_workspace_url.jpg "Workspace menu showing newworkspace-5er1288.slack.com")

![balerica-alerts channel created](screenshots/slack_channel_created.jpg "Private channel balerica-alerts with the Balerica AI Alerts integration added")

![Balerica AI Alerts app](screenshots/slack_app_balerica_ai_alerts.jpg "The Balerica AI Alerts Slack app")

# Step-2 - Test Alert from EC2

Input the following command in the terminal (Bash) on the instance.
* `python -m pip install requests python-dotenv && python slack.py --test`

Expected terminal line: `SUCCESS: Chewbacca approves!`

See screenshots below

![Terminal: SUCCESS: Chewbacca approves!](screenshots/slack_test_terminal.jpg "slack.py --test printing SUCCESS")

![Test alert in Slack](screenshots/slack_test_alert.jpg "TEST-001 and HW-001 in balerica-alerts")

# Step-3 - Homework Scripts

Input the following commands in the terminal (Bash).
* `cd /opt/balerica-bank && source venv/bin/activate`
* `python hw1_hello_slack.py` (then `hw2` to `hw6` the same way)

| Script | Incident | Severity | Screenshot |
|--------|----------|----------|------------|
| `hw1_hello_slack.py` | HW-001 | INFO | [slack_test_alert.jpg](screenshots/slack_test_alert.jpg) |
| `hw2_severity_tour.py` | HW-002 | INFO, WARNING, ERROR | [hw2_alerts_in_slack.jpg](screenshots/hw2_alerts_in_slack.jpg) |
| `hw3_server_time.py` | HW-003 | INFO | [hw3_alert_in_slack.jpg](screenshots/hw3_alert_in_slack.jpg) |
| `hw4_disk_watch.py` | HW-004 | INFO | [hw4_alert_in_slack.jpg](screenshots/hw4_alert_in_slack.jpg) |
| `hw5_load_check.py` | HW-005 | INFO | [hw5_alert_in_slack.jpg](screenshots/hw5_alert_in_slack.jpg) |
| `hw6_incident_drill.py` | DRILL-3599 | ERROR | [hw6_alert_in_slack.jpg](screenshots/hw6_alert_in_slack.jpg) |
| `hw7_morning_report.py` | HW-007 | INFO | [hw7_alert_and_exp1_critical_in_slack.jpg](screenshots/hw7_alert_and_exp1_critical_in_slack.jpg) |

See screenshots below

![Homework alerts in Slack, part 1](screenshots/hw_alerts_in_slack.jpg "HW-001 and the HW-002 alerts")

![Homework alerts in Slack, part 2](screenshots/hw_alerts_in_slack_2.jpg "HW-005, DRILL-3599, HW-007 and the start of the CRITICAL HW-002")

![HW-002 severity tour](screenshots/hw2_alerts_in_slack.jpg "HW-002 INFO, WARNING and ERROR")

![HW-003 server time](screenshots/hw3_alert_in_slack.jpg "HW-003 time check in UTC")

![HW-004 disk watch](screenshots/hw4_alert_in_slack.jpg "HW-004 disk 25.6% used, INFO")

![HW-005 load check](screenshots/hw5_alert_in_slack.jpg "HW-005 load average 0.00")

![DRILL-3599 incident drill](screenshots/hw6_alert_in_slack.jpg "DRILL-3599 ERROR")

# Step-4 - Morning Report

Input the following command in the terminal (Bash).
* `python hw7_morning_report.py`

The terminal prints the instance ID line, then the report sent to Slack as HW-007.

See screenshots below

![hw7 terminal with instance ID](screenshots/hw7_terminal.jpg "hw7_morning_report.py output with instance-id i-0314b1771e327b7e7")

![HW-007 and CRITICAL HW-002 in Slack](screenshots/hw7_alert_and_exp1_critical_in_slack.jpg "Morning report and the experiment 1 CRITICAL alert")

# Step-5 - Experiments

| # | Experiment | Command | Result | Screenshot |
|---|------------|---------|--------|------------|
| 1 | Threshold set to CRITICAL, rerun script 2 | `sed -i 's/^SLACK_ALERT_SEVERITY=.*/SLACK_ALERT_SEVERITY=CRITICAL/' .env && python hw2_severity_tour.py` | Only CRITICAL delivered | [exp1_critical_terminal.jpg](screenshots/exp1_critical_terminal.jpg) |
| 2 | Alerts disabled, run script 1 | `sed -i 's/^SLACK_ALERTS_ENABLED=.*/SLACK_ALERTS_ENABLED=false/' .env && python hw1_hello_slack.py` | `Skipped.` nothing sent | [exp2_alerts_disabled_terminal.jpg](screenshots/exp2_alerts_disabled_terminal.jpg) |
| 3 | WARNING threshold in `hw4_disk_watch.py` lowered below disk usage | `nano hw4_disk_watch.py` then `python hw4_disk_watch.py` | 25.6% now WARNING, `Delivered!` | [exp3_hw4_warning_in_slack.jpg](screenshots/exp3_hw4_warning_in_slack.jpg) |
| 4 | Settings put back | `grep -E '^SLACK_ALERT(S_ENABLED\|_SEVERITY)=' .env` | `SLACK_ALERTS_ENABLED=true`, `SLACK_ALERT_SEVERITY=INFO` | [experiments_full_terminal.jpg](screenshots/experiments_full_terminal.jpg) |

See screenshots below

![Experiment 1 terminal](screenshots/exp1_critical_terminal.jpg "Only CRITICAL delivered")

![Experiment 2 terminal](screenshots/exp2_alerts_disabled_terminal.jpg "Alerts disabled: Skipped")

![Experiment 3 WARNING in Slack](screenshots/exp3_hw4_warning_in_slack.jpg "HW-004 now WARNING")

![All experiments and restored settings](screenshots/experiments_full_terminal.jpg "Full terminal including the final grep check")

# Errors

No real errors on this run. Two outputs look like failures but are expected:
* `WARNING: You are using pip version 21.3.1` during the install: harmless, the packages still installed.
* `Skipped. Check .env: SLACK_ALERTS_ENABLED must be true...` and `Skipped by threshold`: these came from experiments 1 and 2 and show the threshold and kill switch working.

# Deliverables

| Item | Evidence | Done? |
|------|----------|-------|
| Workspace URL | [slack_workspace_url.jpg](screenshots/slack_workspace_url.jpg) | Yes |
| Alert channel `balerica-alerts` | [slack_channel_created.jpg](screenshots/slack_channel_created.jpg) | Yes |
| Slack app `Balerica AI Alerts` | [slack_app_balerica_ai_alerts.jpg](screenshots/slack_app_balerica_ai_alerts.jpg) | Yes |
| Test alert visible in Slack | [slack_test_alert.jpg](screenshots/slack_test_alert.jpg) | Yes |
| Terminal line `SUCCESS: Chewbacca approves!` | [slack_test_terminal.jpg](screenshots/slack_test_terminal.jpg) | Yes |
| `balerica-alerts` showing homework alerts | [hw_alerts_in_slack.jpg](screenshots/hw_alerts_in_slack.jpg), [hw_alerts_in_slack_2.jpg](screenshots/hw_alerts_in_slack_2.jpg) | Yes |
| Terminal running `hw7_morning_report.py` with the ID line | [hw7_terminal.jpg](screenshots/hw7_terminal.jpg) | Yes |
| Difference between workspace URL and webhook URL | [lab2_notes.md](lab2_notes.md) | No |
| Question I asked Claude Code and how I verified it | [lab2_notes.md](lab2_notes.md) | No |
| Script questions + experiment 1 prediction vs result | [lab2_notes.md](lab2_notes.md) | Outputs recorded, answers still to write |

No `.env`, webhook URL or token is in this repo. The screenshots were checked and none of them shows one.

# *** Final Step - Teardown ***
Unless you can print your own money, you will need to tear down your deployment.
   * Terminate the EC2 instance (`i-0314b1771e327b7e7`) in the AWS console.
   * Double check the console that the instance shows `Terminated`.
   * Keep the webhook URL secret. If it ever leaks, regenerate it in the Slack app settings.
   * Triple check everything - Jeff Bezos has enough money

# Author
Benjamin Cooper ([BenjaminCooper-WAF](https://github.com/BenjaminCooper-WAF))
