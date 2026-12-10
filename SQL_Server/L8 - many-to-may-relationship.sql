create database rohit
use rohit
create table student(
student_id int primary key,
student_name varchar(20)
);

insert into student(student_id,student_name) values(1,'rohan');
insert into student(student_id,student_name) values(2,'mohan');

create table batch(
batch_id int primary key,
batch_name varchar(20)
);

insert into batch(batch_id,batch_name) values(1,'java-batch'),(2,'sql-batch');
create table StudentBatch(
student_id int foreign key references student(student_id),
batch_id int foreign key references batch(batch_id)
);

insert into StudentBatch values(2,2)

select * from StudentBatch

select student.student_id,student_name,batch_name 
from student 
inner join StudentBatch on student.student_id = StudentBatch.student_id
inner join batch on StudentBatch.batch_id = batch.batch_id