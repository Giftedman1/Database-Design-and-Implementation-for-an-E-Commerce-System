USE [GlobalGadgets]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-----------------------------------------------------------
--===============| Create Reviews Table |===============--
-- Purpose: Stores customer reviews for individual orders.
-----------------------------------------------------------

CREATE TABLE [dbo].[Reviews](
    [review_id]     [int] IDENTITY (1,1)    NOT NULL,
    [order_id]      [int]                   NOT NULL,
    [rating]        [int]                   NOT NULL,
    [comment]       [nvarchar](MAX)         NULL,
    [review_date]   [datetime]              NOT NULL DEFAULT SYSUTCDATETIME(),

    -- Primary Key
    CONSTRAINT [PK_Reviews_reviewID] PRIMARY KEY CLUSTERED
        ([review_id] ASC)
        ON [PRIMARY],

    -- Foreign Key
    CONSTRAINT [FK_Reviews_Orders]
        FOREIGN KEY ([order_id])
        REFERENCES [dbo].[Orders] ([order_id]),

    -- Check Constraint
    CONSTRAINT [CK_Reviews_Rating]
        CHECK ([rating] BETWEEN 1 AND 5),

    -- Unique Constraint: One review per order
    CONSTRAINT [UQ_Reviews_Order]
        UNIQUE ([order_id])

) ON [PRIMARY]
GO
