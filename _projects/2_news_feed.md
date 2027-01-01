---
layout: page
title: Personalized Newsfeed on AWS
description: A scalable news recommender built on serverless AWS services.
importance: 3
img: assets/img/projects/newsfeed-dashboard.jpg
result: 8 news sections in one dashboard
github: https://github.com/puchapavan/personalized-news-feed-using-aws
---

A personalized news aggregation platform that adapts to each reader's preferences in real time. It runs on serverless AWS infrastructure, with AWS Lambda for processing and S3 for storage, and a React front end.

{% include figure.liquid loading="eager" path="assets/img/projects/newsfeed-dashboard.jpg" title="News dashboard" class="img-fluid rounded z-depth-1" %}

<div class="caption">The dashboard, with the news sections on the left.</div>

**What it does**

- Shows live headlines from NewsAPI in eight sections: general, business, entertainment, health, science, sports, technology and global news.
- Readers pick a section from the sidebar and load its latest headlines with one click.

**Tools:** AWS Lambda, S3, Python, Streamlit, NewsAPI, React.

**Code:** [github.com/puchapavan/personalized-news-feed-using-aws](https://github.com/puchapavan/personalized-news-feed-using-aws)
