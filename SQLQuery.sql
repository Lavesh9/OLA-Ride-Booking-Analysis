
USE OLA;

-- #1. Retrieve all successful bookings:
SELECT * FROM Bookings
WHERE Booking_Status = 'Success';

-- #2. Find the average ride distance for each vehicle type:
SELECT Vehicle_Type, AVG(Ride_Distance) AS avg_distance
FROM Bookings
GROUP BY Vehicle_Type;

-- #3. Get the total number of cancelled rides by customers:
SELECT COUNT(*) AS Total_Cancelled_Rides
FROM Bookings
WHERE Booking_Status = 'Canceled by Customer';

-- #4. List the top 5 customers who booked the highest number of rides:
SELECT TOP 5 Customer_ID,COUNT(Booking_ID) AS total_rides
FROM Bookings
GROUP BY Customer_ID
ORDER BY total_rides DESC;

-- #5. Get the number of rides cancelled by drivers due to personal and car-related issues:
SELECT COUNT(*) AS Total_Cancelled_Rides
FROM Bookings
WHERE Canceled_Rides_by_Driver = 'Personal & Car related issue';

-- #6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
SELECT MAX(Driver_Ratings) AS max_rating,MIN(Driver_Ratings) AS min_rating
FROM Bookings
WHERE Vehicle_Type = 'Prime Sedan';

-- #7. Retrieve all rides where payment was made using UPI:
SELECT * FROM Bookings
WHERE Payment_Method = 'UPI';

-- #8. Find the average customer rating per vehicle type:
SELECT Vehicle_Type,AVG(Customer_Rating) AS avg_customer_rating
FROM Bookings
GROUP BY Vehicle_Type;

-- #9. Calculate the total booking value of rides completed successfully:
SELECT SUM(Booking_Value) AS total_successful_ride_value
FROM Bookings
WHERE Booking_Status = 'Success';

-- #10. List all incomplete rides along with the reason:
SELECT Booking_ID,Incomplete_Rides_Reason
FROM Bookings
WHERE Incomplete_Rides = 1;

-- #11. Count incomplete rides by reason:
SELECT Incomplete_Rides_Reason,COUNT(*) AS Total_Incomplete_Rides
FROM Bookings
WHERE Incomplete_Rides = 1
GROUP BY Incomplete_Rides_Reason
ORDER BY Total_Incomplete_Rides DESC;

-- #12. Analyze booking statuses for each vehicle type:
SELECT Vehicle_Type,Booking_Status,COUNT(*) AS Total_Bookings
FROM Bookings
GROUP BY Vehicle_Type, Booking_Status
ORDER BY Vehicle_Type, Total_Bookings DESC;

-- #13. Calculate successful booking revenue by payment method:
SELECT Payment_Method,SUM(Booking_Value) AS Total_Revenue
FROM Bookings
WHERE Booking_Status = 'Success'
GROUP BY Payment_Method
ORDER BY Total_Revenue DESC;

-- #14. Find the top 10 pickup locations by bookings:
SELECT TOP 10 Pickup_Location,COUNT(*) AS Total_Bookings
FROM Bookings
GROUP BY Pickup_Location
ORDER BY Total_Bookings DESC;

-- #15. Find the most frequent pickup-drop combinations:
SELECT TOP 10 Pickup_Location,Drop_Location,COUNT(*) AS Total_Rides
FROM Bookings
GROUP BY Pickup_Location, Drop_Location
ORDER BY Total_Rides DESC;