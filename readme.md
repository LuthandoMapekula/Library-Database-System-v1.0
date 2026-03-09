---
tags:
  - readme
date: 2026-03-09T10:58:00
version: v1.0.0
status: complete
priority: low
updated: 2026-03-09T10:58:00
title: Library Database System v1.0
---
# Library Database System v1.0
This is project is a refactored version of a school database project, focusing on efficient relational modeling.

---
[[Git]] Project: Library Database System v1.0: School Project Reboot.
A basic database system for managing library resources and user traffic.
## technical write-up
A relational database solution designed to manage book inventory, member registration and loan tracking for a small library.

### Technology Architecture
- Database: SQL
- Documentation: Markdown

### Database Schema Design
The system is built on primary entities:
- Books: Core information and classification.
- Members: Registered library user profiles.
- Loans: Transactional history connecting borrowed books to members.

### Prerequisites
Install a compatible SQL client
pip install pyodbc

## Setup
Clone the repository.
Execute file (schema.sql) in your database client.
Ensure to hide your .env from public use.




