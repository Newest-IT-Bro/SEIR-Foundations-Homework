
# Lesson 3 Homework — A Day in My Shoes (Jira)
![Jira](https://img.shields.io/badge/JIRA-Team%20Managed%20Scrum-0052CC?style=for-the-badge&logo=jira&logoColor=white)
![Story Points](https://img.shields.io/badge/STORY%20POINTS-57-blue?style=for-the-badge)
![Work Items](https://img.shields.io/badge/WORK%20ITEMS-26-success?style=for-the-badge)
![Estimation](https://img.shields.io/badge/ESTIMATION-ON-green?style=for-the-badge)

# Mission Objective
* Model one full day in Mufasa's life as a Jira backlog: 1 epic, 5 stories and 20 tasks, each work item estimated with story points.
* Space: `SEIR-Saga_Benji`, key `SSY`, team-managed Scrum (not the BAI project).

# Checkpoints

1. [Prerequisites](#prerequisites)
2. [Step-1](#step-1---space-and-estimation)
3. [Step-2](#step-2---epic)
4. [Step-3](#step-3---stories)
5. [Step-4](#step-4---tasks)
6. [Step-5](#step-5---totals)
7. [Errors](#errors)
8. [Deliverables](#deliverables)
9. [Checklist](#checklist)

# Prerequisites
* Atlassian Jira account with access to create a team-managed Scrum space
* Basic understanding of epics, stories, tasks and story points
* Patience & lots of coffee

# Step-1 - Space and Estimation

Create the space `SEIR-Saga_Benji` (key `SSY`) and turn on **Estimation → Story points** in Space settings → Features.

See screenshot: `screenshots/jira_estimation_on.jpg`

# Step-2 - Epic

Epic **SSY-1** `A day in my shoes - Mufasa`. The epic has no story point estimate of its own (cleared, shown empty).

See screenshot: `screenshots/jira_epic_points_column.jpg` (child items table with the **Story point estimate** column)

# Step-3 - Stories

Five stories, each a child of SSY-1.

| Key | Summary | Story points |
|-----|---------|--------------|
| SSY-2 | As a Lion, I rule over my kingdom, the reason - there is non. I rule it because i do. | 5 |
| SSY-7 | As a king, I guard my land so my pride is safe | 4 |
| SSY-14 | As a father, I teach and care for my family so the next generation is ready | 1 |
| SSY-20 | As a brother, I have to be careful of Scar | 2 |
| SSY-26 | As a Warrior, these damn hyenas are on my last nerve | 3 |

# Step-4 - Tasks

Twenty tasks, each a child of SSY-1, grouped by time of day.

| Key | Task | Story points |
|-----|------|--------------|
| SSY-3 | [Morning] Wake up on the African Paradise at sunrise | 1 |
| SSY-4 | [Breakfast] Eat a healthy breakfast of fresh meat | 2 |
| SSY-5 | [Work] Get the morning report from Zazu | 2 |
| SSY-6 | [Afternoon] Walk the river crossing path | 1 |
| SSY-9 | [Morning] Drink at the watering hole | 1 |
| SSY-10 | [Work] Patrol the Pride Lands borders | 5 |
| SSY-11 | [Afternoon] Mentor Simba on leadership | 3 |
| SSY-12 | [Lunch] Eat lunch from the kill | 1 |
| SSY-16 | [Morning] Groom mane and paws | 2 |
| SSY-17 | [Work] Teach Simba to track prey | 1 |
| SSY-18 | [Evening] Eat a healthy dinner | 2 |
| SSY-19 | [Evening] Talk with family by the fire | 2 |
| SSY-22 | [Morning] Greet the pride | 2 |
| SSY-23 | [Work] Check water holes for drought | 3 |
| SSY-24 | [Lunch] Nap in the acacia shade | 1 |
| SSY-25 | [Evening] Review the patrol report with Zazu | 2 |
| SSY-27 | [Brunch] Eat a healthy Brunch of fresh meat | 2 |
| SSY-28 | [Work] Trek to the Gorge lookout | 4 |
| SSY-29 | [Bedtime] Groom before sleep | 3 |
| SSY-30 | [Bedtime] Fall asleep on Pride Rock | 2 |

# Step-5 - Totals

* **Stories:** 5 (SSY-2, SSY-7, SSY-14, SSY-20, SSY-26). Minimum is 5, all have points.
* **Tasks:** 20 (SSY-3 to SSY-30, excluding stories). Minimum is 20, all have points.
* **Story points:** 15 (stories) + 42 (tasks) = **57**. The epic's points are not included.
* **Space name and key:** `SEIR-Saga_Benji` / `SSY`
* **Biggest task and why it was estimated that way:** The biggest task was making sure every story and task matched the story it sat under, so each task clearly belonged to its parent. Learning how the Jira hierarchy worked (epic → stories → tasks, plus story points) took the most effort.

# Errors

> **Before submitting:** Keys SSY-8, SSY-13, SSY-15 and SSY-21 do not exist in the space. They were either deleted or never created, so the numbering has gaps.

* `screenshots/jira_backlog_tasks.jpg` is an earlier capture: it still shows SSY-27 as `[Breakfast]` and duplicates SSY-4. SSY-27 was later renamed to `[Brunch]`, as shown in `jira_list_all_items_2.jpg`.

See screenshots below:

![Backlog with all 20 tasks (earlier capture, SSY-27 still named Breakfast)](screenshots/jira_backlog_tasks.jpg)

# Deliverables

Screenshots of the space, epic, stories and tasks. Names and account identifiers are blacked out.

| File | Shows | Status |
|------|-------|--------|
| `screenshots/jira_estimation_on.jpg` | Space settings → Features, Estimation ON, Story points selected | OK |
| `screenshots/jira_epic_points_column.jpg` | Epic SSY-1 with the child items table showing the **Story point estimate** column | OK. Use as the epic screenshot. |
| `screenshots/jira_story.jpg` | Story SSY-2 with Parent SSY-1, description, and Story point estimate 5 | OK |
| `screenshots/jira_task.jpg` | Task SSY-11 with Parent SSY-1, description, and Story point estimate 3 | OK |
| `screenshots/jira_backlog_tasks.jpg` | Backlog with all 20 tasks and their points | OK. Best task-points screenshot, but predates the SSY-27 rename. |
| `screenshots/jira_backlog_stories.jpg` | Backlog filtered to the 5 stories and their points | OK |
| `screenshots/jira_list_all_items_2.jpg` | List view, 21 of 21: the epic and all 20 work items, with SSY-27 renamed to `[Brunch]` | Supporting evidence for the item count. No points column. |
| `screenshots/jira_story_SSY-2.jpg` | Story SSY-2, Story point estimate 5 | OK |
| `screenshots/jira_story_SSY-7.jpg` | Story SSY-7, Story point estimate 4 | OK |
| `screenshots/jira_story_SSY-14.jpg` | Story SSY-14, Story point estimate 1 | OK |
| `screenshots/jira_story_SSY-20.jpg` | Story SSY-20, Story point estimate 2 | OK |
| `screenshots/jira_story_SSY-26.jpg` | Story SSY-26, Story point estimate 3 | OK |

# Checklist

- [x] Space `SEIR-Saga_Benji` created as team-managed Scrum (not the BAI project)
- [x] Estimation → Story points turned on and screenshotted
- [x] 1 epic: SSY-1 `A day in my shoes - Mufasa`
- [x] At least 5 stories with the epic as Parent: 5, all with points
- [x] At least 20 tasks with the epic as Parent: 20, all with points
- [x] The epic has no story point estimate (cleared, shown empty in `jira_epic_points_column.jpg`)
- [ ] Every story and task has a description of at least 2 sentences (not verifiable from the screenshots)
- [x] Whole day covered from alarm to sleep
- [x] Epic screenshot shows the story points column (`jira_epic_points_column.jpg`)

# Author
BenjaminCooper-WAF
