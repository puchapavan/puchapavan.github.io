---
layout: page
title: Projects
permalink: /projects/
description: Research and engineering projects.
nav: true
nav_order: 2
---

<div class="project-grid">
  {% assign sorted_projects = site.projects | sort: "importance" %}
  {% for project in sorted_projects %}
    <a class="project-card" href="{{ project.url | relative_url }}">
      <img src="{{ project.img | relative_url }}" alt="" width="960" height="540">
      <div class="project-text">
        <h2>{{ project.title }}</h2>
        <p>{{ project.description }}</p>
        <p class="project-result">{{ project.result }}</p>
      </div>
    </a>
  {% endfor %}
</div>

<style>
  .project-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(16rem, 1fr));
    gap: 1.25rem;
    margin-top: 1.5rem;
  }
  .project-card {
    display: flex;
    flex-direction: column;
    overflow: hidden;
    border: 1px solid var(--global-divider-color);
    border-radius: 8px;
    background: var(--global-card-bg-color);
    color: var(--global-text-color);
  }
  .project-card:hover,
  .project-card:focus-visible {
    border-color: var(--global-theme-color);
    color: var(--global-text-color);
    text-decoration: none;
  }
  .project-card img {
    width: 100%;
    height: auto;
    aspect-ratio: 16 / 9;
    object-fit: cover;
  }
  .project-text {
    display: flex;
    flex: 1;
    flex-direction: column;
    padding: 1.1rem 1.25rem;
  }
  .project-text h2 {
    margin: 0 0 0.5rem;
    font-size: 1.1rem;
    line-height: 1.35;
  }
  .project-text p {
    margin: 0 0 0.9rem;
    font-size: 0.95rem;
  }
  .project-text .project-result {
    margin: auto 0 0;
    color: var(--global-theme-color);
    font-weight: 500;
  }
</style>
