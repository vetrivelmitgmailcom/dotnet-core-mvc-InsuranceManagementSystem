    --sub procedure 2(calculate offer based on Amount of period and Insured declared value)--
CREATE PROCEDURE calculate_offer
(@amount_of_period INT,@insured_declared_value DECIMAL(10,2),@age INT,@offer DECIMAL(10,2) OUTPUT)
AS
BEGIN
   SET NOCOUNT ON;
   IF @amount_of_period <= 20 and @age >= 50
	     BEGIN
		     IF @insured_declared_value <= 500000
			   BEGIN
			     set @offer = 0.40;
			   END
             ELSE
			    BEGIN
				    IF @insured_declared_value <= 1000000
				       BEGIN
					      set @offer = 0.60;
					   END
                    ELSE
					   BEGIN
					      set @offer = 0.70
					   END
				END
		 END

	   ELSE
		 BEGIN
		     IF @amount_of_period <= 40 and @age >= 30
			    BEGIN
				IF @insured_declared_value <= 1000000
				    BEGIN
					     set @offer = 0.62
					END
			  	  ELSE
				    BEGIN
					  IF @insured_declared_value <= 3000000
					     BEGIN
						   set @offer = 0.69
						 END
                       ELSE
					     BEGIN
						   set @offer = 0.72
						 END
					END  
				END
		     ELSE
				BEGIN
				  IF @amount_of_period <= 70 and @age >= 10
				     BEGIN
					    IF @insured_declared_value <= 2000000
					       BEGIN
						      set @offer = 0.60
						   END
                        ELSE
					       BEGIN
						      IF @insured_declared_value <= 5000000
							     BEGIN
							       set @offer = 0.71
							     END
							  ELSE
							     BEGIN
							       set @offer = 0.82
							     END
						   END
					 END
                  ELSE
				     BEGIN
					     IF @insured_declared_value <= 3000000
						   BEGIN
						      set @offer = 0.62
						   END
                         ELSE
						   BEGIN
						       IF @insured_declared_value <= 5000000
							      BEGIN
								     set @offer = 0.69
								  END
                              ELSE
							     BEGIN
								     set @offer = 0.78
								 END
						   END						  
					 END
				END
		 END
END

GO

