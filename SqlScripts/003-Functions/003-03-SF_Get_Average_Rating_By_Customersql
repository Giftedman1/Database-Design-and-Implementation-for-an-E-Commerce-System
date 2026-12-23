USE [GlobalGadgets]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

/*************************************************************
 Purpose: Returns the average rating given by a customer
 across their reviewed orders.

 This helps identify customers who consistently report
 satisfactory or unsatisfactory purchase experiences.
*************************************************************/

CREATE OR ALTER FUNCTION dbo.SF_Get_Average_Rating_By_Customer
(
    @CustomerID INT
)
RETURNS DECIMAL(5,2)
AS
BEGIN
    DECLARE @AvgRating DECIMAL(5,2);

    SELECT @AvgRating = AVG(CAST(rating AS DECIMAL(5,2)))
    FROM dbo.Reviews
    WHERE customer_id = @CustomerID;

    RETURN @AvgRating;
END;
GO

-- Example Usage:
SELECT dbo.SF_Get_Average_Rating_By_Customer(3) AS AvgRating;
GO
