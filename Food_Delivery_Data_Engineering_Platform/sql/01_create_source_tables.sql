/*
  Food Delivery Data Engineering Platform
  Reconstructed source-table setup script.

  IMPORTANT:
  - Reconstructed from the schema metadata retrieved from the existing
    food_delivery_source database.
  - Intended for setting up a NEW/empty Azure SQL database.
  - Do NOT run this against the existing database: its source tables already exist.
  - No IDENTITY columns or foreign-key constraints were found for the seven
    source tables in the metadata checks performed.
  - Primary keys are included as verified. The original physical index type
    (clustered/nonclustered) was not inspected; SQL Server will use its default.
*/

-- Run while connected to the target database (for example, food_delivery_source).

IF OBJECT_ID(N'dbo.cuisines', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.cuisines
    (
        cuisine_id   int            NOT NULL,
        cuisine_name nvarchar(100)  NULL,
        CONSTRAINT PK_cuisines PRIMARY KEY (cuisine_id)
    );
END;
GO

IF OBJECT_ID(N'dbo.customer', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.customer
    (
        customer_id       int            NOT NULL,
        first_name        nvarchar(100)  NULL,
        last_name         nvarchar(100)  NULL,
        email             nvarchar(255)  NULL,
        phone             nvarchar(50)   NULL,
        gender            nvarchar(30)   NULL,
        date_of_birth     nvarchar(50)   NULL,
        city              nvarchar(100)  NULL,
        registration_date nvarchar(50)   NULL,
        is_active         nvarchar(20)   NULL,
        CONSTRAINT PK_customer PRIMARY KEY (customer_id)
    );
END;
GO

IF OBJECT_ID(N'dbo.items', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.items
    (
        item_id                  int            NOT NULL,
        restaurant_id            int            NULL,
        cuisine_id               int            NULL,
        item_name                nvarchar(255)  NULL,
        category                 nvarchar(100)  NULL,
        description              nvarchar(MAX)  NULL,
        price                    nvarchar(50)   NULL,
        is_vegetarian            nvarchar(20)   NULL,
        is_available             nvarchar(20)   NULL,
        preparation_time_minutes nvarchar(50)   NULL,
        created_at               nvarchar(50)   NULL,
        CONSTRAINT PK_items PRIMARY KEY (item_id)
    );
END;
GO

IF OBJECT_ID(N'dbo.order_items', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.order_items
    (
        order_item_id int           NOT NULL,
        order_id      int           NULL,
        item_id       int           NULL,
        quantity      nvarchar(50)  NULL,
        unit_price    nvarchar(50)  NULL,
        subtotal      nvarchar(50)  NULL,
        CONSTRAINT PK_order_items PRIMARY KEY (order_item_id)
    );
END;
GO

IF OBJECT_ID(N'dbo.orders', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.orders
    (
        order_id         int            NOT NULL,
        customer_id      int            NULL,
        restaurant_id    int            NULL,
        order_date       nvarchar(50)   NULL,
        order_status     nvarchar(50)   NULL,
        total_amount     nvarchar(50)   NULL,
        payment_method   nvarchar(50)   NULL,
        payment_status   nvarchar(50)   NULL,
        delivery_address nvarchar(500)  NULL,
        delivery_time    nvarchar(50)   NULL,
        CONSTRAINT PK_orders PRIMARY KEY (order_id)
    );
END;
GO

IF OBJECT_ID(N'dbo.restaurant', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.restaurant
    (
        restaurant_id         int            NOT NULL,
        restaurant_name       nvarchar(255)  NULL,
        city                  nvarchar(100)  NULL,
        address               nvarchar(500)  NULL,
        phone                 nvarchar(50)   NULL,
        rating                nvarchar(50)   NULL,
        average_cost_for_two  nvarchar(50)   NULL,
        is_active             nvarchar(20)   NULL,
        registration_date     nvarchar(50)   NULL,
        CONSTRAINT PK_restaurant PRIMARY KEY (restaurant_id)
    );
END;
GO

IF OBJECT_ID(N'dbo.restaurant_cuisines', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.restaurant_cuisines
    (
        restaurant_id int           NOT NULL,
        cuisine_id    int           NOT NULL,
        created_at    nvarchar(50)  NULL,
        CONSTRAINT PK_restaurant_cuisines PRIMARY KEY (restaurant_id, cuisine_id)
    );
END;
GO
