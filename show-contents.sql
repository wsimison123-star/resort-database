
-- Wyatt Simison, Landon Sacrey, Roshan Namgostar
-- CS 325 Database Design - Project Population Milestone
-- December 10, 2024

set linesize 100
col transaction_type heading 'Transaction type' format a16
col transaction_id heading 'Transaction ID' format a14
col TRANSACTION_DATE heading 'Transaction Date' format a16
col EMPL_ID heading 'Employee ID' format a11
col SERVICE_ID heading 'Service ID' format a10
col TRANSACTION_AMOUNT heading 'trans amnt' format a11
col GUEST_ID heading 'Guest ID' format a8
col ROOM_ID heading 'Room ID' format a8
col GUEST_FNAME heading 'First Name' format a11
col GUEST_LNAME heading 'Last Name' format a10
col SERVICE_NAME heading 'Service name' format a20
col SERVICE_TYPE heading 'Service type' format a20
col BUILDING_ID heading 'Building ID' format a11
col ROOM_NUM heading 'Room Number' format a11
col FLOOR_NUM heading 'Floor number' format a12


SPOOL 325result-contents.txt

SET LINESIZE 300

PROMPT Showing contents of Guest table

SELECT *
FROM Guest;

PROMPT Showing contents of Services table

SELECT *
FROM Services;

PROMPT Showing contents of Building table

SELECT *
FROM Building;

PROMPT Showing contents of Accommodation table

SELECT *
FROM Accommodation;

PROMPT Showing contents of Employee table

SELECT *
FROM Employee;

PROMPT Showing contents of Food table

SELECT *
FROM Food;


PROMPT Showing contents of Room table

SELECT *
FROM Room;

PROMPT Showing contents of Membership table

SELECT *
FROM Membership;

PROMPT Showing contents of Guest_contact_info table

SELECT *
FROM Guest_contact_info;

PROMPT Showing contents of Employee_contact_info table

SELECT *
FROM Employee_contact_info;

PROMPT Showing contents of Transaction table

SELECT *
FROM Transaction;

PROMPT Showing contents of Room_transaction table

SELECT *
FROM Room_transaction;

PROMPT Showing contents of Service_transaction table

SELECT *
FROM Service_transaction;

PROMPT Showing contents of Food_transaction table

SELECT *
FROM Food_transaction;

PROMPT Showing contents of Schedule table

SELECT *
FROM Schedule;

PROMPT Showing contents of Hotel_room table

SELECT *
FROM Hotel_room;

PROMPT Showing contents of Service_room table

SELECT *
FROM Service_room;


PROMPT Showing contents of Parking table

SELECT *
FROM Parking;

SPOOL OFF