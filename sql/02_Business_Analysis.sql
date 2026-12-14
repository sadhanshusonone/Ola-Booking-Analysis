
USE OLA;

-- ==========================================
-- OLA BOOKING ANALYSIS
-- SQL BUSINESS QUESTIONS AND VIEWS
-- ==========================================


-- 1. Retrieve all successful bookings
CREATE VIEW Successful_Booking AS
SELECT *
FROM Bookings
WHERE Booking_Status = 'Success';


-- 2. Average ride distance for each vehicle type
CREATE VIEW Ride_Distance_For_Each_Vehicle AS
SELECT
    Vehicle_Type,
    AVG(Ride_Distance) AS Avg_Distance
FROM Bookings
GROUP BY Vehicle_Type;


-- 3. Total number of rides cancelled by customers
CREATE VIEW Customer_Cancellation_Of_Rides AS
SELECT
    COUNT(*) AS Total_Customer_Cancellations
FROM Bookings
WHERE Booking_Status = 'Canceled by Customer';


-- 4. Top 5 customers who booked the highest number of rides
CREATE VIEW Top_5_Customers AS
SELECT
    Customer_ID,
    COUNT(Booking_ID) AS Total_Rides
FROM Bookings
GROUP BY Customer_ID
ORDER BY Total_Rides DESC
LIMIT 5;


-- 5. Driver cancellations due to personal and car-related issues
CREATE VIEW Canceled_By_Drivers_Personal_Car_Issues AS
SELECT
    COUNT(*) AS Total_Driver_Cancellations
FROM Bookings
WHERE Canceled_Rides_by_Driver = 'Personal & Car related issue';


-- 6. Maximum and minimum driver ratings for Prime Sedan
CREATE VIEW Driver_Ratings_For_Prime_Sedan AS
SELECT
    MAX(Driver_Ratings) AS Max_Rating,
    MIN(Driver_Ratings) AS Min_Rating
FROM Bookings
WHERE Vehicle_Type = 'Prime Sedan';


-- 7. Retrieve all rides paid using UPI
CREATE VIEW Payment_With_UPI AS
SELECT *
FROM Bookings
WHERE Payment_Method = 'UPI';


-- 8. Average customer rating per vehicle type
CREATE VIEW Average_Customer_Rating_Per_Vehicle_Type AS
SELECT
    Vehicle_Type,
    AVG(Customer_Rating) AS Average_Customer_Rating
FROM Bookings
GROUP BY Vehicle_Type;


-- 9. Total booking value of successfully completed rides
CREATE VIEW Total_Booking_Value_Of_Successful_Rides AS
SELECT
    SUM(Booking_Value) AS Total_Successful_Value
FROM Bookings
WHERE Booking_Status = 'Success';


-- 10. Incomplete rides along with their reasons
CREATE VIEW Incomplete_Rides_With_Reason AS
SELECT
    Booking_ID,
    Incomplete_Rides_Reason
FROM Bookings
WHERE Incomplete_Rides = 'Yes';
