Create PROCEDURE FetchAllCustomerDetails
                            (@city_id Int,@gender_id Int)
                             AS
                             BEGIN
                             SET NOCOUNT ON;
                             BEGIN TRY
                                     select c.customer_id,c.first_name,c.last_name,p.mobile_number,p.email,cm.City,sm.State from insurance.customers c inner join insurance.personal_details p on (c.customer_id=p.customer_id) left join insurance.city_master cm on(p.City_id=cm.City_id) left join insurance.state_master sm on(p.State_id=sm.State_id) where p.City_id=@city_id and p.Gender_id=@gender_id;
                             END TRY
                             BEGIN CATCH
                                      DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
                                         RAISERROR(@ErrorMessage, 16, 1);
                             END CATCH
                             END

GO

