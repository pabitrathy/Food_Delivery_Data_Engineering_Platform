/*
  Food Delivery Data Engineering Platform
  Reconstructed watermark-table setup script.

  IMPORTANT:
  - Reconstructed from the verified watermark table column definitions and
    the seven current watermark rows.
  - Intended for a NEW database after Change Tracking has been enabled.
  - Do NOT run this against the existing database if you only want to preserve
    its current watermark values.
  - The seed uses CHANGE_TRACKING_CURRENT_VERSION() rather than hard-coding 0.
    In the verified existing database, the current version and all seven
    watermark versions were 0 at the time they were checked.
*/

IF OBJECT_ID(N'dbo.ADF_ChangeTracking_Watermark', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.ADF_ChangeTracking_Watermark
    (
        table_name         nvarchar(100) NOT NULL,
        last_sync_version  bigint        NOT NULL,
        last_sync_time     datetime2     NOT NULL
    );
END;
GO

DECLARE @current_version bigint = CHANGE_TRACKING_CURRENT_VERSION();
DECLARE @sync_time datetime2 = SYSUTCDATETIME();

INSERT INTO dbo.ADF_ChangeTracking_Watermark
    (table_name, last_sync_version, last_sync_time)
SELECT
    source_tables.table_name,
    @current_version,
    @sync_time
FROM
(
    VALUES
        (N'cuisines'),
        (N'customer'),
        (N'items'),
        (N'order_items'),
        (N'orders'),
        (N'restaurant'),
        (N'restaurant_cuisines')
) AS source_tables(table_name)
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.ADF_ChangeTracking_Watermark AS watermark
    WHERE watermark.table_name = source_tables.table_name
);
GO

-- Optional verification query:
SELECT table_name, last_sync_version, last_sync_time
FROM dbo.ADF_ChangeTracking_Watermark
ORDER BY table_name;
GO
