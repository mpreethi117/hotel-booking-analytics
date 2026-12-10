USE hotel_booking_analysis;

SELECT COUNT(*) AS total_records
FROM hotel_bookings;
SELECT *
FROM hotel_bookings
LIMIT 10;
USE hotel_booking_analysis;

SELECT
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS total_cancellations,
    COUNT(DISTINCT country) AS total_countries,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(adr), 2) AS average_adr,
    ROUND(AVG(total_nights), 2) AS average_stay_nights
FROM hotel_bookings;
SELECT
    hotel,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS total_cancellations,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(adr), 2) AS average_adr,
    ROUND(AVG(total_nights), 2) AS average_stay
FROM hotel_bookings
GROUP BY hotel
ORDER BY total_bookings DESC;
SELECT
    is_canceled,
    COUNT(*) AS total_bookings,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hotel_bookings),
        2
    ) AS booking_percentage
FROM hotel_bookings
GROUP BY is_canceled;
SELECT
    arrival_date_month,
    COUNT(*) AS total_bookings
FROM hotel_bookings
GROUP BY arrival_date_month
ORDER BY FIELD(
    arrival_date_month,
    'January', 'February', 'March', 'April',
    'May', 'June', 'July', 'August',
    'September', 'October', 'November', 'December'
);
SELECT
    country,
    COUNT(*) AS total_bookings
FROM hotel_bookings
GROUP BY country
ORDER BY total_bookings DESC
LIMIT 10;
SELECT
    market_segment,
    COUNT(*) AS total_bookings,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(adr), 2) AS average_adr
FROM hotel_bookings
GROUP BY market_segment
ORDER BY total_bookings DESC;
SELECT
    distribution_channel,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS total_cancellations,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(adr), 2) AS average_adr
FROM hotel_bookings
GROUP BY distribution_channel
ORDER BY total_bookings DESC;
SELECT
    customer_type,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS total_cancellations,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(adr), 2) AS average_adr,
    ROUND(AVG(total_nights), 2) AS average_stay
FROM hotel_bookings
GROUP BY customer_type
ORDER BY total_bookings DESC;
SELECT
    deposit_type,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS total_cancellations,
    ROUND(
        SUM(is_canceled) * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM hotel_bookings
GROUP BY deposit_type
ORDER BY total_bookings DESC;
SELECT
    is_repeated_guest,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS total_cancellations,
    ROUND(
        SUM(is_canceled) * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(adr), 2) AS average_adr
FROM hotel_bookings
GROUP BY is_repeated_guest
ORDER BY is_repeated_guest;
SELECT
    total_of_special_requests,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS total_cancellations,
    ROUND(
        SUM(is_canceled) * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM hotel_bookings
GROUP BY total_of_special_requests
ORDER BY total_of_special_requests;
SELECT
    CASE
        WHEN lead_time <= 7 THEN '0-7 Days'
        WHEN lead_time <= 30 THEN '8-30 Days'
        WHEN lead_time <= 90 THEN '31-90 Days'
        WHEN lead_time <= 180 THEN '91-180 Days'
        ELSE 'Above 180 Days'
    END AS lead_time_group,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS total_cancellations,
    ROUND(
        SUM(is_canceled) * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM hotel_bookings
GROUP BY lead_time_group
ORDER BY MIN(lead_time);
SELECT
    total_nights,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS total_cancellations,
    ROUND(
        SUM(is_canceled) * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM hotel_bookings
GROUP BY total_nights
ORDER BY total_nights;
SELECT
    reserved_room_type,
    assigned_room_type,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS total_cancellations,
    ROUND(
        SUM(is_canceled) * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM hotel_bookings
GROUP BY reserved_room_type, assigned_room_type
ORDER BY total_bookings DESC;
SELECT
    required_car_parking_spaces,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS total_cancellations,
    ROUND(
        SUM(is_canceled) * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM hotel_bookings
GROUP BY required_car_parking_spaces
ORDER BY required_car_parking_spaces;
SELECT
    CASE
        WHEN days_in_waiting_list = 0 THEN 'No Waiting'
        ELSE 'Waiting List'
    END AS waiting_status,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS total_cancellations,
    ROUND(
        SUM(is_canceled) * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate,
    ROUND(AVG(days_in_waiting_list), 2) AS average_waiting_days,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM hotel_bookings
GROUP BY waiting_status
ORDER BY total_bookings DESC;
SELECT
    arrival_date_month,
    COUNT(*) AS total_bookings,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(revenue), 2) AS average_revenue
FROM hotel_bookings
GROUP BY arrival_date_month
ORDER BY FIELD(
    arrival_date_month,
    'January', 'February', 'March', 'April',
    'May', 'June', 'July', 'August',
    'September', 'October', 'November', 'December'
);
SELECT
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS total_cancellations,
    ROUND(
        SUM(is_canceled) * 100.0 / COUNT(*), 2
    ) AS cancellation_rate,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(adr), 2) AS average_adr,
    ROUND(AVG(total_nights), 2) AS average_stay,
    SUM(is_repeated_guest) AS repeat_guest_bookings,
    SUM(required_car_parking_spaces > 0) AS parking_bookings
FROM hotel_bookings;