/*
  Food Delivery Data Engineering Platform
  Reconstructed Change Tracking setup script.

  IMPORTANT:
  - Reconstructed from the verified current database settings.
  - Intended for a NEW database after the seven source tables have been created.
  - Do NOT run this against the existing database: Change Tracking is already enabled.
  - Verified settings: 7-day retention, automatic cleanup ON, and
    TRACK_COLUMNS_UPDATED ON for all seven source tables.
*/

-- Run while connected to the target database (for example, food_delivery_source).
ALTER DATABASE CURRENT
SET CHANGE_TRACKING = ON
(
    CHANGE_RETENTION = 7 DAYS,
    AUTO_CLEANUP = ON
);
GO

ALTER TABLE dbo.cuisines
ENABLE CHANGE_TRACKING
WITH (TRACK_COLUMNS_UPDATED = ON);
GO

ALTER TABLE dbo.customer
ENABLE CHANGE_TRACKING
WITH (TRACK_COLUMNS_UPDATED = ON);
GO

ALTER TABLE dbo.items
ENABLE CHANGE_TRACKING
WITH (TRACK_COLUMNS_UPDATED = ON);
GO

ALTER TABLE dbo.order_items
ENABLE CHANGE_TRACKING
WITH (TRACK_COLUMNS_UPDATED = ON);
GO

ALTER TABLE dbo.orders
ENABLE CHANGE_TRACKING
WITH (TRACK_COLUMNS_UPDATED = ON);
GO

ALTER TABLE dbo.restaurant
ENABLE CHANGE_TRACKING
WITH (TRACK_COLUMNS_UPDATED = ON);
GO

ALTER TABLE dbo.restaurant_cuisines
ENABLE CHANGE_TRACKING
WITH (TRACK_COLUMNS_UPDATED = ON);
GO
