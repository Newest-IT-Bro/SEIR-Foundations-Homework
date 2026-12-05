# SEIR Foundations — Module 1, Lesson 4: VPC

![AWS](https://img.shields.io/badge/AWS-VPC-FF9900?style=for-the-badge)
![Region](https://img.shields.io/badge/region-us--east--1-232F3E?style=for-the-badge)
![Bash](https://img.shields.io/badge/Bash-script-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![AWS CLI](https://img.shields.io/badge/AWS_CLI-v2-FF9900?style=for-the-badge)

![Subnets](https://img.shields.io/badge/subnets-9-blue)
![AZs](https://img.shields.io/badge/availability_zones-3-blue)
![Route tables](https://img.shields.io/badge/route_tables-3_custom-blue)
![IGW](https://img.shields.io/badge/internet_gateway-attached-brightgreen)
![DNS](https://img.shields.io/badge/DNS_hostnames-enabled-brightgreen)
![Maarek quiz](https://img.shields.io/badge/Maarek_S27_quiz-18%2F23-success)
![Binary game](https://img.shields.io/badge/Cisco_Binary_Game-10050-success)
![Homework](https://img.shields.io/badge/homework-in_progress-yellow)

**Course:** SEIR Foundations · **Lesson:** Module 1 / Lesson 4: VPC networking (Week 7)
**Assignment:** [`homework/lab4.0_wk7_homework.md`](homework/lab4.0_wk7_homework.md)

This folder holds my Lesson 4 work: the Balerica Bank network built with `create_balerica_vpc.sh` and checked with the AWS CLI and console, plus my evidence for the reading, the quiz and the binary practice.

---

## Contents

| File | What it is |
|------|------------|
| [`README.md`](README.md) | This file: evidence tables and build walkthrough |
| [`balerica_script_runbook.md`](balerica_script_runbook.md) | Theo's runbook for downloading and running the script (originally `readme.md`, renamed so this README could go here) |
| [`VPC_cli_runbook.md`](VPC_cli_runbook.md) | The manual, command-by-command build |
| [`balerica_vpc_explanation.md`](balerica_vpc_explanation.md) | Line-by-line tour of the create script |
| [`RFC_1918_Explanation.md`](RFC_1918_Explanation.md) | RFC 1918 private ranges and subnetting |
| [`create_balerica_vpc.sh`](create_balerica_vpc.sh) | Builds the VPC, IGW, 3 route tables and 9 subnets; writes `balerica-network.env` |
| [`delete_balerica_vpc.sh`](delete_balerica_vpc.sh) | Guarded teardown: deletes only resources recorded in the state file |
| [`homework/`](homework/) | Assignment and all screenshots |

> `balerica-network.env` is git-ignored on purpose: it holds live resource IDs.

---

## The network: Balerica Bank (`10.20.0.0/16`, us-east-1)

```
                         Internet
                            │
                     ┌──────┴──────┐
                     │ balerica-igw │
                     └──────┬──────┘
┌───────────────────────────┼─────────────── balerica-vpc  10.20.0.0/16 ──┐
│                  balerica-public-rt  (0.0.0.0/0 → IGW)                  │
│   us-east-1a              us-east-1b              us-east-1c            │
│  ┌──────────────┐        ┌──────────────┐        ┌──────────────┐       │
│  │ public-a     │        │ public-b     │        │ public-c     │       │
│  │ 10.20.1.0/24 │        │ 10.20.2.0/24 │        │ 10.20.3.0/24 │       │
│  ├──────────────┤        ├──────────────┤        ├──────────────┤       │
│  │ private1-a   │        │ private1-b   │        │ private1-c   │  ◄── balerica-private1-rt (local only)
│  │ 10.20.11.0/24│        │ 10.20.12.0/24│        │ 10.20.13.0/24│       │
│  ├──────────────┤        ├──────────────┤        ├──────────────┤       │
│  │ private2-a   │        │ private2-b   │        │ private2-c   │  ◄── balerica-private2-rt (local only)
│  │ 10.20.21.0/24│        │ 10.20.22.0/24│        │ 10.20.23.0/24│       │
│  └──────────────┘        └──────────────┘        └──────────────┘       │
└─────────────────────────────────────────────────────────────────────────┘
```

| Tier | us-east-1a | us-east-1b | us-east-1c | Auto-assign public IP | Route to internet |
|------|-----------|-----------|-----------|:---:|:---:|
| Public | 10.20.1.0/24 | 10.20.2.0/24 | 10.20.3.0/24 | ✅ | ✅ via IGW |
| Private 1 | 10.20.11.0/24 | 10.20.12.0/24 | 10.20.13.0/24 | ❌ | ❌ |
| Private 2 | 10.20.21.0/24 | 10.20.22.0/24 | 10.20.23.0/24 | ❌ | ❌ |

**Why are the two private route tables separate when their routes are the same?** Today both hold only the `local` route. Keeping them apart lets each private tier change on its own later. For example, an app tier could get a NAT gateway route while the database tier stays fully isolated. You could do that without re-associating subnets.

---

## Build walkthrough (screenshots)

All screenshots are in [`homework/`](homework/).

### 1. Run the script: identity check and subnet creation
The script runs `aws sts get-caller-identity` first, so it builds in the account I intended. It then prints each subnet as it creates it.

![Caller identity and subnet IDs](homework/balerica_01_caller_identity_and_subnet_ids.jpg)

### 2. Subnet summary
At the end, the script lists all 9 subnets with their AZ, CIDR and whether they auto-assign public IPs. Only `public-*` shows `True`.

![DescribeSubnets table](homework/balerica_02_describe_subnets_table.jpg)

### 3. State file
Every resource ID is saved to `balerica-network.env`. The teardown script reads this file, so it never has to look up resources by guessing.

![balerica-network.env resource IDs](homework/balerica_03_network_env_resource_ids.jpg)

### 4. Verification with the AWS CLI

| Check | Result | Screenshot |
|-------|--------|------------|
| Load state file, confirm account | `source ./balerica-network.env` + `sts get-caller-identity` | ![](homework/balerica_04_source_env_sts_identity.jpg) |
| Subnet count | `9` | ![](homework/balerica_05_subnet_count_9.jpg) |
| Internet Gateway | `balerica-igw` is `available`, attached to the VPC | ![](homework/balerica_06_internet_gateway_attached.jpg) |
| Public route table | `10.20.0.0/16 → local`, `0.0.0.0/0 → igw-…` | ![](homework/balerica_07_public_rt_routes.jpg) |
| Private route tables | `10.20.0.0/16 → local` only, with no internet route | ![](homework/balerica_08_private_rt_routes.jpg) |
| Route table associations | public-rt 3, private1-rt 3, private2-rt 3, main 0 | ![](homework/balerica_09_route_table_associations.jpg) |
| VPC DNS | `enableDnsSupport: true`, `enableDnsHostnames: true` | ![](homework/balerica_10_vpc_dns_attributes.jpg) |

### 5. Changing the prefix on paper (no new infrastructure)
The plan for `NETWORK_PREFIX=10.30`, shown with `echo` only. It produces the same 3×3 layout without creating anything in AWS.

![Prefix change with echo](homework/balerica_11_prefix_change_echo_10.30.jpg)

### 6. Console confirmation
The VPC resource map shows 9 subnets, 4 route tables (3 custom plus the main table) and the IGW:

![VPC resource map](homework/balerica_12_console_vpc_resource_map.jpg)

The public route table explicitly associates all three public subnets:

![Public RT subnet associations](homework/balerica_13_console_public_rt_subnet_associations.jpg)

---

## Evidence: required (homework section 8)

| Item | File | Done? |
|------|------|-------|
| Bahga section 2.6 | — | _Yes / No_ |
| `RFC_1918_Explanation.md` | — | _Yes / No_ |
| Maarek SAA Section 27 | [`homework/Maarek_Section27_quiz.jpg`](homework/Maarek_Section27_quiz.jpg) | ✅ Yes (18/23) |
| Subnet Mask - Explained video | — | _Yes / No_ |
| Professor Messer Network+ 1.6 and 1.7 | — | _Yes / No_ |
| Network architecture | `network_architecture_YourNameHere.txt` | ⬜ Not yet |
| Class EC2 lab in my VPC: port 80, one per public subnet | `public_subnet_a.jpg`, `public_subnet_b.jpg`, `public_subnet_c.jpg` | ⬜ Not yet |
| EC2 instance table (Section 5.4) | in this README | ⬜ Not yet |
| Notes: how I put each EC2 in a different subnet | `lesson4_notes.md` | ⬜ Not yet |
| Cisco Binary Game | [`homework/binary_game_high_score.jpg`](homework/binary_game_high_score.jpg) | ✅ Yes (10050) |
| Subnetting practice (20 questions) | `subnetting_practice_YourNameHere.txt` | ⬜ Not yet |

- **My binary game high score:** 10050 (level 4)
- **Subnetting practice: how many I got right on the first try (out of 20), and the one that took me longest:** _TBD_
- **My VPC CIDR and region:** `10.1YY.0.0/16` in `us-east-1` _(replace YY with your birth-year digits)_
- **The hardest part of the design, in 2–3 sentences:** _TBD_

<details>
<summary>Quiz and game screenshots</summary>

**Maarek Section 27 quiz:** 18 out of 23, with the date in the taskbar

![Maarek Section 27 quiz](homework/Maarek_Section27_quiz.jpg)

![Maarek Section 27 quiz results](homework/Maarek_Section27_quiz_results.jpg)

**Cisco Binary Game:** high score 10050, level 4

![Binary game high score](homework/binary_game_high_score.jpg)

</details>

### EC2 instance table (homework section 5.4)

| Instance | Date (local) | Time zone | AZ | Public subnet (from my design) | Private IPv4 | VPC ID | Instance ID | Public IPv4 DNS | Screenshot | Terminated? |
|----------|--------------|-----------|----|--------------------------------|--------------|--------|-------------|-----------------|------------|-------------|
| A | | | | | | | | | `public_subnet_a.jpg` | |
| B | | | | | | | | | `public_subnet_b.jpg` | |
| C | | | | | | | | | `public_subnet_c.jpg` | |

---

## Evidence: extra credit (BAM)

| Item | Requirement | Screenshot | Done? |
|------|-------------|------------|-------|
| BAM_7.1 | `check_my_vpc.py` prints `PLAN OK` | `BAM_7.1.jpg` | ⬜ |
| BAM_7.2 | Jira backlog with story points | `BAM_7.2a.jpg`, `BAM_7.2b.jpg` | ⬜ |
| BAM_7.3 | Change request approved by a classmate | `BAM_7.3a.jpg`, `BAM_7.3b.jpg` | ⬜ |
| BAM_7.4 | All 9 subnets in Resource map, then deleted | `BAM_7.4.jpg` | ⬜ |
| BAM_7.5 | Teardown ticket done | `BAM_7.5.jpg` | ⬜ |
| BAM_7.6 | `vpc_to_jira.py` creates epic + tasks | `BAM_7.6.jpg` | ⬜ |
| BAM_7.7 | Runbook Steps 0–3, `bash -n` passes | `BAM_7.7.jpg` | ⬜ |

---

## Teardown

AWS keeps billing for whatever is left behind. When the module is done:

```bash
cd lesson4_vpc
bash delete_balerica_vpc.sh            # reads balerica-network.env
```

The script refuses to run unless the VPC holds no EC2 instances, network interfaces (ENIs), NAT gateways, endpoints, custom security groups, custom network ACLs or RDS subnet groups. It deletes only the IDs recorded in the state file.

- [ ] Balerica VPC torn down
- [ ] EC2 → Volumes and Elastic IPs checked for leftovers
