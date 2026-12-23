USE [GlobalGadgets]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-----------------------------------------------------------
--===============| TRIGGER 4: Validate Order Review |===============--
-- Purpose: Ensure customers can only review their own
-- delivered orders.
-----------------------------------------------------------

CREATE OR ALTER TRIGGER dbo.trg_ValidateOrderReview
ON dbo.Reviews
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Validate order ownership and delivery status
    IF UPDATE(order_id) OR UPDATE(customer_id)
    BEGIN

        IF EXISTS
        (
            SELECT 1
            FROM INSERTED i
            WHERE NOT EXISTS
            (
                SELECT 1
                FROM dbo.Orders o
                WHERE o.order_id = i.order_id
                    AND o.customer_id = i.customer_id
                    AND o.order_status = 'Delivered'
            )
        )
        BEGIN
            THROW 50001,
            'Customers can only review their own delivered orders.',
            1;
        END;

    END;
END;
GO
