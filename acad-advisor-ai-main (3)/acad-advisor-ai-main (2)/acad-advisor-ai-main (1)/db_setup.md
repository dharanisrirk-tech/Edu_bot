# Database Setup Guide

This guide details how to set up the MySQL database for the EduBot AI Assistant application.

## Database Import Instructions

The database structure and initial data are stored in the SQL file:
- `edubot.sql` (located in this directory)

### Steps to Import:

1. **Connect to your MySQL server**:
   ```bash
   mysql -u your_username -p
   ```

2. **Create the database**:
   ```sql
   CREATE DATABASE edubot;
   USE edubot;
   ```

3. **Import the SQL schema**:
   ```bash
   mysql -u your_username -p edubot < edubot.sql
   ```

4. **Verify import**:
   Check if the database tables (e.g., users, conversations, queries, config) are populated.
