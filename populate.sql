/*
        Wyatt Simison, Landon Sacrey, Roshan Namgostar
        CS 325 Database Design - Project Population Milestone
        December 2nd, 2024
*/


DELETE FROM Service_room;
DELETE FROM Hotel_room;
DELETE FROM Room_transaction;
DELETE FROM Service_transaction;
DELETE FROM Food_transaction;
DELETE FROM Schedule;
DELETE FROM Parking;
DELETE FROM Transaction;
DELETE FROM Employee_contact_info;
DELETE FROM Guest_contact_info;
DELETE FROM Membership;
DELETE FROM Room;
DELETE FROM Food;
DELETE FROM Accommodation;
DELETE FROM Services;
DELETE FROM Employee;
DELETE FROM Building;
DELETE FROM Guest;

spool populate-txt.txt

-- inserting rows into Guest table
prompt inserting inserting rows into Guest table
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0001', 'John', 'Smith', '500', 'T');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0002', 'Emily', 'Johnson', '250', 'T');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0003', 'Michael', 'Williams', '100', 'F');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0004', 'Sarah', 'Brown', '750', 'T');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0005', 'David', 'Miller', '300', 'T');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0006', 'Jennifer', 'Davis', '150', 'F');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0007', 'Robert', 'Garcia', '600', 'T');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0008', 'Lisa', 'Martinez', '200', 'F');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0009', 'Kevin', 'Rodriguez', '450', 'T');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0010', 'Amanda', 'Wilson', '350', 'T');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0011', 'Christopher', 'Anderson', '180', 'F');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0012', 'Stephanie', 'Thomas', '550', 'T');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0013', 'Daniel', 'Jackson', '400', 'T');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0014', 'Michelle', 'White', '250', 'F');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0015', 'Brian', 'Harris', '670', 'T');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0016', 'Dobby', 'Paulson', '1480', 'T');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0017', 'Stella', 'Rose', '5505', 'T');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0018', 'Danny', 'Johnson', '4500', 'T');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0019', 'Micheal', 'Red', '25', 'T');
INSERT INTO Guest (GUEST_ID, guest_fname, guest_lname, balance, is_member) VALUES ('G0020', 'Bobby', 'Harrington', '6650', 'T');


-- inserting rows into Services table
prompt inserting rows into Services table
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0001', 'Room Service', 'Dining', '25');
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0002', 'Spa Treatment', 'Wellness', '100');
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0003', 'Gym Access', 'Fitness', '20');
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0004', 'Laundry', 'Housekeeping', '15');
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0005', 'Airport Shuttle', 'Transportation', '50');
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0006', 'Conference Room', 'Business', '75');
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0007', 'Massage', 'Wellness', '80');
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0008', 'Parking', 'Parking', '30');
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0009', 'Bike Rental', 'Recreation', '25');
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0010', 'Wine Tasting', 'Dining', '40');
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0011', 'Tour Booking', 'Tourism', '60');
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0012', 'Car Rental', 'Transportation', '100');
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0013', 'Swimming Pool', 'Recreation', '10');
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0014', 'Room Upgrade', 'Accommodation', '50');
INSERT INTO Services (SERVICE_ID, service_name, service_type, service_price) VALUES ('S0015', 'Late Checkout', 'Accommodation', '35');

-- inserting rows into Building table
prompt inserting rows into Building table
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0001', 'Main Hotel', '123 Hotel St', '200');
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0002', 'Beach Wing', '456 Seaside Rd', '150');
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0003', 'Mountain Lodge', '789 Alpine Ave', '100');
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0004', 'Garden Suites', '321 Flower Ln', '120');
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0005', 'City Tower', '654 Urban Blvd', '180');
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0006', 'Executive Wing', '987 Business Dr', '80');
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0007', 'Resort Block', '246 Vacation Way', '160');
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0008', 'Family Wing', '135 Family Rd', '140');
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0009', 'Spa Annex', '864 Wellness St', '60');
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0010', 'Conference Center', '753 Meeting Pl', '100');
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0011', 'Lakeside Retreat', '582 Water View', '90');
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0012', 'Historic Wing', '417 Heritage Ln', '70');
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0013', 'Eco Lodge', '639 Green Path', '50');
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0014', 'Luxury Suites', '951 Premium Dr', '40');
INSERT INTO Building (BUILDING_NUM, building_name, address, max_occupancy) VALUES ('B0015', 'Sports Complex', '228 Athletic Rd', '110');


-- inserting rows into Accommodation table
prompt inserting rows into Accommodation table
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC001', 'G0001', 'T', 'T', 'F');
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC002', 'G0002', 'F', 'T', 'F');
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC003', 'G0003', 'F', 'F', 'T');
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC004', 'G0004', 'T', 'T', 'F');
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC005', 'G0005', 'F', 'F', 'T');
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC006', 'G0006', 'T', 'F', 'T');
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC007', 'G0007', 'F', 'T', 'F');
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC008', 'G0008', 'F', 'F', 'T');
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC009', 'G0009', 'T', 'F', 'F');
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC010', 'G0010', 'F', 'T', 'F');
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC011', 'G0011', 'F', 'F', 'T');
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC012', 'G0012', 'T', 'F', 'T');
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC013', 'G0013', 'F', 'T', 'F');
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC014', 'G0014', 'F', 'T', 'T');
INSERT INTO Accommodation (CASE_ID, guest_id, is_allergy, is_assistance, is_other) VALUES ('AC015', 'G0015', 'T', 'F', 'F');


-- inserting rows into Employee table
prompt inserting rows into Employee table
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0001', 'Mark', 'Johnson', '50000', 'Hotel Manager');
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0002', 'Karen', 'Williams', '45000', 'Front Desk Manager');
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0003', 'Steven', 'Brown', '22000', 'Concierge');
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0004', 'Laura', 'Miller', '69000', 'Housekeeping Supervisor');
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0005', 'Thomas', 'Davis', '42000', 'Food and Beverage Manager');
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0006', 'Rachel', 'Garcia', '26000', 'Event Coordinator');
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0007', 'Daniel', 'Martinez', '22000', 'Maintenance Supervisor');
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0008', 'Jessica', 'Rodriguez', '39000', 'HR Manager');
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0009', 'Brian', 'Wilson', '41000', 'Security Manager');
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0010', 'Michelle', 'Anderson', '37000', 'Spa Manager');
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0011', 'Richard', 'Thomas', '43000', 'IT Manager');
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0012', 'Amanda', 'Jackson', '35500', 'Marketing Coordinator');
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0013', 'James', 'White', '80000', 'Finance Manager');
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0014', 'Sophia', 'Harris', '38500', 'Customer Service Lead');
INSERT INTO Employee (EMPL_ID, empl_fname, empl_lname, salary, job_title) VALUES ('E0015', 'Christopher', 'Clark', '40500', 'Operations Manager');


-- inserting rows into Room table
prompt inserting rows into Room table
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM001', '101', '01', 'B0001');
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM002', '202', '02', 'B0002');
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM003', '303', '03', 'B0003');
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM004', '404', '04', 'B0004');
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM005', '505', '05', 'B0005');
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM006', '106', '01', 'B0006');
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM007', '207', '02', 'B0007');
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM008', '308', '03', 'B0008');
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM009', '409', '04', 'B0009');
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM010', '510', '05', 'B0010');
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM011', '111', '01', 'B0011');
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM012', '212', '02', 'B0012');
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM013', '313', '03', 'B0013');
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM014', '414', '04', 'B0014');
INSERT INTO Room (ROOM_ID, room_num, floor_num, building_num) VALUES ('RM015', '515', '05', 'B0015');



-- inserting rows into Food table
prompt inserting rows into Food table
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0001', 'Breakfast', 'Continental Breakfast', '15');
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0002', 'Lunch', 'Caesar Salad', '12');
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0003', 'Dinner', 'Grilled Salmon', '25');
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0004', 'Appetizer', 'Shrimp Cocktail', '10');
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0005', 'Dessert', 'Chocolate Mousse', '8');
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0006', 'Breakfast', 'Full English Breakfast', '18');
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0007', 'Lunch', 'Club Sandwich', '14');
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0008', 'Dinner', 'Beef Tenderloin', '30');
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0009', 'Appetizer', 'Bruschetta', '7');
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0010', 'Dessert', 'Tiramisu', '9');
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0011', 'Breakfast', 'Vegetarian Breakfast', '16');
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0012', 'Lunch', 'Vegetable Soup', '11');
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0013', 'Dinner', 'Grilled Chicken', '22');
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0014', 'Appetizer', 'Calamari', '12');
INSERT INTO Food (FOOD_ID, food_type, food_name, Food_cost) VALUES ('F0015', 'Dessert', 'Fruit Tart', '8');


-- inserting rows into Membership table
prompt inserting rows into Membership table
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0001', TO_DATE('2023-01-15', 'YYYY-MM-DD'), '500', '1');
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0002', TO_DATE('2023-02-20', 'YYYY-MM-DD'), '500', '1');
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0004', TO_DATE('2023-03-10', 'YYYY-MM-DD'), '750', '2');
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0005', TO_DATE('2023-04-05', 'YYYY-MM-DD'), '500', '1');
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0007', TO_DATE('2023-05-12', 'YYYY-MM-DD'), '750', '2');
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0009', TO_DATE('2023-06-25', 'YYYY-MM-DD'), '500', '1');
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0010', TO_DATE('2023-07-18', 'YYYY-MM-DD'), '750', '2');
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0012', TO_DATE('2023-08-07', 'YYYY-MM-DD'), '500', '1');
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0013', TO_DATE('2023-09-22', 'YYYY-MM-DD'), '750', '2');
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0015', TO_DATE('2023-10-03', 'YYYY-MM-DD'), '500', '1');
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0016', TO_DATE('2023-11-16', 'YYYY-MM-DD'), '750', '2');
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0017', TO_DATE('2023-12-01', 'YYYY-MM-DD'), '500', '1');
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0018', TO_DATE('2024-01-07', 'YYYY-MM-DD'), '750', '2');
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0019', TO_DATE('2024-02-14', 'YYYY-MM-DD'), '500', '1');
INSERT INTO Membership (GUEST_ID, date_joined, membership_price, duration) VALUES ('G0020', TO_DATE('2024-03-30', 'YYYY-MM-DD'), '750', '2');


-- inserting rows into Guest_contact_info table
prompt inserting rows into Guest_contact_info table
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0001', 'john.smith@email.com', '12345678901');
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0002', 'emily.j@email.com', '23456789012');
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0003', 'michael.w@email.com', '34567890123');
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0004', 'sarah.brown@email.com', '45678901234');
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0005', 'david.miller@email.com', '56789012345');
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0006', 'jennifer.d@email.com', '67890123456');
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0007', 'robert.garcia@email.com', '78901234567');
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0008', 'lisa.m@email.com', '89012345678');
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0009', 'kevin.r@email.com', '90123456789');
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0010', 'amanda.wilson@email.com', '01234567890');
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0011', 'chris.anderson@email.com', '11223344556');
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0012', 'stephanie.t@email.com', '22334455667');
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0013', 'daniel.jackson@email.com', '33445566778');
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0014', 'michelle.w@email.com', '44556677889');
INSERT INTO Guest_contact_info (GUEST_ID, EMAIL, phone) VALUES ('G0015', 'brian.harris@email.com', '55667788990');


-- inserting rows into Employee_contact_info table
prompt inserting rows into Employee_contact_info table
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0001', 'mark.johnson@hotel.com', '11111111111');
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0002', 'karen.williams@hotel.com', '22222222222');
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0003', 'steven.brown@hotel.com', '33333333333');
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0004', 'laura.miller@hotel.com', '44444444444');
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0005', 'thomas.davis@hotel.com', '55555555555');
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0006', 'rachel.garcia@hotel.com', '66666666666');
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0007', 'daniel.martinez@hotel.com', '77777777777');
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0008', 'jessica.rodriguez@hotel.com', '88888888888');
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0009', 'brian.wilson@hotel.com', '99999999999');
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0010', 'michelle.anderson@hotel.com', '10101010101');
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0011', 'richard.thomas@hotel.com', '20202020202');
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0012', 'amanda.jackson@hotel.com', '30303030303');
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0013', 'james.white@hotel.com', '40404040404');
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0014', 'sophia.harris@hotel.com', '50505050505');
INSERT INTO Employee_contact_info (EMPL_ID, email, phone) VALUES ('E0015', 'chris.clark@hotel.com', '60606060606');

-- inserting rows into Schedule table
prompt inserting rows into Schedule table
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC001', TO_DATE('2024-01-15', 'YYYY-MM-DD'), '07:30AM', 'RM001', 'E0002', 'S0014');
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC002', TO_DATE('2024-02-20', 'YYYY-MM-DD'), '01:13PM', 'RM002', 'E0010', 'S0002');
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC003', TO_DATE('2024-03-10', 'YYYY-MM-DD'), '06:45PM', 'RM003', 'E0005', 'S0001');
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC004', TO_DATE('2024-04-05', 'YYYY-MM-DD'), '08:15AM', 'RM004', 'E0002', 'S0015');
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC005', TO_DATE('2024-05-12', 'YYYY-MM-DD'), '12:24PM', 'RM005', 'E0009', 'S0003');
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC006', TO_DATE('2024-06-25', 'YYYY-MM-DD'), '08:52PM', 'RM006', 'E0002', 'S0014');
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC007', TO_DATE('2024-07-18', 'YYYY-MM-DD'), '09:19PM', 'RM007', 'E0003', 'S0005');
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC008', TO_DATE('2024-08-07', 'YYYY-MM-DD'), '11:55AM', 'RM008', 'E0002', 'S0015');
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC009', TO_DATE('2024-09-22', 'YYYY-MM-DD'), '07:37PM', 'RM009', 'E0010', 'S0007');
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC010', TO_DATE('2024-10-03', 'YYYY-MM-DD'), '07:55AM', 'RM010', 'E0002', 'S0014');
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC011', TO_DATE('2024-11-16', 'YYYY-MM-DD'), '02:01PM', 'RM011', 'E0006', 'S0006');
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC012', TO_DATE('2024-12-01', 'YYYY-MM-DD'), '08:45PM', 'RM012', 'E0002', 'S0015');
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC013', TO_DATE('2025-01-07', 'YYYY-MM-DD'), '08:45AM', 'RM013', 'E0009', 'S0008');
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC014', TO_DATE('2025-02-14', 'YYYY-MM-DD'), '01:48PM', 'RM014', 'E0002', 'S0014');
INSERT INTO Schedule (SCHEDULE_ID, service_date, time_of_day, room_id, mgr_scheduled, service_id) VALUES ('SC015', TO_DATE('2025-03-30', 'YYYY-MM-DD'), '10:11PM', 'RM015', 'E0003', 'S0011');


-- inserting rows into Transaction table
prompt inserting rows into Transaction table
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0001', 'Room Booking', TO_DATE('2024-01-15', 'YYYY-MM-DD'), 'G0001', 'S0014', '250');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0002', 'Service', TO_DATE('2024-02-20', 'YYYY-MM-DD'), 'G0002', 'S0002', '100');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0003', 'Food', TO_DATE('2024-03-10', 'YYYY-MM-DD'), 'G0003', 'S0001', '25');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0004', 'Room Booking', TO_DATE('2024-04-05', 'YYYY-MM-DD'), 'G0004', 'S0015', '35');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0005', 'Service', TO_DATE('2024-05-12', 'YYYY-MM-DD'), 'G0005', 'S0003', '20');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0006', 'Room Booking', TO_DATE('2024-06-25', 'YYYY-MM-DD'), 'G0006', 'S0014', '250');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0007', 'Service', TO_DATE('2024-07-18', 'YYYY-MM-DD'), 'G0007', 'S0005', '50');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0008', 'Room Booking', TO_DATE('2024-08-07', 'YYYY-MM-DD'), 'G0008', 'S0015', '35');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0009', 'Service', TO_DATE('2024-09-22', 'YYYY-MM-DD'), 'G0009', 'S0007', '80');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0010', 'Room Booking', TO_DATE('2024-10-03', 'YYYY-MM-DD'), 'G0010', 'S0014', '250');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0011', 'Service', TO_DATE('2024-11-16', 'YYYY-MM-DD'), 'G0013', 'S0006', '75');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0012', 'Room Booking', TO_DATE('2024-12-01', 'YYYY-MM-DD'), 'G0012', 'S0015', '35');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0013', 'Service', TO_DATE('2025-01-07', 'YYYY-MM-DD'), 'G0013', 'S0008', '30');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0014', 'Room Booking', TO_DATE('2025-02-14', 'YYYY-MM-DD'), 'G0014', 'S0014', '250');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0015', 'Service', TO_DATE('2025-03-30', 'YYYY-MM-DD'), 'G0015', 'S0011', '60');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0016', 'Food', TO_DATE('2024-10-03', 'YYYY-MM-DD'), 'G0010', 'F0008', '250');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0017', 'Service', TO_DATE('2024-11-16', 'YYYY-MM-DD'), 'G0004', 'S0006', '75');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0018', 'Room Booking', TO_DATE('2024-12-01', 'YYYY-MM-DD'), 'G0012', 'S0015', '35');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0019', 'Service', TO_DATE('2025-01-07', 'YYYY-MM-DD'), 'G0007', 'S0008', '30');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0020', 'Food', TO_DATE('2025-02-14', 'YYYY-MM-DD'), 'G0014', 'F0015', '250');
INSERT INTO Transaction (TRANSACTION_ID, transaction_type, transaction_date, guest_id, service_id, transaction_amount) VALUES ('T0021', 'Food', TO_DATE('2025-03-30', 'YYYY-MM-DD'), 'G0009', 'S0011', '60');

-- inserting rows into Room_transaction table
prompt inserting rows into Room_transaction table
INSERT INTO Room_transaction (TRANSACTION_ID, Room_id) VALUES ('T0001', 'RM001');
INSERT INTO Room_transaction (TRANSACTION_ID, Room_id) VALUES ('T0002', 'RM004');
INSERT INTO Room_transaction (TRANSACTION_ID, Room_id) VALUES ('T0003', 'RM006');
INSERT INTO Room_transaction (TRANSACTION_ID, Room_id) VALUES ('T0004', 'RM008');
INSERT INTO Room_transaction (TRANSACTION_ID, Room_id) VALUES ('T0005', 'RM010');
prompt ================
prompt the integrity constraint is caused by the trigger rejecting a transaction instance this statement is attempting to reference
prompt ================
INSERT INTO Room_transaction (TRANSACTION_ID, Room_id) VALUES ('T0006', 'RM012');



-- inserting rows into Service_transaction table
prompt inserting rows into Service_transaction table
INSERT INTO Service_transaction (TRANSACTION_ID, service_id) VALUES ('T0007', 'S0002');
INSERT INTO Service_transaction (TRANSACTION_ID, service_id) VALUES ('T0008', 'S0001');
INSERT INTO Service_transaction (TRANSACTION_ID, service_id) VALUES ('T0009', 'S0003');
INSERT INTO Service_transaction (TRANSACTION_ID, service_id) VALUES ('T0010', 'S0005');
INSERT INTO Service_transaction (TRANSACTION_ID, service_id) VALUES ('T0011', 'S0007');
INSERT INTO Service_transaction (TRANSACTION_ID, service_id) VALUES ('T0012', 'S0006');
INSERT INTO Service_transaction (TRANSACTION_ID, service_id) VALUES ('T0013', 'S0008');


-- inserting rows into Food_transaction table
prompt inserting rows into Food_transaction table
INSERT INTO Food_transaction (TRANSACTION_ID, food_id) VALUES ('T0014', 'F0002');
INSERT INTO Food_transaction (TRANSACTION_ID, food_id) VALUES ('T0015', 'F0006');
prompt ================
prompt the integrity constraint is caused by the trigger rejecting a transaction instance this statement is attempting to reference
prompt ================
INSERT INTO Food_transaction (TRANSACTION_ID, food_id) VALUES ('T0016', 'F0008');
INSERT INTO Food_transaction (TRANSACTION_ID, food_id) VALUES ('T0017', 'F0010');
INSERT INTO Food_transaction (TRANSACTION_ID, food_id) VALUES ('T0018', 'F0012');
INSERT INTO Food_transaction (TRANSACTION_ID, food_id) VALUES ('T0019', 'F0014');
prompt ================
prompt the integrity constraint is caused by the trigger rejecting a transaction instance this statement is attempting to reference
prompt ================
INSERT INTO Food_transaction (TRANSACTION_ID, food_id) VALUES ('T0020', 'F0015');
INSERT INTO Food_transaction (TRANSACTION_ID, food_id) VALUES ('T0021', 'F0007');


-- inserting rows into Hotel_room table
prompt inserting rows into Hotel_room table
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM001', TO_DATE('2024-01-15', 'YYYY-MM-DD'), TO_DATE('2024-01-20', 'YYYY-MM-DD'), 'G0001');
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM002', TO_DATE('2024-02-20', 'YYYY-MM-DD'), TO_DATE('2024-02-25', 'YYYY-MM-DD'), 'G0002');
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM003', TO_DATE('2024-03-10', 'YYYY-MM-DD'), TO_DATE('2024-03-15', 'YYYY-MM-DD'), 'G0003');
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM004', TO_DATE('2024-04-05', 'YYYY-MM-DD'), TO_DATE('2024-04-10', 'YYYY-MM-DD'), 'G0004');
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM005', TO_DATE('2024-05-12', 'YYYY-MM-DD'), TO_DATE('2024-05-17', 'YYYY-MM-DD'), 'G0005');
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM006', TO_DATE('2024-06-25', 'YYYY-MM-DD'), TO_DATE('2024-06-30', 'YYYY-MM-DD'), 'G0006');
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM007', TO_DATE('2024-07-01', 'YYYY-MM-DD'), TO_DATE('2024-07-06', 'YYYY-MM-DD'), 'G0007');
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM008', TO_DATE('2024-08-05', 'YYYY-MM-DD'), TO_DATE('2024-08-10', 'YYYY-MM-DD'), 'G0008');
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM009', TO_DATE('2024-09-10', 'YYYY-MM-DD'), TO_DATE('2024-09-15', 'YYYY-MM-DD'), 'G0009');
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM010', TO_DATE('2024-10-01', 'YYYY-MM-DD'), TO_DATE('2024-10-06', 'YYYY-MM-DD'), 'G0010');
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM011', TO_DATE('2024-11-12', 'YYYY-MM-DD'), TO_DATE('2024-11-17', 'YYYY-MM-DD'), 'G0011');
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM012', TO_DATE('2024-12-01', 'YYYY-MM-DD'), TO_DATE('2024-12-06', 'YYYY-MM-DD'), 'G0012');
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM013', TO_DATE('2024-01-01', 'YYYY-MM-DD'), TO_DATE('2024-01-06', 'YYYY-MM-DD'), 'G0013');
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM014', TO_DATE('2024-02-15', 'YYYY-MM-DD'), TO_DATE('2024-02-20', 'YYYY-MM-DD'), 'G0014');
INSERT INTO Hotel_room (ROOM_ID, check_in_date, check_out_date, guest_id) VALUES ('RM015', TO_DATE('2024-03-25', 'YYYY-MM-DD'), TO_DATE('2024-03-30', 'YYYY-MM-DD'), 'G0015');


-- inserting rows into Service_room table
prompt inserting rows into Service_room table
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM001', 'SC001');
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM002', 'SC002');
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM003', 'SC003');
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM004', 'SC004');
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM005', 'SC005');
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM006', 'SC006');
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM007', 'SC007');
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM008', 'SC008');
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM009', 'SC009');
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM010', 'SC010');
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM011', 'SC011');
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM012', 'SC012');
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM013', 'SC013');
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM014', 'SC014');
INSERT INTO Service_room (ROOM_ID, SCHEDULE_ID) VALUES ('RM015', 'SC015');


-- inserting rows into Parking table
prompt inserting rows into Parking table
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P001', 'RM001');
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P002', 'RM002');
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P003', 'RM003');
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P004', 'RM004');
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P005', 'RM005');
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P006', 'RM006');
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P007', 'RM007');
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P008', 'RM008');
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P009', 'RM009');
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P010', 'RM010');
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P011', 'RM011');
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P012', 'RM012');
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P013', 'RM013');
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P014', 'RM014');
INSERT INTO Parking (PARKING_NUM, ROOM_ID) VALUES ('P015', 'RM015');

spool off

