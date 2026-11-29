CREATE PROCEDURE calculating_premium_to_be_paid
(@premium_to_be_paid DECIMAL(10,2) OUTPUT,@amount_of_period INT,@insured_declared_value DECIMAL(10,2),@offer DECIMAL(10,2))
AS
BEGIN
   SET NOCOUNT ON;
   SET @premium_to_be_paid = (@insured_declared_value-((@insured_declared_value  *  @offer) / 100))/(@amount_of_period * 12);
END

GO

