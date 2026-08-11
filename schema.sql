drop table guest cascade constraints;
drop table services cascade constraints;
drop table building cascade constraints;
drop table accommodation cascade constraints;
drop table guest_contact_info cascade constraints;
drop table employee cascade constraints;
drop table employee_contact_info cascade constraints;
drop table transaction cascade constraints;
drop table schedule cascade constraints;
drop table room cascade constraints;
drop table hotel_room cascade constraints;
drop table service_room cascade constraints;
drop table Membership cascade constraints;
drop table Food cascade constraints;
drop table Food_transaction cascade constraints;
drop table Service_transaction cascade constraints;
drop table Room_transaction cascade constraints;
drop table Parking cascade constraints;
--==== Base Tables ====

create table Guest
(GUEST_ID char(5),
 guest_fname varchar2(15) not null,
 guest_lname varchar2(15) not null,
 balance char(9),
 is_member char(1) not null check (is_member in ('T', 'F')),
 primary key (GUEST_ID));

create table Services
(SERVICE_ID char(5) not null,
 service_name varchar2(20) not null,
 service_type varchar2(20) not null,
 service_price char(4) not null,
 primary key (SERVICE_ID));

create table Building
(BUILDING_NUM char(5) not null,
 building_name varchar2(20) not null,
 address varchar2(20) not null,
 max_occupancy char(4) not null,
 primary key (BUILDING_NUM));


create table Accommodation
(CASE_ID char(5) not null,
 guest_id char(5) not null,
 is_allergy char(1) not null check (is_allergy in ('T', 'F')),
 is_assistance char(1) not null check (is_assistance in ('T', 'F')),
 is_other char(1) not null check (is_other in ('T', 'F')),
 primary key (CASE_ID),
 foreign key(guest_id) references Guest);

create table Employee
(EMPL_ID char(5) not null,
 empl_fname varchar2(15) not null,
 empl_lname varchar2(15) not null,
 salary char(9) not null,
 job_title varchar2(40) not null,
 primary key (EMPL_ID));


create table Food
(FOOD_ID char(5) not null,
 food_type varchar2(40),
 food_name varchar2(40),
 Food_cost char(3),
 primary key (FOOD_ID));

--==== Tables with references ====

create table Room
(ROOM_ID char(5) not null,
 room_num char(3) not null,
 floor_num char(2) not null,
 building_num char(5) not null,
 primary key (ROOM_ID),
 foreign key (building_num) references Building(BUILDING_NUM));

create table Membership
(GUEST_ID char(5) not null,
 date_joined date,
 membership_price char(10),
 duration char(1),
 primary key (GUEST_ID, date_joined),
 foreign key (GUEST_ID) references Guest(GUEST_ID));

create table Guest_contact_info
(GUEST_ID char(5) not null,
 EMAIL varchar2(40) not null,
 phone char(11) not null,
 primary key (GUEST_ID, email),
 foreign key (GUEST_ID) references Guest(GUEST_ID));

create table Employee_contact_info
(EMPL_ID char(5) not null,
 email varchar2(40) not null,
 phone char(11) not null,
 primary key (EMPL_ID, email),
 foreign key (EMPL_ID) references Employee(EMPL_ID));

create table Transaction
(TRANSACTION_ID char(5) not null,
 transaction_type varchar2(50) not null,
 transaction_date date not null,
 guest_id char(5) not null,
 service_id char(5) not null,
 transaction_amount char(4),
 primary key (TRANSACTION_ID),
 foreign key (guest_id) references Guest(GUEST_ID),
 foreign key (service_id) references Services(SERVICE_ID));

create table Room_transaction
(TRANSACTION_ID char(5) not null,
 Room_id char(5),
 primary key (TRANSACTION_ID),
 foreign key (transaction_id) references Transaction(transaction_id),
 foreign key (room_id) references Room(room_id));

create table Service_transaction
(TRANSACTION_ID char(5)not null,
 service_id char(5),
 primary key (TRANSACTION_ID),
 foreign key(service_id) references Services(service_id),
 foreign key (transaction_id) references Transaction(transaction_id));

create table Food_transaction
(TRANSACTION_ID char(5) not null,
 food_id char(5),
 primary key (TRANSACTION_ID),
 foreign key (food_id) references Food(food_id),
 foreign key (transaction_id) references Transaction(transaction_id));

create table Schedule
(SCHEDULE_ID char(6) not null,
 service_date date not null,
 time_of_day varchar2(8) not null,
 room_id char(5) not null,
 mgr_scheduled char(5) not null,
 service_id char(5) not null,
 primary key (SCHEDULE_ID),
 foreign key (room_id) references Room(room_id),
 foreign key (mgr_scheduled) references Employee(empl_id),
 foreign key (service_id) references Services(service_id));

create table Hotel_room
(ROOM_ID char(5) not null,
 check_in_date date not null,
 check_out_date date,
 guest_id char(5) not null,
 primary key (ROOM_ID, check_in_date),
 foreign key (ROOM_ID) references Room(ROOM_ID),
 foreign key (guest_id) references Guest(guest_id));

create table Service_room
(ROOM_ID char(5) not null,
 SCHEDULE_ID char(6) not null,
 primary key (ROOM_ID, SCHEDULE_ID),
 foreign key (ROOM_ID) references Room(ROOM_ID),
 foreign key (SCHEDULE_ID) references Schedule(SCHEDULE_ID));

create table Parking
(PARKING_NUM char(5) not null,
 room_id char(5) not null,
 primary key (PARKING_NUM),
 foreign key (room_id) references Room(room_id));


drop TRIGGER check_balance_before_transaction;

CREATE OR REPLACE TRIGGER check_balance_before_transaction
BEFORE INSERT ON Transaction
FOR EACH ROW
DECLARE
-- create some variables
  v_guest_balance NUMBER;
  v_transaction_amt NUMBER;
BEGIN 
	SELECT TO_NUMBER(balance)
        INTO v_guest_balance
        FROM Guest
        WHERE guest_id = :NEW.guest_id;	-- set the balance variable equal to the balance

  -- set the transaction variable equal to the transaction
  v_transaction_amt := TO_NUMBER(:NEW.transaction_amount);

  -- check if the balance is enough to cover the transaction
  IF v_guest_balance < v_transaction_amt THEN
    RAISE_APPLICATION_ERROR(-20001, 'Insufficient funds on the guest account.'); -- reject the transaction if the balance is too low
 
  ELSE
	update guest
    	set balance = TO_CHAR(v_guest_balance - v_transaction_amt) -- subtract the transaction cost from the balance amount 
    	where guest_id = :NEW.guest_id;                            -- and change the variable back to a char.
  END IF;
END;
/
