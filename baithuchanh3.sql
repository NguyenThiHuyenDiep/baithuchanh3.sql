CREATE DATABASE StudentDB;
USE StudentDB;

-- 1. Bảng Khoa
CREATE TABLE Department (
    DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- 2. Bảng SinhVien
CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 3. Bảng MonHoc
CREATE TABLE Course (
    CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

-- 4. Bảng DangKy
CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2), 
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');
-- Cau 1: 
create View ViewStutudentBasic as
select
s.StutudentID,
s.FullName,
d.DeptNtName

from Student S
join department d on d.DeptID = s.DeptID;
select * from ViewStutudentBasic;

-- Cau 2: Tạo một Regular Index tên là idxFullName cho cột FullName của bảngStutudent.
create index idxFullname on Student(fullname);

-- Cau 3: Viết Stored Procedudure GetStutudentsIT (khkhông có tham số)
 DELIMITER $$
 create Procedudure GetStutudentsIT()
 begin
 select *
 from student s
 join department d on d.DeptID = s.DeptID
 where d.DeptNtName = InfoformationTeTechnology
 end \\
 DELIMITER ;
 call proc_ProcedureName();
 
 -- Cau 4: 
 create View ViewStutudentCountByDept as
 select 
 d. deptname,
 s. TotalStutudent
 from student s
 join department d on d.DeptID = s.DeptID;
 select * from ViViewStutudentCountByDept;
 
 -- Từ ViView trên, viết truruy vấn hiển thị khkhoa có nhiều sinh viên nhất.
 
 -- Cau 5 : a) Viết Stored Procedudure GetToTopScoreStutudent với tham số: INvarCourseID VAVARCHAR(6).
 DELIMITER $$
 create Procedure GetToTopScoreStutudent(
 in s_studentID int,
 in s_FullName int,
 in d_DeptNtName int,
 IN varCourseID VARCHAR(6)
 )
 DELIMITER ;
-- Hiển thị sinh viên có điểm cao nhất trong môn học được truyền vào

 
 
 
 
