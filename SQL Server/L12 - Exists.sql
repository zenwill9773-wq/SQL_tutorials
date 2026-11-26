IF OBJECT_ID('studentBatches', 'U') IS NOT NULL DROP TABLE studentBatches;
IF OBJECT_ID('batch', 'U') IS NOT NULL DROP TABLE batch;
IF OBJECT_ID('student', 'U') IS NOT NULL DROP TABLE student;

CREATE TABLE batch (
    batch_id INT PRIMARY KEY IDENTITY(1,1),
    batch_name VARCHAR(50) NOT NULL,
    start_date DATE,
    instructor VARCHAR(100)
);

CREATE TABLE student (
    student_id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
);

Create table studentBatches(
Batch_id int REFERENCES batch(batch_id) not null,
student_id int REFERENCES student(student_id) not null
)


INSERT INTO batch (batch_name, start_date, instructor) 
VALUES 
    ('Web Development 101', '2026-09-01', 'Sarah Jenkins'),
    ('Data Science Bootcamp', '2026-09-15', 'Dr. Aris Thorne'),
    ('Cybersecurity Essentials', '2026-10-01', 'Marcus Vance');

-- 4. Populate the Student table
INSERT INTO student (name, email) 
VALUES 
    ('Alex', 'alex.rivera@example.com' ),
    ('Liam', 'liam.chen@example.com' ),
    ('Maya',  'maya.patel@example.com'),
    ('Sofia',  'sofia.gomez@example.com'),
    ('Ethan',  'ethan.hunt@example.com');


insert into studentBatches(Batch_id,student_id)
select 3,2 where
not exists(
select 1
from studentBatches
where batch_id = 3 and student_id = 2
)

select *
from studentBatches