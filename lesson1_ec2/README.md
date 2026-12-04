# EC2 + Balerica Legacy Bank - Module 1 Lesson 1

![AWS](https://img.shields.io/badge/AWS-EC2-F3702A?style=for-the-badge&logo=amazonaws&logoColor=white)
![COBOL](https://img.shields.io/badge/COBOL-CORE-004080?style=for-the-badge)
![Python](https://img.shields.io/badge/PYTHON-3-3776AB?style=for-the-badge&logo=python&logoColor=white)
![FastAPI](https://img.shields.io/badge/FASTAPI-API-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLITE-DATABASE-003B57?style=for-the-badge&logo=sqlite&logoColor=white)
![Terraform](https://img.shields.io/badge/TERRAFORM-%E2%89%A51.9-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![Status](https://img.shields.io/badge/STATUS-IN%20PROGRESS-yellow?style=for-the-badge)

# Mission Objective
* Launch a fresh EC2 instance, install the Balerica Legacy Bank app (a Python API in front of a COBOL core), and prove it works.
* Practise the COBOL account and payment programs, then terminate the instance when finished.
* Extra credit: launch the app from a baked template or Golden AMI with no manual install (BAM_2.1 to BAM_2.3).

# Checkpoints

1. [Prerequisites](#prerequisites)
2. [Lab runs (Steps 0-4)](#lab-runs-steps-0-4-on-a-fresh-instance)
3. [Second instance (not counted)](#second-instance-on-2026-11-08-not-counted-as-a-run)
4. [Other evidence](#other-evidence)
5. [COBOL practice](#cobol-practice---run-2-i-0314b1771e327b7e7-2026-11-16-americachicago)
6. [Errors](#errors)
7. [Extra credit](#extra-credit)
8. [Deliverables](#deliverables)
9. [Final Step - Teardown](#final-step---teardown)
10. [Notes](#notes)

# Prerequisites
* An AWS account with EC2 access in the eu-west-2 (London) region.
* SSH access to the instance and a security group that allows SSH (22) and the app port (8000).
* Git on the instance, to clone this homework repo.
* Notes for the lab are in [lab1_notes.md](lab1_notes.md).

# Lab runs (Steps 0-4 on a fresh instance)

| Run | Date (local) | Time zone | Instance ID | Boot time (UTC) | Public IPv4 DNS | Screenshot | Terminated? |
|-----|--------------|-----------|-------------|-----------------|-----------------|------------|-------------|
| 1 | 2026-11-08 | America/Chicago | i-0f3fc9b09a84728af | 2026-11-08 10:16:07 | not recorded | `screenshots/lab1_run1.jpg` | Yes |
| 2 | 2026-11-16 | America/Chicago | i-0314b1771e327b7e7 | 2026-11-17 03:15:58 | ec2-13-40-17-5.eu-west-2.compute.amazonaws.com | `screenshots/lab1_run2.jpg` | Yes |
| 3 | 2026-11-16 | America/Chicago | i-0314b1771e327b7e7 | 2026-11-17 03:15:58 | ec2-13-40-17-5.eu-west-2.compute.amazonaws.com | `screenshots/lab1_run3.jpg` | Yes |
| 4 | - | - | - | - | - | `screenshots/lab1_run4.jpg` (not taken) | - |
| 5 | - | - | - | - | - | `screenshots/lab1_run5.jpg` (not taken) | - |
| 6 | - | - | - | - | - | `screenshots/lab1_run6.jpg` (not taken) | - |
| 7 | - | - | - | - | - | `screenshots/lab1_run7.jpg` (not taken) | - |

Runs 4 to 7 have not been done yet.

## Second instance on 2026-11-08 (not counted as a run)

I also took a second fresh instance through Steps 0-4 on the same day and used it for my first COBOL practice and the git clone. Its uvicorn screenshot does not show the ID line, so I have not counted it as one of the seven.

| Date (local) | Time zone | Instance ID | Boot time (UTC) | Public IPv4 DNS | Evidence |
|--------------|-----------|-------------|-----------------|-----------------|----------|
| 2026-11-08 | America/Chicago | i-09d72a9da44f05b0a | 2026-11-08 11:47:38 | ec2-18-134-16-239.eu-west-2.compute.amazonaws.com | `screenshots/extra_second_instance_uvicorn.jpg` (uvicorn, `Started server process [35458]`), `screenshots/git_clone.jpg` (full ID line) |

## Extra screenshots of run 1 (i-0f3fc9b09a84728af)

| Screenshot | Shows |
|------------|-------|
| `screenshots/extra_install_complete.jpg` | Installer steps 7-9 and `Installation complete.` |
| `screenshots/extra_run1_account_lookup.jpg` | First `account_lookup 100001` on the new instance |
| `screenshots/extra_run1_install_and_restart.jpg` | Second uvicorn start on the same instance with the ID line (`Started server process [39548]`) |

# Other evidence

| Item | Screenshot | Done? |
|------|------------|-------|
| Maarek Section 21 quiz | `screenshots/Maarek_Section21_quiz.jpg` | Yes |
| Maarek Section 23 quiz | `screenshots/Maarek_Section23_quiz.jpg` | Yes |
| Maarek Section 25 quiz | `screenshots/Maarek_Section25_quiz.jpg` | Yes |
| COBOL rc 0 | `screenshots/cobol_rc0.jpg` | Yes (run 2, ID line shown) |
| COBOL rc 4 | `screenshots/cobol_rc4.jpg` | Yes (run 2, ID line shown) |
| COBOL rc 8 | `screenshots/cobol_rc8.jpg` | Yes (run 2, ID line shown) |
| COBOL rc 12 | `screenshots/cobol_rc12.jpg` | Yes (run 2, ID line shown) |
| Ledger decode | `screenshots/cobol_ledger_decode.jpg` | Yes (run 2, ID line shown) |
| Clone homework repo on EC2 | `screenshots/git_clone.jpg` | Yes |

# COBOL practice - run 2, i-0314b1771e327b7e7, 2026-11-16 (America/Chicago)

Exact output for every command is in the "COBOL practice" section of [lab1_notes.md](lab1_notes.md).

| Step | What I did | Result | Screenshot |
|------|------------|--------|------------|
| 7.2 | `account_lookup 100001` | rc 0 | `screenshots/cobol_rc0.jpg` |
| 7.2 | `account_lookup 999999` | rc 4, `ERROR=ACCOUNT NOT FOUND` | `screenshots/cobol_rc4.jpg` |
| 7.2 | `payment_post TXN-BC-0001 100001 0.00 USD TEST-ZERO` | rc 8, `REASON=AMOUNT MUST BE GREATER THAN ZERO` | `screenshots/cobol_rc8.jpg` |
| 7.2 | `payment_post TXN-BC-0002 100001 999999.00 USD TEST-BIG` | rc 8, `REASON=INSUFFICIENT FUNDS` | `screenshots/cobol_rc8.jpg` |
| 7.2 | `account_lookup 100001` from `~` | rc 12, `ERROR=CANNOT OPEN data/accounts.dat`, `FILE-STATUS=35` | `screenshots/cobol_rc12.jpg` |
| 7.3 | `cut` on each column of `accounts.dat` | Ledger decoded by column | `screenshots/cobol_ledger_decode.jpg` |
| 7.4 | `payment_post TXN-BC-0003 100001 125.50 USD INV-BC1`, then `cat data/payments.dat` | POSTED; journal shows TXN-BC-0001 to 0003 | `screenshots/cobol_payments_journal.jpg` |

From my first COBOL practice on 2026-11-08 (instance i-09d72a9da44f05b0a):

| Step | What I did | Result | Screenshot |
|------|------------|--------|------------|
| 7.1 | `cat data/accounts.dat` | 3 accounts: 100001, 100002, 100003 (all ACTIVE) | `screenshots/cobol_accounts_dat.jpg` |
| 7.2 | `payment_post TXN-BC-0002 100001 999999.00 USD TEST-BIG` | rc 8, `REASON=INSUFFICIENT FUNDS` | `screenshots/cobol_rc8_insufficient_funds.jpg` |
| Optional | `sqlite3 data/bank.db ".tables"` and `".schema"` | Tables: `accounts`, `transactions` | `screenshots/cobol_sqlite_schema.jpg` |

# Errors

Errors below are expected results from the lab's test cases, not failures of the app.

| Return code | Command | Output | Meaning |
|-------------|---------|--------|---------|
| 4 | `account_lookup 999999` | `ERROR=ACCOUNT NOT FOUND` | Account does not exist |
| 8 | `payment_post ... 0.00 ...` | `REASON=AMOUNT MUST BE GREATER THAN ZERO` | Zero payment rejected |
| 8 | `payment_post ... 999999.00 ...` | `REASON=INSUFFICIENT FUNDS` | Payment larger than balance rejected |
| 12 | `account_lookup 100001` run from `~` | `ERROR=CANNOT OPEN data/accounts.dat`, `FILE-STATUS=35` | Program ran from the wrong directory, so the relative data path was not found. Run it from `/opt/balerica-bank`. |

# Extra credit

| Item | Requirement | Screenshot | Done? |
|------|-------------|------------|-------|
| BAM_2.1 | `/ask` answered by Bedrock (not `offline-knowledge-base`) | `screenshots/BAM_2.1.jpg` | No |
| BAM_2.2 | Baked launch template; cloud-init log + COBOL lookup with no manual install | `screenshots/BAM_2.2.jpg` | No |
| BAM_2.3 | Golden AMI; uvicorn starts on AMI instance with no installer | `screenshots/BAM_2.3.jpg` | No |

## BAM work so far

I started BAM_2.2 / BAM_2.3 as Terraform in `bam2-terraform/`: an IAM role with Bedrock invoke permission (`BalericaLegacyBankEC2Role`), a baked launch template (`seir-lesson1-baked`) with User Data, and an optional golden AMI (`seir-balerica-golden-v1`). `terraform init`, `validate` and `plan` succeed (screenshots in `bam2-terraform/images/`). The required BAM screenshots from a launched instance are not done yet.

# Deliverables

* Lab runs 1 to 3 completed, with instance metadata and uvicorn start-up captured.
* COBOL practice completed on run 2 and the second instance, with return codes 0, 4, 8, 12 shown.
* Maarek Section 21, 23 and 25 quizzes passed.
* Homework repo cloned on EC2 (`screenshots/git_clone.jpg`).
* Still to do: runs 4 to 7 (optional), and the three BAM extra-credit items.

Screenshots have sensitive identifiers (instance IDs, IP addresses, DNS names, VPC, subnet and security group IDs) blacked out.

# Final Step - Teardown

Instances from runs 1 to 3 are terminated. Before finishing any lab session, check the AWS console to confirm that no instances, Elastic IPs or security groups are still running.

# Notes
* Lab notes: [lab1_notes.md](lab1_notes.md)
* Author: Benjamin Cooper
