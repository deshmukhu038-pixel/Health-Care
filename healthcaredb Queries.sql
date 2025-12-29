use healthcaredb;

select*from patients;
select*from appointments;
select*from billing;
select*from doctors;
select*from prescriptions;

-- get all appointments for a specific patient
select*from appointments
where patient_id = 1; 

-- get all prescriptions for a specific appointment
select*from prescriptions
where appointment_id = 1;

-- get billing info for a specific appointment
select*from billing
where appointment_id = 1;

-- list all apppointment with billing status
select a.appointment_id, p.first_name as patient_first_name, p.last_name as patient_lasr_name,
 d.first_name as doctor_fisrt_name, d.last_name as doctor_last_name, b.amount, b.payment_date, b.status
from appointments a 
join patients p on a.patient_id = p.patient_id
join doctors d on a.doctor_id = d.doctor_id
join billing b on a.appointment_id = b.appointment_id;

-- find all paid billing
select*from billing
where status = 'Paid';

-- calculate total amount billed and total paid amount
select 
(select sum(amount) from billing) as total_billed,
(select sum(amount) from billing where status = 'Paid') as total_paid;

-- get the no. of appointment by specialty
select d.specialty, count(a.APPOINTMENT_id) as number_of_appointments
from appointments a 
join doctors d on a.doctor_id = d.doctor_id
group by d.specialty;

-- find the most common reason for appointment
select reason,
count(*) as count
from appointments
group by reason
order by count desc;

-- list patient wuth their latest appointment date
select p.patient_id, p.first_name, p.last_name, max(appointment_date) as latest_appointment
from patients p
join appointments a on p.patient_id = a.patient_id
group by p.patient_id, p.first_name, p.last_name;

-- list all docto9rs and the number of appointment they had
select d.doctor_id, d.first_name, d.last_name, count(a.appointment_id) as number_of_appointments
from doctors d 
left join appointments a on d.doctor_id = a.doctor_id
group by d.doctor_id, d.first_name, d.last_name;

-- get patients who had appiontments in the last 90 days
select distinct p.*
from patients p 
join appointments a on p.patient_id = a.patient_id
where str_to_date(a.appointment_date, '%d-%m-%Y') >= curdate() - interval 90 DAY;

-- find prescriptions associtiion with appointments that are pending paument
select pr.prescription_id, pr.medication, pr.dosage, pr.instructions
from prescriptions pr 
join appointments a on pr.appointment_id = a.appointment_id
join billing b on a.appointment_id = b.appointment_id 
where b.status = 'pending';

-- analyze gender
select gender, count(*) as count
from patients
group by gender;

-- identify the most frequency prescripted medication and their total dosage
select medication, count(*) as frequency, sum(cast(substring_index(dosage,' ', 1) as unsigned)) as total_dosage
from prescriptions
group by medication
order by frequency desc;

-- avg billing amount nby number of appointments
select p.patient_id, count(a.appointment_id) as appointment_count, avg(b.amount) as avg_billing_amount
from patients p 
left join appointments a on p.patient_id = a.patient_id
left join billing b on a.appointment_id = b.appointment_id
group by p.patient_id;

-- day wise appointment count
select appointment_date, count(*) as appointment_count
from appointments
group by appointment_date;

-- find patients with missing appointments
select p.patient_id, p.first_name, p.last_name
from patients p 
left join appointments a on p.patient_id = a.patient_id
where a.appointment_id is null;

-- find appointments without billing records
select a.appointment_id, a.patient_id, a.doctor_id, a.appointment_date
from appointments a 
left join billing b on a.appointment_id = b.appointment_id
where b.billing_id is null ;

-- find all appointments for doctor with id 1
select a.appointment_id, p.first_name as patient_first_name, p.last_name as patient_last_name, a.appointment_date, a.reason
from appointments a 
join patients p on a.patient_id = p.patient_id
where a.doctor_id = 1;

-- all prescriptions with paymemt status as pending
select p.medication, p.dosage, p.instructions, b.amount, b.payment_date, b.status
from prescriptions p 
join appointments a on p.appointment_id = a.appointment_id
join billing b on a.appointment_id = b.appointment_id
where b.status = 'pending';

-- change appointment_date from text to date
-- disable safe mode 
set sql_safe_updates=0;

update appointments
set appointment_date = str_to_date(appointment_date, '%d-%m-%Y');

alter table appointments
modify column appointment_date Date ;

-- list all patients who had appointments in august
select distinct p.first_name, p.last_name, p.dob, p.gender, a.appointment_date
from patients p 
join appointments a on p.patient_id = a.patient_id
where date_format(a.appointment_date, '%Y-%m') = '2025-08';

-- list all doctors and their appointments in august till today
select d.first_name, d.last_name,a.appointment_date, p.first_name as patient_first_name, p.last_name as patient_last_name, a.appointment_date, a.reason
from doctors d 
join appointments a on d.doctor_id = a.doctor_id
join patients p on a.patient_id = p.patient_id
where a.appointment_date between '2025-08-01' and '2025-08-10';

-- get total amount billed per doctor
select d.first_name, d.last_name, d.specialty, sum(b.amount) as total_billed
from doctors d 
join appointments a on d.doctor_id = a.doctor_id
join billing b on a.appointment_id = b.appointment_id
group by d.first_name, d.last_name, d.specialty
order by total_billed desc;