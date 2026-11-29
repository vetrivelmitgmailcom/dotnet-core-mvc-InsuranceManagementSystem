     --parent procedure(calculating_the_offer)--
CREATE PROCEDURE calculating_premium_Amount
(@customer_id BIGINT,@amount_of_period INT,@insured_declared_value DECIMAL(10,2),@premium_to_be_paid DECIMAL(10,2) OUTPUT)
AS
BEGIN
  DECLARE @Reason varchar(200);
 BEGIN TRY
  DECLARE @offer decimal(10,2),@age INT; 
  SET NOCOUNT ON;

  IF (@customer_id IS NULL OR @customer_id = '')
      BEGIN 	
		set @Reason='The given Customer Id is Null or Empty';
		RAISERROR(@Reason,16,1);
	  END

  ELSE IF exists(select * from insurance.customers where Customer_id=@customer_id) 
   BEGIN
   
	   --sub procedure 1--	   
       EXEC age_calculation @customer_id,@age OUTPUT;   
	   
	   --sub procedure 2--
       EXEC calculate_offer @amount_of_period,@insured_declared_value,@age,@offer OUTPUT;

	   --sub procedure 3--
	   EXEC additional_offer @customer_id,@offer OUTPUT;           
	  

       --sub procedure 4--
       EXEC calculating_premium_to_be_paid @premium_to_be_paid OUTPUT,@amount_of_period,@insured_declared_value,@offer;   

   END

  ELSE
   BEGIN 
		set @Reason=concat('Customer Id ',@customer_id,' does not exist');
		RAISERROR(@Reason,16,1);
   END    
  END TRY
  BEGIN CATCH
      print ERROR_MESSAGE();
	   INSERT INTO insurance.Error_log(Reason,Date_)
	      VALUES(ERROR_MESSAGE(),GETDATE());
  END CATCH
 END

GO

