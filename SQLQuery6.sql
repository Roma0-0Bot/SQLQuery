
USE systemschool;

CREATE TABLE Teacher (
    Teacher_Id INT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    Hire_Date DATE NOT NULL,
    Specialization VARCHAR(100) NOT NULL
);

CREATE TABLE ClassRoom (
    Room_Num INT PRIMARY KEY,
    Floor_Num INT NOT NULL,
    Building VARCHAR(100),
    Capacity INT NOT NULL
    CHECK (Capacity > 0));


    CREATE TABLE Semester (
    Semester_Id INT PRIMARY KEY,
    Semester_Name VARCHAR(50) NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE NOT NULL
);

CREATE TABLE Course (
    Course_Id INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Credit_Hours INT NOT NULL,
    Course_Code VARCHAR(20) UNIQUE NOT NULL,
    Teacher_Id INT NOT NULL,
    Prerequisites_Id INT,

    CONSTRAINT FK_Course_Teacher
        FOREIGN KEY (Teacher_Id)
        REFERENCES Teacher(Teacher_Id),

    CONSTRAINT FK_Course_Prerequisite
        FOREIGN KEY (Prerequisites_Id)
        REFERENCES Course(Course_Id)
);

CREATE TABLE Schedule (
    Schedule_Id INT PRIMARY KEY,
    Week_Day VARCHAR(20) NOT NULL,
    Start_Time TIME NOT NULL,
    End_Time TIME NOT NULL,
    Course_Id INT NOT NULL,
    Room_Num INT NOT NULL,
    Teacher_Id INT NOT NULL,

    CONSTRAINT FK_Schedule_Course
        FOREIGN KEY (Course_Id)
        REFERENCES Course(Course_Id),

    CONSTRAINT FK_Schedule_ClassRoom
        FOREIGN KEY (Room_Num)
        REFERENCES ClassRoom(Room_Num),

    CONSTRAINT FK_Schedule_Teacher
        FOREIGN KEY (Teacher_Id)
        REFERENCES Teacher(Teacher_Id)
);

CREATE TABLE Student (
    Student_Id INT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Gender VARCHAR(10) NOT NULL,
    Birth_Date DATE NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    Address VARCHAR(255),
    Enrollment_Date DATE,
    Age INT,
    Schedule_Id INT,

    CONSTRAINT FK_Student_Schedule
        FOREIGN KEY (Schedule_Id)
        REFERENCES Schedule(Schedule_Id)
);

CREATE TABLE StudentCard (
    Card_Id INT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Level VARCHAR(20),
    Student_Id INT UNIQUE NOT NULL,

    CONSTRAINT FK_StudentCard_Student
        FOREIGN KEY (Student_Id)
        REFERENCES Student(Student_Id)
);

CREATE TABLE Enrollment (
    Enrollment_Id INT PRIMARY KEY,
    Enrollment_Date DATE NOT NULL,
    Student_Id INT NOT NULL,
    Course_Id INT NOT NULL,
    Semester_Id INT NOT NULL,

    CONSTRAINT FK_Enrollment_Student
        FOREIGN KEY (Student_Id)
        REFERENCES Student(Student_Id),

    CONSTRAINT FK_Enrollment_Course
        FOREIGN KEY (Course_Id)
        REFERENCES Course(Course_Id),

    CONSTRAINT FK_Enrollment_Semester
        FOREIGN KEY (Semester_Id)
        REFERENCES Semester(Semester_Id)
);

CREATE TABLE Attendance (
    Attendance_Id INT PRIMARY KEY,
    Attendance_Date DATE NOT NULL,
    Status VARCHAR(20) NOT NULL,
    Student_Id INT NOT NULL,
    Course_Id INT,

    CONSTRAINT FK_Attendance_Student
        FOREIGN KEY (Student_Id)
        REFERENCES Student(Student_Id),

    CONSTRAINT FK_Attendance_Course
        FOREIGN KEY (Course_Id)
        REFERENCES Course(Course_Id)
);

CREATE TABLE Exam (
    Exam_Id INT PRIMARY KEY,
    Exam_Type VARCHAR(50) NOT NULL,
    Exam_Date DATE NOT NULL,
    Course_Id INT NOT NULL,

    CONSTRAINT FK_Exam_Course
        FOREIGN KEY (Course_Id)
        REFERENCES Course(Course_Id)
);

CREATE TABLE Result (
    Result_Id INT PRIMARY KEY,
    Score DECIMAL(5,2) NOT NULL CHECK (Score >= 0 AND Score <= 100),
    Grade VARCHAR(5) NOT NULL,
    Exam_Id INT NOT NULL,
    Student_Id INT NOT NULL,

    CONSTRAINT FK_Result_Exam
        FOREIGN KEY (Exam_Id)
        REFERENCES Exam(Exam_Id),

    CONSTRAINT FK_Result_Student
        FOREIGN KEY (Student_Id)
        REFERENCES Student(Student_Id)
);


INSERT INTO Teacher VALUES
(1,'Ahmed','Ali','ahmed1@uni.com','01011111111','2020-01-15','Database'),
(2,'Sara','Hassan','sara2@uni.com','01022222222','2019-03-10','Networks'),
(3,'Mona','Khaled','mona3@uni.com','01033333333','2021-05-20','AI'),
(4,'Omar','Fathy','omar4@uni.com','01044444444','2018-09-12','Programming'),
(5,'Nour','Adel','nour5@uni.com','01055555555','2022-02-18','Cyber Security'),
(6,'Youssef','Samy','youssef6@uni.com','01066666666','2020-11-05','Math'),
(7,'Laila','Mahmoud','laila7@uni.com','01077777777','2017-07-25','Physics'),
(8,'Karim','Nabil','karim8@uni.com','01088888888','2019-12-30','Chemistry'),
(9,'Salma','Tarek','salma9@uni.com','01099999999','2021-04-14','English'),
(10,'Hany','Mostafa','hany10@uni.com','01111111111','2016-06-08','Statistics'),
(11,'Dina','Ashraf','dina11@uni.com','01122222222','2022-01-11','Data Science'),
(12,'Amr','Wael','amr12@uni.com','01133333333','2018-10-03','Operating Systems'),
(13,'Rania','Fouad','rania13@uni.com','01144444444','2020-08-22','Software Engineering'),
(14,'Tamer','Gamal','tamer14@uni.com','01155555555','2019-05-17','Machine Learning'),
(15,'Heba','Sayed','heba15@uni.com','01166666666','2021-03-09','Business');


INSERT INTO ClassRoom VALUES
(101,1,'A',30),
(102,1,'A',35),
(103,1,'A',40),
(104,1,'B',25),
(105,2,'B',50),
(106,2,'B',45),
(107,2,'C',60),
(108,2,'C',55),
(109,3,'C',70),
(110,3,'D',80),
(111,3,'D',65),
(112,4,'D',90),
(113,4,'E',100),
(114,4,'E',75),
(115,5,'F',120);


INSERT INTO Semester VALUES
(1,'Spring 2023','2023-02-01','2023-06-01'),
(2,'Fall 2023','2023-09-01','2024-01-01'),
(3,'Spring 2024','2024-02-01','2024-06-01'),
(4,'Fall 2024','2024-09-01','2025-01-01'),
(5,'Spring 2025','2025-02-01','2025-06-01'),
(6,'Fall 2025','2025-09-01','2026-01-01'),
(7,'Spring 2026','2026-02-01','2026-06-01'),
(8,'Fall 2026','2026-09-01','2027-01-01'),
(9,'Spring 2027','2027-02-01','2027-06-01'),
(10,'Fall 2027','2027-09-01','2028-01-01'),
(11,'Spring 2028','2028-02-01','2028-06-01'),
(12,'Fall 2028','2028-09-01','2029-01-01'),
(13,'Spring 2029','2029-02-01','2029-06-01'),
(14,'Fall 2029','2029-09-01','2030-01-01'),
(15,'Spring 2030','2030-02-01','2030-06-01');


INSERT INTO Course VALUES
(1,'Database Systems',3,'CS101',1,NULL),
(2,'Computer Networks',3,'CS102',2,1),
(3,'Artificial Intelligence',3,'CS103',3,1),
(4,'Programming Basics',4,'CS104',4,NULL),
(5,'Cyber Security',3,'CS105',5,2),
(6,'Discrete Mathematics',3,'CS106',6,NULL),
(7,'Physics',2,'CS107',7,NULL),
(8,'Chemistry',2,'CS108',8,NULL),
(9,'Technical English',2,'CS109',9,NULL),
(10,'Statistics',3,'CS110',10,6),
(11,'Data Science',3,'CS111',11,10),
(12,'Operating Systems',4,'CS112',12,4),
(13,'Software Engineering',3,'CS113',13,4),
(14,'Machine Learning',3,'CS114',14,3),
(15,'Business Management',2,'CS115',15,NULL);


INSERT INTO Schedule VALUES
(1,'Sunday','08:00:00','10:00:00',1,101,1),
(2,'Monday','10:00:00','12:00:00',2,102,2),
(3,'Tuesday','09:00:00','11:00:00',3,103,3),
(4,'Wednesday','08:00:00','10:00:00',4,104,4),
(5,'Thursday','11:00:00','01:00:00',5,105,5),
(6,'Sunday','12:00:00','02:00:00',6,106,6),
(7,'Monday','01:00:00','03:00:00',7,107,7),
(8,'Tuesday','02:00:00','04:00:00',8,108,8),
(9,'Wednesday','09:00:00','11:00:00',9,109,9),
(10,'Thursday','08:00:00','10:00:00',10,110,10),
(11,'Sunday','10:00:00','12:00:00',11,111,11),
(12,'Monday','12:00:00','02:00:00',12,112,12),
(13,'Tuesday','11:00:00','01:00:00',13,113,13),
(14,'Wednesday','01:00:00','03:00:00',14,114,14),
(15,'Thursday','03:00:00','05:00:00',15,115,15);


INSERT INTO Student VALUES
(1,'Ali','Mohamed','Male','2002-01-01','ali1@student.com','01211111111','Cairo','2021-09-01',22,1),
(2,'Mariam','Adel','Female','2001-02-02','mariam2@student.com','01222222222','Giza','2021-09-01',23,2),
(3,'Ola','Tamer','Female','2003-03-03','ola3@student.com','01233333333','Alex','2022-09-01',21,3),
(4,'Kareem','Ahmed','Male','2002-04-04','kareem4@student.com','01244444444','Mansoura','2021-09-01',22,4),
(5,'Nada','Wael','Female','2001-05-05','nada5@student.com','01255555555','Aswan','2020-09-01',23,5),
(6,'Hassan','Nader','Male','2000-06-06','hassan6@student.com','01266666666','Luxor','2019-09-01',24,6),
(7,'Aya','Mostafa','Female','2002-07-07','aya7@student.com','01277777777','Sohag','2021-09-01',22,7),
(8,'Mahmoud','Samy','Male','2003-08-08','mahmoud8@student.com','01288888888','Tanta','2022-09-01',21,8),
(9,'Salma','Ali','Female','2001-09-09','salma9@student.com','01299999999','Cairo','2020-09-01',23,9),
(10,'Yara','Khaled','Female','2002-10-10','yara10@student.com','01311111111','Giza','2021-09-01',22,10),
(11,'Omar','Fouad','Male','2000-11-11','omar11@student.com','01322222222','Alex','2019-09-01',24,11),
(12,'Nour','Ashraf','Female','2003-12-12','nour12@student.com','01333333333','Ismailia','2022-09-01',21,12),
(13,'Adam','Hesham','Male','2002-01-13','adam13@student.com','01344444444','Port Said','2021-09-01',22,13),
(14,'Farah','Sayed','Female','2001-02-14','farah14@student.com','01355555555','Fayoum','2020-09-01',23,14),
(15,'Ziad','Nabil','Male','2000-03-15','ziad15@student.com','01366666666','Minya','2019-09-01',24,15);


INSERT INTO StudentCard VALUES
(1,'Ali','Mohamed','Level 1',1),
(2,'Mariam','Adel','Level 2',2),
(3,'Ola','Tamer','Level 1',3),
(4,'Kareem','Ahmed','Level 2',4),
(5,'Nada','Wael','Level 3',5),
(6,'Hassan','Nader','Level 4',6),
(7,'Aya','Mostafa','Level 2',7),
(8,'Mahmoud','Samy','Level 1',8),
(9,'Salma','Ali','Level 3',9),
(10,'Yara','Khaled','Level 2',10),
(11,'Omar','Fouad','Level 4',11),
(12,'Nour','Ashraf','Level 1',12),
(13,'Adam','Hesham','Level 2',13),
(14,'Farah','Sayed','Level 3',14),
(15,'Ziad','Nabil','Level 4',15);


INSERT INTO Enrollment VALUES
(1,'2023-09-01',1,1,1),
(2,'2023-09-01',2,2,2),
(3,'2023-09-01',3,3,3),
(4,'2023-09-01',4,4,4),
(5,'2023-09-01',5,5,5),
(6,'2023-09-01',6,6,6),
(7,'2023-09-01',7,7,7),
(8,'2023-09-01',8,8,8),
(9,'2023-09-01',9,9,9),
(10,'2023-09-01',10,10,10),
(11,'2023-09-01',11,11,11),
(12,'2023-09-01',12,12,12),
(13,'2023-09-01',13,13,13),
(14,'2023-09-01',14,14,14),
(15,'2023-09-01',15,15,15);


INSERT INTO Attendance VALUES
(1,'2024-01-01','Present',1,1),
(2,'2024-01-02','Absent',2,2),
(3,'2024-01-03','Present',3,3),
(4,'2024-01-04','Present',4,4),
(5,'2024-01-05','Absent',5,5),
(6,'2024-01-06','Present',6,6),
(7,'2024-01-07','Present',7,7),
(8,'2024-01-08','Absent',8,8),
(9,'2024-01-09','Present',9,9),
(10,'2024-01-10','Present',10,10),
(11,'2024-01-11','Absent',11,11),
(12,'2024-01-12','Present',12,12),
(13,'2024-01-13','Present',13,13),
(14,'2024-01-14','Absent',14,14),
(15,'2024-01-15','Present',15,15);


INSERT INTO Exam VALUES
(1,'Midterm','2024-03-01',1),
(2,'Final','2024-06-01',2),
(3,'Quiz','2024-04-01',3),
(4,'Midterm','2024-03-02',4),
(5,'Final','2024-06-02',5),
(6,'Quiz','2024-04-02',6),
(7,'Midterm','2024-03-03',7),
(8,'Final','2024-06-03',8),
(9,'Quiz','2024-04-03',9),
(10,'Midterm','2024-03-04',10),
(11,'Final','2024-06-04',11),
(12,'Quiz','2024-04-04',12),
(13,'Midterm','2024-03-05',13),
(14,'Final','2024-06-05',14),
(15,'Quiz','2024-04-05',15);


INSERT INTO Result VALUES
(1,85.50,'A',1,1),
(2,78.00,'B',2,2),
(3,91.25,'A',3,3),
(4,69.00,'C',4,4),
(5,88.75,'B+',5,5),
(6,95.00,'A+',6,6),
(7,72.50,'C+',7,7),
(8,81.00,'B',8,8),
(9,77.25,'B-',9,9),
(10,90.00,'A',10,10),
(11,66.50,'D',11,11),
(12,84.00,'B+',12,12),
(13,93.75,'A+',13,13),
(14,79.50,'B',14,14),
(15,87.00,'B+',15,15);
