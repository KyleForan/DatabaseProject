use mydb;
-- Quick workaround for insertion criteria in brief
SET SQL_SAFE_UPDATES = 0;

-- Show details of all medical departments of hospital.
select * from department;

-- Find the contact details of patient “John Bob” whose patient ID is 5612
select * from patient p
join contact c on c.idpatient = p.idpatient
where name = "John Bob";

-- Update the patient ID number 3456 contact details.
update contact
set phone = "555-1277"
where idpatient = 3456;

select * from contact
where idpatient = 3456;

-- Schedule a new medical appointment.
insert into appointment
values (1, null, null, 3456, current_time());

select * from appointment;

-- Find details of all patients who have Diabetes.
select p.*, c.*, description as illness from treatment t
join medical_history m on m.treatment_id = t.treatment_id
join contact c on c.idpatient = m.patient_id
join patient p on c.idpatient = p.idpatient
where description = "Diabetes";

-- Display the first name and surname of all patients who are under the care of Dr. Kavin Smith
select p.name from patient p
join medical_history m on m.patient_id = p.idpatient
join staff s on s.staff_id = m.staff_id
where s.name = "Kavin Smith";

-- Change all patients in Orthopedics department to Orthopedic Surgery Department.
update department
set deptname = "Orthopedic Surgery"
where deptname = "Orthopedics";

select * from department;

-- Display the first name, surname, and hire date of all doctors sorted in descending order by hire date.
select name from staff
where job = "Doctor"
order by hiredate desc;

-- Count how many patients are undergoing "heart Surgery" treatment.
select count(*) as num_patients from treatment t
join medical_history m on m.treatment_id = t.treatment_id
join contact c on c.idpatient = m.patient_id
join patient p on c.idpatient = p.idpatient
where description = "heart Surgery";

-- Add one new record to each table.
insert into Department values (1270,"Emergency",111,"555-1111");
insert into Staff values (1270,1270,"Laura Adams",65000,101,"555-2111",current_time(),"Nurse");
insert into patient values (1270,"Samuel Green");
insert into contact values (1270,"99 Willow St","555-3011","Male");
insert into treatment values (1270,1270,"Blood Test");
insert into medical_history values ("H127",1270,1270,1270,current_time(),1);
insert into appointment values (1270,"H127",1270,1270,current_time());
insert into payment values (1270,100,150,current_time());
insert into staff_leave values (1270,current_time(),current_time());

-- Delete one record from all tables
delete from staff_leave where idStaff = 1270;
delete from payment where appointment_id = 1270;
delete from appointment where appointmentid = 1270;
delete from medical_history where history_id = "H127";
delete from treatment where treatment_id = 1270;
delete from contact where idpatient = 1270;
delete from patient where idpatient = 1270;
delete from Staff where staff_id = 1270;
delete from Department where deptno = 1270;

-- Find the total number of days off for all staff, order this by least days off.
select st.name, sum(datediff(sl.end_date, sl.start_date)) as days_off from staff_leave sl
join staff st on st.staff_id = sl.idstaff
group by sl.idstaff
order by days_off asc; 

-- Change the roll of all staff who have a job title Office worker to Administrator.
update staff
set job = "Administrator"
where job = "Office worker";

-- Set the Orthopedics department phone number to be 01-7654321.
update department
set phone = "01-7654321"
where deptname = "Orthopedics" or deptname = "Orthopedic Surgery";

-- Set the chief executive officer (CEO) of the hospital to be called Michael Dean.
update staff
set name = "Michael Dean"
where job = "CEO";

-- Show all staff members who have been working there for longer than 3 years
select * from staff
where datediff(current_time(), hiredate) / 365 >= 3;

-- Show the detail of all patient names, medical history, appointment dates, times, and treatment
select p.name, m.*, a.date, t.description from patient p
join medical_history m on m.patient_id = p.idpatient
join appointment a on a.idpatient = p.idpatient
join treatment t on t.treatment_id = m.treatment_id;

-- Identify how many patients have the word road in their address.
select * from patient p
join contact c on c.idpatient = p.idpatient
where c.address like "%rd%" or c.address like "%road%";

-- Create a view that will show the result of a query drawing information from three tables at once.
drop view if exists staff_info;
create view staff_info as
select distinct s.name, d.deptname, s.sal, s.phone, s.hiredate, s.job, sl.start_date, sl.end_date from staff s
join department d on s.deptno = d.deptno
join staff_leave sl on s.staff_id = sl.idStaff;

-- Drop all information contained in the appointments relation.
set FOREIGN_KEY_CHECKS = 0;
delete from appointment;

