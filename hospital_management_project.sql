create database hospital_management;

use hospital_management;

select*from hospital_appointments;

select* from hospital_billing;

select * from hospital_departments;

select*from hospital_doctors;

select * from hospital_patient_treatments;

select*from hospital_patients;

select*from hospital_treatments;

-- Task 1 :Display all patient records.
select * from hospital_patients;

-- Task 2 : Show all doctors along with their experience.
select*from hospital_doctors;

-- Task 3 : List all departments available in the hospital.
select * from hospital_departments;

-- Task 4 : Display all appointments which are Scheduled.
select * from hospital_appointments where status="Scheduled";

-- Task 5 : Show all male patients whose age is above 40.
select * from hospital_patients where age>40 and gender="Male";

-- Task 6 : Display treatments where cost is greater than 10,000.
select * from hospital_treatments where cost>10000;

-- Task 7 : Show doctors working in the Cardiology department.
select *from hospital_departments hp join hospital_doctors hd on hp.department_id=hd.department_id 
where department_name="Cardiology";

-- Task 8 : Display appointments that are cancelled.
select * from hospital_appointments where status="cancelled";

# INTERMEDIATE LEVEL TASKS

-- Task 9 : Display patient name along with their appointment date.
select hp.patient_id,hp.patient_name,ha.appointment_date from hospital_patients hp 
join hospital_appointments ha on hp.patient_id=ha.patient_id;

-- Task 10 : Show doctor name along with their department name.
select hd.doctor_name,dept.department_name from hospital_doctors hd 
join hospital_departments dept on hd.department_id=dept.department_id; 

-- Task 11 : Display patient name and doctor name for each appointment.
select p.patient_name,d.doctor_name,a.appointment_id from hospital_doctors d join hospital_appointments a 
on d.doctor_id=a.doctor_id join hospital_patients p on a.patient_id=p.patient_id;

-- Task 12 : Show treatment details performed during each appointment.
select t.treatment_id,t.treatment_name,t.cost,a.appointment_id from hospital_patient_treatments pt join hospital_treatments t 
on pt.treatment_id= t.treatment_id join hospital_appointments a on pt.appointment_id=a.appointment_id ;

-- Task 13 :Count total number of appointments for each doctor.
select d.doctor_id,d.doctor_name,count(*) from hospital_doctors d join hospital_appointments a on d.doctor_id = a.doctor_id 
group by d.doctor_id,d.doctor_name; 

-- Task 14 : Find total number of patients from each city.
select city,count(*)from hospital_patients  group by city;

-- Task 15 :Display total number of treatments performed.
select count(*) from hospital_patient_treatments;

-- Task 16 :Find total billing amount generated from paid payments.
select sum(t.cost) from hospital_billing hb join hospital_patient_treatments hp on hb.patient_treatment_id= hp.patient_treatment_id
join hospital_treatments t on hp.treatment_id= t.treatment_id where hb.payment_status="Paid";

-- Task 17 : Display number of appointments handled by each department.
select dept.department_name,count(*)as appointments from hospital_departments dept join hospital_doctors d on dept.department_id=d.department_id 
join hospital_appointments a on d.doctor_id=a.doctor_id group by dept.department_name;

-- Task 18 : Display all doctors whose experience is between 5 and 15 years.
select * from hospital_doctors where experience_years between 5 and 15;

# ADVANCED LEVEL TASKS

-- Task 19 : Find top 5 doctors who handled maximum appointments.
select d.doctor_id,d.doctor_name,count(*)as appointments from hospital_doctors d join hospital_appointments a on d.doctor_id=a.doctor_id
 group by d.doctor_id,d.doctor_name order by appointments desc limit 5;

-- Task 20 : Display department generating highest revenue.
select dept.department_id,dept.department_name,sum(ht.cost)as revenue from hospital_departments dept 
join hospital_doctors d on dept.department_id=d.department_id 
join hospital_appointments a on d.doctor_id=a.doctor_id 
join hospital_patient_treatments t on a.appointment_id = t.appointment_id 
join hospital_treatments ht on t.treatment_id=ht.treatment_id 
group by dept.department_id,dept.department_name 
order by revenue desc limit 1;

-- Task 21 : Show complete treatment history for each patient.
select p.patient_id,p.patient_name,pt.appointment_id,pt.treatment_id,t.treatment_name,t.cost from hospital_patient_treatments pt 
join hospital_appointments a on pt.appointment_id=a.appointment_id 
join hospital_patients p on a.patient_id= p.patient_id join hospital_treatments t on pt.treatment_id=t.treatment_id;

-- Task 22 : Find patient who spent highest amount on treatments.
select p.patient_id,p.patient_name ,sum(t.cost)as amount from hospital_patient_treatments pt 
join hospital_appointments a on pt.appointment_id=a.appointment_id 
join hospital_patients p on a.patient_id= p.patient_id join hospital_treatments t on pt.treatment_id=t.treatment_id group by p.patient_id,p.patient_name order by amount desc limit 1;


-- Task 23 : Find most frequently used payment method.
select payment_method,count(*)as frequently from hospital_billing group by payment_method order by frequently desc limit 1;

-- Task 24 : Display doctor ranking based on total appointments handled.
select d.doctor_id,d.doctor_name,count(*)as appointment,dense_rank()over(order by count(*) desc) from hospital_doctors d 
join hospital_appointments a on d.doctor_id=a.doctor_id group by  d.doctor_id,d.doctor_name;

-- Task 25 : Find month-wise appointment count.
select month(appointment_date)as month,count(*)as appointment from hospital_appointments group by month(appointment_date);

-- Task 26 : Find doctors who never received any appointment.
select * from hospital_doctors d left join hospital_appointments a on d.doctor_id = a.doctor_id where a.appointment_id is null;

-- Task 27 : Display patients who visited more than 3 times.
select p.patient_id,p.patient_name,count(*) from hospital_patients p join hospital_appointments a on p.patient_id=a.patient_id group by p.patient_id,p.patient_name having count(*)>3;

-- Task 28 :Identify peak appointment day of the week.
select dayofweek(appointment_date),count(*)as count from hospital_appointments group by dayofweek(appointment_date) order by count desc limit 1;

-- Task 29 : Find treatment popularity ranking.
select t.treatment_id,t.treatment_name,count(*),rank() over(order by count(*)desc) from hospital_patient_treatments pt join hospital_treatments t on pt.treatment_id=t.treatment_id group by t.treatment_id,t.treatment_name;

-- Task 30 : Identify doctors generating highest treatment revenue.
select  d.doctor_name,d.doctor_id,sum(t.cost)as revenue from hospital_doctors d 
join hospital_appointments a on d.doctor_id=a.doctor_id 
join hospital_patient_treatments ht on a.appointment_id=ht.appointment_id 
join hospital_treatments t on ht.treatment_id=t.treatment_id group by d.doctor_name,d.doctor_id  order by revenue desc limit 1;

-- Task 31 : Find average billing amount per patient.
select p.patient_id, p.patient_name,avg(t.cost)as avg_billing from hospital_billing b
 join hospital_patient_treatments ht on b.patient_treatment_id=ht.patient_treatment_id 
 join hospital_appointments a on ht.appointment_id =a.appointment_id 
 join hospital_patients p on a.patient_id=p.patient_id 
 join hospital_treatments t on ht.treatment_id=t.treatment_id group by p.patient_id, p.patient_name; 
 
-- Task 32 : Show payment status distribution.
select payment_status,count(*) from hospital_billing group by payment_status;

-- Task 33 : Find average treatment cost.
select avg(cost) from hospital_treatments;

-- Task 34 : Create a report showing :
-- • Patient Name
-- • Doctor Name
-- • Department
-- • Treatment
-- • Billing Status
select p.patient_name,d.doctor_name,dept.department_name,t.treatment_name,b.payment_status from hospital_departments dept 
join hospital_doctors d on dept.department_id=d.department_id 
join hospital_appointments a on d.doctor_id=a.doctor_id 
join hospital_patients p on a.patient_id=p.patient_id 
join hospital_patient_treatments ht on a.appointment_id=ht.appointment_id 
join hospital_treatments t on ht.treatment_id=t.treatment_id 
join hospital_billing b on ht.patient_treatment_id= b.patient_treatment_id;

-- Task 35 : Create procedure to display appointment history of a patient.
delimiter //
create procedure appointment_history1(in p_id int)
begin
     select p.patient_id, p.patient_name,a.appointment_id,a.appointment_date,a.status,ht.treatment_id from hospital_appointments a left join hospital_patient_treatments ht on a.appointment_id=ht.appointment_id join hospital_patients p on a.patient_id=p.patient_id where p.patient_id=p_id;
end //
delimiter ;

call appointment_history1(1);