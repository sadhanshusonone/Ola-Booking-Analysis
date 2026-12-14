
USE OLA;

-- ==========================================
-- EXECUTING THE BUSINESS ANALYSIS VIEWS
-- ==========================================

-- 1. Successful bookings
SELECT * FROM Successful_Booking;

-- 2. Average ride distance by vehicle type
SELECT * FROM Ride_Distance_For_Each_Vehicle;

-- 3. Customer cancellations
SELECT * FROM Customer_Cancellation_Of_Rides;

-- 4. Top 5 customers by number of bookings
SELECT * FROM Top_5_Customers;

-- 5. Driver cancellations due to personal and car issues
SELECT * FROM Canceled_By_Drivers_Personal_Car_Issues;

-- 6. Maximum and minimum Prime Sedan driver ratings
SELECT * FROM Driver_Ratings_For_Prime_Sedan;

-- 7. Rides paid using UPI
SELECT * FROM Payment_With_UPI;

-- 8. Average customer rating by vehicle type
SELECT * FROM Average_Customer_Rating_Per_Vehicle_Type;

-- 9. Total value of successful bookings
SELECT * FROM Total_Booking_Value_Of_Successful_Rides;

-- 10. Incomplete rides and their reasons
SELECT * FROM Incomplete_Rides_With_Reason;
