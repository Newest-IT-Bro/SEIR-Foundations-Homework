# Lab 0 - EC2 Basics

![AWS](https://img.shields.io/badge/AWS-CLOUD-F3702A?style=for-the-badge)
![EC2](https://img.shields.io/badge/AWS-EC2-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white)
![Amazon Linux](https://img.shields.io/badge/AMAZON%20LINUX-2023-232F3E?style=for-the-badge&logo=linux&logoColor=white)
![Region](https://img.shields.io/badge/REGION-EU--WEST--2-4B8BBE?style=for-the-badge)

# Mission Objective
* Launch your first EC2 instance from a launch template, connect to it over SSH, and confirm it is healthy.
* Learn that a running instance costs money even when it is idle, and know how to stop it.

# Checkpoints

1. [Prerequisites](#prerequisites)
2. [Step-1 - Launch from template](#step-1---launch-from-template)
3. [Step-2 - Connect over SSH](#step-2---connect-over-ssh)
4. [Step-3 - Check the instance](#step-3---check-the-instance)
5. [Step-4 - Cost check](#step-4---cost-check)
6. [Errors](#errors)
7. [Deliverables](#deliverables)
8. [Final Step - Teardown](#final-step---teardown)

# Prerequisites
* An AWS account with permission to use EC2 and launch templates
* An EC2 key pair (the lab screenshots use `balerica-key`) and its `.pem` file on your computer
* An SSH client (Terminal on macOS/Linux, or Windows Terminal / OpenSSH on Windows)
* Region set to **eu-west-2 (London)**

# Step-1 - Launch from template

1. In the EC2 console, open **Launch templates** and select `seir-foundations-lab0`.
2. Check the template details: AMI, instance type (`t2.micro` in the template, `t3.micro` on the instances in the screenshots), and the key pair.
3. Launch an instance from the template.
4. Confirm the launch succeeded and note the new instance ID.

See screenshots below

![Launch template details](Screenshot%202026-11-16%20234445.jpg)

![Launch initiated successfully](Screenshot%202026-11-16%20234406.jpg)

# Step-2 - Connect over SSH

1. Select the instance, choose **Connect**, then open the **SSH client** tab.
2. Copy the example `ssh` command. It uses the `ec2-user` login and your key pair.
3. Run the command from the folder that holds your `.pem` file. Wait until the instance shows **Running** with **3/3 checks passed** first.

See screenshots below

![Connect to instance, SSH client tab](Screenshot%202026-11-17%20025641.jpg)

![Connect to instance, second instance](Screenshot%202026-11-17%20030120.jpg)

# Step-3 - Check the instance

1. After login, the welcome dashboard shows the hostname, uptime, CPU, memory, disk and zone.
2. Run `seir-dashboard` at any time to see the dashboard again.

See screenshots below

![Amazon Linux welcome dashboard](Screenshot%202026-11-17%20025848.jpg)

# Step-4 - Cost check

Low CPU does not mean free. Charges depend on instance type, running time, storage, network usage and your account's free-tier status.

* Check **AWS Billing > Free Tier** and **Cost Explorer**.
* Set a budget alert.
* Stop the instance when the lab is done. EBS storage can still cost money while the instance is stopped.

# Errors

Record any errors you hit here: the exact message, what caused it, and how you fixed it.

* TODO

# Deliverables
* Screenshot of the launch success message.
* Screenshot of the SSH session with the dashboard.
* Notes on the cost check and on when you stopped the instance.

# Final Step - Teardown
* Stop or terminate the instance from the EC2 console.
* Confirm in the console that the instance state is **Stopped** or **Terminated**.
* Check **Billing** the next day to make sure nothing is still running.

# Author
Benjamin Cooper 
