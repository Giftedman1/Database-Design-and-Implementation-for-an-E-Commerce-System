USE [GlobalGadgets]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-----------------------------------------------------------
--===============| Create Reviews Table |===============--
-- Purpose: Stores customer feedback for delivered orders.
-----------------------------------------------------------

CREATE TABLE [dbo].[Reviews](
    [review_id]     [int] IDENTITY (1,1)    NOT NULL,
    [order_id]      [int]                   NOT NULL,
    [customer_id]   [int]                   NOT NULL,
    [rating]        [int]                   NOT NULL,
    [comment]       [nvarchar](MAX)         NULL,
    [review_date]   [datetime]              NOT NULL DEFAULT SYSUTCDATETIME(),

    -- Primary Key
    CONSTRAINT [PK_Reviews_reviewID] PRIMARY KEY CLUSTERED
        ([review_id] ASC)
        ON [PRIMARY],

    -- Foreign Keys
    CONSTRAINT [FK_Reviews_Orders]
        FOREIGN KEY ([order_id])
        REFERENCES [dbo].[Orders] ([order_id]),

    CONSTRAINT [FK_Reviews_Customer]
        FOREIGN KEY ([customer_id])
        REFERENCES [dbo].[Customers] ([customer_id]),

    -- Check Constraint: Rating must be between 1 and 5
    CONSTRAINT [CK_Reviews_Rating]
        CHECK ([rating] BETWEEN 1 AND 5),

    -- Unique Constraint: One review per order
    CONSTRAINT [UQ_Reviews_Order]
        UNIQUE ([order_id])

) ON [PRIMARY]
GO

-----------------------------------------------------------
--===============| Create Nonclustered Index for customer_id |===============--

CREATE NONCLUSTERED INDEX [IX_Reviews_CustomerID]
    ON [dbo].[Reviews]
    ([customer_id] ASC)
    ON [PRIMARY]
GO
