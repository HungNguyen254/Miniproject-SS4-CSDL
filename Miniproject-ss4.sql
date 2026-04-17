Create database  Miniprojectss4;
use Miniprojectss4;
create table Students(
	StudentId varchar(10) primary key,
    StudentName nvarchar(90) not null,
    DateOfBirth Date,
    Email varchar(90) unique not null
);
create table Teacher(
	TeacherId varchar(10) primary key,
    TeacherName varchar(90) not null,
    Email varchar(90) unique not null
);
create table Course(
	CourseId varchar(10) primary key,
    NameCourse varchar(200) not null,
    DescriptionCourse varchar(255),
    NumberOfLesson int not null,
    TeacherId varchar(255),
    foreign key (TeacherId) references Teacher (TeacherId)
);
create table Score(
	StudentId varchar(10),
    foreign key (StudentId) references Students(StudentId),
    CourseId varchar(10),
    foreign key (CourseId) references Course (CourseId),
    MidtermScore decimal(2,2) check(MidtermScore > 0 AND MidtermScore < 10),
    FinalScore decimal(2,2) check(FinalScore>0 AND FinalScore <= 10)
);
create table Enrollment(
	RegisterCourseId int primary key auto_increment,
    studentId varchar(255),
    foreign key (StudentId) references Students (studentId),
    courseId varchar(255),
    foreign key (courseId) references Course (CourseId),
    enrollmentDate date
);
alter table Score
modify column MidtermScore float check(MidtermScore >= 0 AND MidtermScore <= 10);
alter table Score
modify column FinalScore float check(FinalScore>=0 AND FinalScore <= 10);
insert into Students (StudentId,StudentName,DateOfBirth,Email)
value 
('CN1','Nguyễn Văn A','2023-03-23','NVA@gmail.com'),
('CN2','Nguyễn Trần B','2003-03-30','NTB@gmail.com'),
('CN3','Nguyễn Thị C','2004-03-02','NTC@gmail.com'),
('CN4','Trần Văn D','2002-02-13','jklb@gmail.com'),
('CN5','Nguyễn Văn E','2004-12-12','NVE@gmail.com');
insert into Teacher(TeacherId,TeacherName,Email) 
value 
('GV1','Giáo viên A','GVA@gmail.com'),
('GV2','Giáo viên B','GVB@gmail.com'),
('GV3','Giáo viên C','GVC@gmail.com'),
('GV4','Giáo viên D','GVD@gmail.com'),
('GV5','Giáo viên E','GVE@gmail.com');
insert  into Course (CourseId,NameCourse,DescriptionCourse,NumberOfLesson,teacherId) 
value 
('M1','Lập trình C','Làm quen với ngôn ngữ lập trình nền tảng','30','GV1'),
('M2','Lập trình JS','Làm quen với ngôn ngữ lập trình web','40','GV1'),
('M3','Lập trình C++','Làm quen với ngôn ngữ lập trình hướng đối tượng','35','GV3'),
('M4','Lập trình C#','Làm quen với ngôn ngữ lập trình hiện đại dễ học hơn C','40','GV5'),
('M5','Lập trình web với html và css','Làm quen với ngôn ngữ lập trình đầu tiên tạo nên một web tĩnh','35','GV2');
insert into Enrollment(enrollmentDate,studentId,courseId)
value
('2026-04-17','CN1','M2'),
('2026-04-16','CN4','M5'),
('2026-04-15','CN3','M4'),
('2026-04-15','CN1','M1'),
('2026-04-16','CN2','M3');
insert into Score (StudentId,CourseId,MidtermScore,FinalScore)
value
('CN1','M2',7.8,8.0),
('CN1','M4',9.8,9.0),
('CN3','M2',5.8,6.0),
('CN4','M5',3.8,4.0),
('CN4','M1',6.8,7.0);
update Students
set Email = 'NVAUP@gmail.com'
where Studentid = 'CN1';
update course 
set DescriptionCourse = 'Áp dụng ngôn ngữ lập trình vào trong web tĩnh'
where CourseId = 'M2';
Update Score
set FinalScore = 1.0
where StudentId = 'CN1' AND CourseId = 'M2';
select * from score;
delete from score 
where studentid = 'CN1' AND CourseId = 'M2';
select *from Students;
select * from Teacher;
Select * from Course;
select * from Score;
select * from enrollment;
SELECT CourseId, TeacherId FROM Course;
SET SQL_SAFE_UPDATES = 0;
SELECT 
    course.CourseId,
    course.NameCourse,
    teacher.TeacherName,
    teacher.Email
FROM Course
LEFT JOIN Teacher
ON course.TeacherId = teacher.TeacherId;
Select 
Students.StudentId,
Students.StudentName,
enrollment.enrollmentDate,
course.NameCourse
from enrollment
left join students
On enrollment.studentId = students.StudentId
left join course
 on enrollment.courseid = course.courseid;
Select 
Students.StudentId,
Students.StudentName,
score.midtermscore,
score.Finalscore,
course.NameCourse
from score
left join students
On score.studentId = students.StudentId
left join course
 on score.courseid = course.courseid;
 