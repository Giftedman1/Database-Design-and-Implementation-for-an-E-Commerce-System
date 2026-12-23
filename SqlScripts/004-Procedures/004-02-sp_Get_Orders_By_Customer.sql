USE [GlobalGadgets]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-----------------------------------------------------------
--===============| Stored Procedure: sp_GetOrdersByCustomer |===============--
-- Purpose: Show all orders placed by a specific customer
-- and the total successful payments for each order.
-----------------------------------------------------------

CREATE OR ALTER PROCEDURE sp_GetOrdersByCustomer
    @CustomerID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        o.order_id,
        o.order_date,
        o.order_status,
        COALESCE(SUM(p.payment_amount), 0) AS TotalAmountPaid
    FROM dbo.Orders o
    LEFT JOIN dbo.Payments p 
        ON o.order_id = p.order_id
        AND p.payment_status = 'Success'
    WHERE o.customer_id = @CustomerID
    GROUP BY 
        o.order_id,
        o.order_date,
        o.order_status
    ORDER BY o.order_date DESC;
END;
GO

-- To execute
EXEC sp_GetOrdersByCustomer @CustomerID = 3;
GO
