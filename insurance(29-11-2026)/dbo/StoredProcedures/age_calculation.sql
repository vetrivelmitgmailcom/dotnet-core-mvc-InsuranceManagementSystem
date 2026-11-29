CREATE PROCEDURE age_calculation
(@customer_id BIGINT,@age INT OUTPUT)
AS
BEGIN
  SET NOCOUNT ON;
  SELECT @age=DATEDIFF(year, pd.Dob, GETDATE()) FROM insurance.personal_details pd where pd.customer_id=@customer_id;
END

GO

