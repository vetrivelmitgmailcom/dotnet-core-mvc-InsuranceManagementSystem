CREATE PROCEDURE additional_offer
(@customer_id BIGINT,@offer DECIMAL(10,2) OUTPUT)
AS
BEGIN 
  DECLARE @no_of_policy int;
  SET NOCOUNT ON;
  set @no_of_policy = (select count(1) from insurance.policy_details where  Status_id=1 and Insurance_id=2 group by Customer_id having (Customer_id=@customer_id));
  

  IF @no_of_policy <= 2
   BEGIN
     SET @offer = @offer + 0.01
   END
  ELSE IF @no_of_policy <= 4
   BEGIN
     SET @offer = @offer + 0.02
   END
  ELSE IF @no_of_policy <= 6
   BEGIN
    SET @offer = @offer + 0.04
   END
  ELSE
   BEGIN
    SET @offer = @offer + 0.06
   END
  END

GO

