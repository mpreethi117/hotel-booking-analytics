USE hotel_booking_analysis;

CREATE TABLE hotel_bookings (
    hotel VARCHAR(50),
    is_canceled INT,
    lead_time INT,
    arrival_date_year INT,
    arrival_date_month VARCHAR(20),
    arrival_date_week_number INT,
    arrival_date_day_of_month INT,
    stays_in_weekend_nights INT,
    stays_in_week_nights INT,
    adults INT,
    children DOUBLE,
    babies INT,
    meal VARCHAR(20),
    country VARCHAR(10),
    market_segment VARCHAR(50),
    distribution_channel VARCHAR(50),
    is_repeated_guest INT,
    previous_cancellations INT,
    previous_bookings_not_canceled INT,
    reserved_room_type VARCHAR(10),
    assigned_room_type VARCHAR(10),
    booking_changes INT,
    deposit_type VARCHAR(30),
    agent DOUBLE,
    company DOUBLE,
    days_in_waiting_list INT,
    customer_type VARCHAR(50),
    adr DOUBLE,
    required_car_parking_spaces INT,
    total_of_special_requests INT,
    reservation_status VARCHAR(30),
    reservation_status_date DATE
);
SHOW TABLES;
DESCRIBE hotel_bookings;
ALTER TABLE hotel_bookings
ADD COLUMN total_nights INT,
ADD COLUMN revenue DOUBLE;
ALTER TABLE hotel_bookings
ADD COLUMN total_nights INT,
ADD COLUMN revenue DOUBLE;
DESCRIBE hotel_bookings;
USE hotel_booking_analysis;

SELECT COUNT(*) FROM hotel_bookings;