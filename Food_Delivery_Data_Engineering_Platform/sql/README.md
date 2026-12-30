Food Delivery Data Engineering Platform - SQL setup scripts

Files:
1. 01_create_source_tables.sql
   Reconstructs the seven source-table definitions and verified primary keys.

2. 02_enable_change_tracking.sql
   Enables database Change Tracking with 7-day retention and auto-cleanup,
   then enables tracking with updated-column tracking on each source table.

3. 03_create_and_seed_watermark.sql
   Creates the watermark table if missing and inserts the seven initial
   table pointers using the current Change Tracking version.

Run order for a NEW/empty database:
1. Create the seven source tables.
2. Enable Change Tracking.
3. Create and seed the watermark table.

Important:
These are reconstructed setup scripts based on metadata retrieved from the
existing Azure SQL database. They are not recovered copies of the original
queries. Do not execute them against the existing project database merely to
save them: its source tables, Change Tracking settings, and watermark table
already exist. The scripts do not include INSERT statements for the original
food-delivery source records.

No passwords, connection strings, or access keys belong in these files.
