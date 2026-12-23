USE [GlobalGadgets]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-----------------------------------------------------------
--===============| TRIGGER 3: Update Inventory On Order Status |===============--
-- Automatically update product stock levels when an order's status changes.
-- When an order is shipped, decrease stock.
-- When a shipped order is cancelled, restore stock.
-- Prevent duplicate inventory adjustments.
-----------------------------------------------------------

CREATE OR ALTER TRIGGER dbo.trg_UpdateInventoryOnOrderStatus
ON dbo.Orders
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Only act when the order status column is updated
    IF UPDATE(order_status)
    BEGIN

        -- When an order is marked as SHIPPED, reduce stock
        UPDATE inv
        SET inv.StockLevel = inv.StockLevel - shipped.TotalQuantity,
            inv.Lastupdated = GETDATE()
        FROM dbo.Inventory inv
        INNER JOIN
        (
            SELECT
                od.product_id,
                SUM(od.quantity) AS TotalQuantity
            FROM dbo.OrderDetails od
            INNER JOIN INSERTED i
                ON od.order_id = i.order_id
            INNER JOIN DELETED d
                ON i.order_id = d.order_id
            WHERE i.order_status = 'Shipped'
              AND d.order_status IN ('Pending', 'Processing')
            GROUP BY od.product_id
        ) shipped
            ON inv.product_id = shipped.product_id;

        -- When a previously shipped order is CANCELLED,
        -- restore stock assuming the products have been returned
        UPDATE inv
        SET inv.StockLevel = inv.StockLevel + cancelled.TotalQuantity,
            inv.Lastupdated = GETDATE()
        FROM dbo.Inventory inv
        INNER JOIN
        (
            SELECT
                od.product_id,
                SUM(od.quantity) AS TotalQuantity
            FROM dbo.OrderDetails od
            INNER JOIN INSERTED i
                ON od.order_id = i.order_id
            INNER JOIN DELETED d
                ON i.order_id = d.order_id
            WHERE i.order_status = 'Cancelled'
              AND d.order_status = 'Shipped'
            GROUP BY od.product_id
        ) cancelled
            ON inv.product_id = cancelled.product_id;

    END;
END;
GO
