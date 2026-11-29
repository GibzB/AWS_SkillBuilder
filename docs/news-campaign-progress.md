# 30 Days of AWS News: Progress Checklist

Campaign: `aws-news-30` ("30 Days of AWS News")

> 🔥 **Current posting streak: Day 4** — keep publishing consecutive days to extend the chain.

Three stages per day:

- **S3**: article generated, validated, and published to S3/CloudFront (automated).
- **BC draft**: filled into the Builder Center editor (title/description/body + auto-tags) via the assisted tool.
- **BC published**: you clicked Publish on Builder Center (live post).
- **Streak**: consecutive-posting counter for the 30 daily rows. 🔥 N = Nth day of the unbroken chain; `· broken` = not published yet.
- **W rows**: the Sunday weekly roundups. They are tracked separately and never change the daily streak or the banner.

Notes hold the AWS service and the announcement date once a day has been drafted.

Command to draft a day:

```
scripts/run.sh publish --news --from N --to N --auto-tags
```

Command to draft a weekly roundup:

```
scripts/run.sh publish --news --week N --auto-tags
```

| Day | Topic | S3 | BC draft | BC published | Streak | Notes |
|----:|-------|:--:|:--------:|:------------:|:------:|-------|
| 1 | News day 1 | ⬜ | ✅ | ✅ | 🔥 1 | |
| 2 | News day 2 | ⬜ | ✅ | ✅ | 🔥 2 | CloudWatch, PagerDuty |
| 3 | News day 3 | ⬜ | ✅ | ✅ | 🔥 3 | ELB, Envoy |
| 4 | News day 4 | ⬜ | ✅ | ✅ | 🔥 4 | RDS, PostgreSQL |
| 5 | News day 5 | ⬜ | ⬜ | ⬜ | · broken | |
| 6 | News day 6 | ⬜ | ⬜ | ⬜ | · broken | |
| 7 | News day 7 | ⬜ | ⬜ | ⬜ | · broken | |
| 8 | News day 8 | ⬜ | ⬜ | ⬜ | · broken | |
| 9 | News day 9 | ⬜ | ⬜ | ⬜ | · broken | |
| 10 | News day 10 | ⬜ | ⬜ | ⬜ | · broken | |
| 11 | News day 11 | ⬜ | ⬜ | ⬜ | · broken | |
| 12 | News day 12 | ⬜ | ⬜ | ⬜ | · broken | |
| 13 | News day 13 | ⬜ | ⬜ | ⬜ | · broken | |
| 14 | News day 14 | ⬜ | ⬜ | ⬜ | · broken | |
| 15 | News day 15 | ⬜ | ⬜ | ⬜ | · broken | |
| 16 | News day 16 | ⬜ | ⬜ | ⬜ | · broken | |
| 17 | News day 17 | ⬜ | ⬜ | ⬜ | · broken | |
| 18 | News day 18 | ⬜ | ⬜ | ⬜ | · broken | |
| 19 | News day 19 | ⬜ | ⬜ | ⬜ | · broken | |
| 20 | News day 20 | ⬜ | ⬜ | ⬜ | · broken | |
| 21 | News day 21 | ⬜ | ⬜ | ⬜ | · broken | |
| 22 | News day 22 | ⬜ | ⬜ | ⬜ | · broken | |
| 23 | News day 23 | ⬜ | ⬜ | ⬜ | · broken | |
| 24 | News day 24 | ⬜ | ⬜ | ⬜ | · broken | |
| 25 | News day 25 | ⬜ | ⬜ | ⬜ | · broken | |
| 26 | News day 26 | ⬜ | ⬜ | ⬜ | · broken | |
| 27 | News day 27 | ⬜ | ⬜ | ⬜ | · broken | |
| 28 | News day 28 | ⬜ | ⬜ | ⬜ | · broken | |
| 29 | News day 29 | ⬜ | ⬜ | ⬜ | · broken | |
| 30 | News day 30 | ⬜ | ⬜ | ⬜ | · broken | |
| W1 | Weekly roundup 1 | ⬜ | ⬜ | ⬜ | · broken | |
| W2 | Weekly roundup 2 | ⬜ | ⬜ | ⬜ | · broken | |
| W3 | Weekly roundup 3 | ⬜ | ⬜ | ⬜ | · broken | |
| W4 | Weekly roundup 4 | ⬜ | ⬜ | ⬜ | · broken | |
| W5 | Weekly roundup 5 | ⬜ | ⬜ | ⬜ | · broken | W5 only if a fifth Sunday falls in the run |
