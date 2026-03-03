Create Database Ola;
Use Ola;

#1. Retrieve all successful bookings:
Create view successful_Bookings As
Select * from bookings
WHERE Booking_Status = 'Success';

Select * from successful_Bookings;

#2. Find the average ride distance for each vehicle type:
create view ride_distance_for_each_vehicle As
Select Vehicle_Type, avg(Ride_Distance) as avg_distance 
from bookings
GROUP BY Vehicle_Type;

select * from ride_distance_for_each_vehicle;

#3. Get the Total number of canceled rides by customers:
Create View canceled_rides_by_customers As
select count(*) from bookings 
where Booking_Status = "Canceled by Customer";

Select * from canceled_rides_by_customers;

#4. List the Top 5 customers who booked the highest number of rides:
Create View Top_5_Customers As
select Customer_ID,count(Booking_ID) as total_rides
from bookings
group by Customer_ID
order by total_rides desc limit 5;

select * from Top_5_Customers;

#5. Get the number of  rides canceled by drivers due to personal and car-related issues:
Create View Rides_Canceled_by_Drivers_P_C_Issues As
select count(*) from bookings
where Canceled_Rides_by_Driver="Personal & Car Related issue";

select * from Rides_Canceled_by_Drivers_P_C_Issues;

#6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
Create View Max_Min_Driver_Rating As
select max(Driver_Ratings) as max_rating,
MIN(Driver_Ratings) as min_rating
from bookings where vehicle_type="Prime Sedan";

select * from  Max_Min_Driver_Rating;

#7. Retrieve all rides where payment was made using UPI:
create view UPI_Payment As
select * from bookings 
where Payment_Method="UPI";

select * from UPI_Payment;

#8. Find the average customer rating per vehicle type:
Create view Avg_Cust_Rating As 
select vehicle_Type, avg(Customer_Rating) as avg_customer_rating
from bookings
group by Vehicle_Type;

select * from Avg_Cust_Rating;

#9. Calculate the total booking value of rides completed successfully:
Create View total_successfull_ride_value As
Select sum(Booking_Value) as total_successful_value
from bookings
where Booking_Status="Success";

select * from total_successfull_ride_value;

#10. List all incomplete rides along with the reason:
create view Incomplete_Rides_Reason As
select Booking_id,incomplete_rides_reason
from bookings
where Incomplete_Rides ="yes";

select * from Incomplete_Rides_Reason;