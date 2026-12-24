---
title: "Plan 2018"
date: 2020-10-06T00:00:45+00:00
draft: false
weight: 10
# The list of courses is the page of the section, /unmsm/. This one holds the
# courses and what they share.
build:
  render: never
  list: always
cascade:
  - params:
      featured: false
      images: []
      math: false
      toc: true
    target:
      kind: page
      path: /unmsm/pregrado/plan-2018/**
  - params:
      contributors: ["david-duran"]
      images: []
      layout: "single"
    target:
      kind: section
      path: /unmsm/pregrado/plan-2018/**
---
