/* 	Wyatt Simison, Landon Sacrey, Roshan Namgostar
 	CS 325 - Fall 2024
	December 9, 2024
							*/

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


spool 325query-results.txt

prompt query 1

SELECT * 
FROM Guest 
WHERE is_member = 'T';

prompt query 2

SELECT service_name, service_price 
FROM Services;

prompt query 3

SELECT COUNT(*) AS "Total Guests"
FROM Guest;

prompt query 4

SELECT AVG(TO_NUMBER(NVL(balance, '0'))) AS "Average Balance"
FROM Guest;

prompt query 5

SELECT guest_fname, guest_lname, MAX(TO_NUMBER(balance)) AS "Highest Balance"
FROM Guest
GROUP BY guest_fname, guest_lname;

prompt query 6

SELECT * 
FROM Transaction 
WHERE guest_id = 'G0001';

prompt query 7

SELECT * 
FROM Transaction 
WHERE service_id = 'S0001';

prompt query 8

SELECT guest_id, SUM(TO_NUMBER(transaction_amount)) AS "Total Spent"
FROM Transaction 
GROUP BY guest_id;

prompt query 9

SELECT service_id, SUM(TO_NUMBER(transaction_amount)) AS "Total Revenue"
FROM Transaction 
GROUP BY service_id;

prompt query 10

SELECT transaction_type, COUNT(*) AS "Transaction Count" 
FROM Transaction 
GROUP BY transaction_type;

prompt query 11


SELECT DISTINCT g.guest_fname, g.guest_lname
FROM Guest g JOIN Transaction t ON g.GUEST_ID = t.guest_id
WHERE t.transaction_date < TO_DATE('2024-06-01', 'YYYY-MM-DD');

prompt query 12

SELECT * 
FROM Room 
WHERE floor_num = '01';

prompt query 13

SELECT building_num, COUNT(*) AS "Room Count"
FROM Room 
GROUP BY building_num;

prompt query 14

SELECT DISTINCT g.*
FROM Guest g JOIN Hotel_room hr ON g.GUEST_ID = hr.guest_id
WHERE hr.ROOM_ID IN (SELECT ROOM_ID FROM Room WHERE floor_num = '01');

prompt query 15

SELECT DISTINCT s.*
FROM Services s JOIN Transaction t ON s.SERVICE_ID = t.service_id
WHERE t.guest_id IN (SELECT GUEST_ID FROM Guest WHERE is_member = 'T');

prompt query 16

SELECT service_name 
FROM Services 
ORDER BY TO_NUMBER(service_price) DESC FETCH FIRST 1 ROWS ONLY;

prompt query 17

SELECT AVG(TO_NUMBER(service_price)) AS "Average Service Price"
FROM Services;

prompt query 18


SELECT * 
FROM Guest 
WHERE TO_NUMBER(balance) > 500 AND is_member = 'T';

prompt query 19

SELECT * FROM Transaction 
WHERE TO_NUMBER(transaction_amount) > 50 AND transaction_type != 'Room Booking';

prompt query 20

SELECT guest_fname, count(t.guest_id) AS "transaction count"
from transaction t join guest g on g.guest_id = t.guest_id
group by guest_fname
order by "transaction count" desc;

-- @ 325queries
prompt query 21


SELECT * 
FROM Guest 
WHERE GUEST_ID NOT IN (SELECT DISTINCT guest_id FROM Transaction);

prompt query 22

SELECT r.ROOM_ID, COUNT(*) AS "Service count"
FROM Room r JOIN Schedule s ON r.ROOM_ID = s.room_id
GROUP BY r.ROOM_ID;

prompt query 23

SELECT e.EMPL_ID, COUNT(*) AS "Service count"
FROM Employee e JOIN Schedule s ON e.EMPL_ID = s.mgr_scheduled
GROUP BY e.EMPL_ID
ORDER BY "Service count" DESC
FETCH FIRST 1 ROWS ONLY;

prompt query 24

SELECT *
FROM Transaction
WHERE TO_NUMBER(transaction_amount) > (SELECT AVG(TO_NUMBER(transaction_amount)) FROM Transaction);

spool off
