-- ===============================================
-- 1. Створення бази даних
-- ===============================================
IF DB_ID('Academy') IS NULL
    CREATE DATABASE Academy;
GO
USE Academy;
GO

-- ===============================================
-- 2. Створення таблиць
-- ===============================================
-- Таблиця факультетів
CREATE TABLE Faculties (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE,
    Dean NVARCHAR(MAX) NOT NULL
);
-- Коментар: Таблиця факультетів з унікальною назвою та деканом.

-- Таблиця кафедр
CREATE TABLE Departments (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE,
    Financing MONEY NOT NULL DEFAULT 0 CHECK(Financing >= 0),
    FacultyId INT NOT NULL,
    Building INT NOT NULL CHECK(Building BETWEEN 1 AND 5),
    CONSTRAINT FK_Department_Faculty FOREIGN KEY(FacultyId) REFERENCES Faculties(Id)
);
-- Коментар: Кафедри прив'язані до факультетів, є фінансування та корпус.

-- Таблиця груп
CREATE TABLE Groups (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(10) NOT NULL UNIQUE,
    Rating INT NOT NULL CHECK(Rating BETWEEN 0 AND 5),
    Year INT NOT NULL CHECK(Year BETWEEN 1 AND 5),
    DepartmentId INT NOT NULL,
    CONSTRAINT FK_Group_Department FOREIGN KEY(DepartmentId) REFERENCES Departments(Id)
);
-- Коментар: Групи студентів з рейтингом та курсом.

-- Таблиця викладачів
CREATE TABLE Teachers (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(MAX) NOT NULL,
    Surname NVARCHAR(MAX) NOT NULL,
    Salary MONEY NOT NULL CHECK(Salary > 0),
    Premium MONEY NOT NULL DEFAULT 0 CHECK(Premium >= 0),
    EmploymentDate DATE NOT NULL CHECK(EmploymentDate >= '1990-01-01'),
    Position NVARCHAR(MAX) NOT NULL,
    IsAssistant BIT NOT NULL DEFAULT 0,
    IsProfessor BIT NOT NULL DEFAULT 0
);
-- Коментар: Викладачі з даними про зарплату, надбавку, посаду та статус асистента/професора.

-- Таблиця дисциплін
CREATE TABLE Subjects (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE
);
-- Коментар: Дисципліни з унікальними назвами.

-- Таблиця лекцій
CREATE TABLE Lectures (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Date DATE NOT NULL CHECK(Date <= GETDATE()),
    DayOfWeek INT NOT NULL CHECK(DayOfWeek BETWEEN 1 AND 7),
    LectureRoom NVARCHAR(MAX) NOT NULL,
    TeacherId INT NOT NULL,
    SubjectId INT NOT NULL,
    CONSTRAINT FK_Lecture_Teacher FOREIGN KEY(TeacherId) REFERENCES Teachers(Id),
    CONSTRAINT FK_Lecture_Subject FOREIGN KEY(SubjectId) REFERENCES Subjects(Id)
);
-- Коментар: Лекції прив’язані до викладача і дисципліни, з датою та аудиторією.

-- Таблиця студентів
CREATE TABLE Students (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(MAX) NOT NULL,
    Surname NVARCHAR(MAX) NOT NULL,
    Rating INT NOT NULL CHECK(Rating BETWEEN 0 AND 5)
);
-- Коментар: Студенти з рейтингом.

-- Зв'язок груп та студентів
CREATE TABLE GroupsStudents (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    GroupId INT NOT NULL,
    StudentId INT NOT NULL,
    CONSTRAINT FK_GS_Group FOREIGN KEY(GroupId) REFERENCES Groups(Id),
    CONSTRAINT FK_GS_Student FOREIGN KEY(StudentId) REFERENCES Students(Id)
);
-- Коментар: Відображає, які студенти в яких групах.

-- Таблиця кураторів
CREATE TABLE Curators (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(MAX) NOT NULL,
    Surname NVARCHAR(MAX) NOT NULL
);
-- Коментар: Куратори груп.

-- Зв'язок груп та кураторів
CREATE TABLE GroupsCurators (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    GroupId INT NOT NULL,
    CuratorId INT NOT NULL,
    CONSTRAINT FK_GC_Group FOREIGN KEY(GroupId) REFERENCES Groups(Id),
    CONSTRAINT FK_GC_Curator FOREIGN KEY(CuratorId) REFERENCES Curators(Id)
);
-- Коментар: Відображає, який куратор за яку групу відповідає.

-- Зв'язок груп та лекцій
CREATE TABLE GroupsLectures (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    GroupId INT NOT NULL,
    LectureId INT NOT NULL,
    CONSTRAINT FK_GL_Group FOREIGN KEY(GroupId) REFERENCES Groups(Id),
    CONSTRAINT FK_GL_Lecture FOREIGN KEY(LectureId) REFERENCES Lectures(Id)
);
-- Коментар: Відображає, які лекції для яких груп.

-- ===============================================
-- 3. Наповнення тестовими даними
-- ===============================================
-- Факультети
INSERT INTO Faculties (Name, Dean) VALUES
('Computer Science', 'Alice Johnson'),
('Mathematics', 'Robert Smith'),
('Physics', 'Linda Brown');

-- Кафедри
INSERT INTO Departments (Name, Financing, FacultyId, Building) VALUES
('Software Development', 15000, 1, 2),
('Cybersecurity', 12000, 1, 2),
('Applied Math', 20000, 2, 3),
('Theoretical Physics', 25000, 3, 1);

-- Групи
INSERT INTO Groups (Name, Rating, Year, DepartmentId) VALUES
('D101', 4, 1, 1),
('D102', 3, 1, 1),
('D201', 5, 2, 2),
('D202', 2, 2, 2),
('D301', 4, 3, 3),
('D302', 3, 3, 3),
('D401', 5, 4, 4);

-- Викладачі
INSERT INTO Teachers (Name, Surname, Salary, Premium, EmploymentDate, Position, IsAssistant, IsProfessor) VALUES
('John', 'Doe', 1000, 200, '2000-03-15', 'Assistant', 1, 0),
('Dave', 'McQueen', 1500, 300, '1995-06-20', 'Professor', 0, 1),
('Jack', 'Underhill', 1200, 250, '1998-02-10', 'Professor', 0, 1),
('Emma', 'Stone', 900, 180, '2005-01-05', 'Assistant', 1, 0),
('Liam', 'Neeson', 1100, 220, '2001-05-11', 'Assistant', 1, 0),
('Olivia', 'Brown', 1400, 350, '1999-09-09', 'Professor', 0, 1);

-- Дисципліни
INSERT INTO Subjects (Name) VALUES
('Databases'),('Algorithms'),('Networking'),('Cybersecurity'),('Calculus'),('Linear Algebra'),('Quantum Mechanics');

-- Лекції
INSERT INTO Lectures (Date, DayOfWeek, LectureRoom, TeacherId, SubjectId) VALUES
('2026-03-10', 2, 'D201', 1, 1),
('2026-03-10', 3, 'D101', 2, 2),
('2026-03-11', 4, 'C301', 3, 5),
('2026-03-12', 5, 'B202', 4, 3),
('2026-03-12', 5, 'A101', 5, 6),
('2026-03-13', 6, 'D302', 6, 7);

-- Студенти
INSERT INTO Students (Name, Surname, Rating) VALUES
('Tom', 'Hanks', 4),
('Emma', 'Watson', 5),
('Daniel', 'Radcliffe', 3),
('Natalie', 'Portman', 5),
('Chris', 'Evans', 4),
('Scarlett', 'Johansson', 3);

-- Групи-студенти
INSERT INTO GroupsStudents (GroupId, StudentId) VALUES
(1,1),(1,2),(2,3),(2,4),(3,5),(3,6);

-- Куратори
INSERT INTO Curators (Name, Surname) VALUES
('Mark', 'Spencer'),
('Julia', 'Roberts');

-- Групи-куратори
INSERT INTO GroupsCurators (GroupId, CuratorId) VALUES
(1,1),(2,2);

-- Групи-лекції
INSERT INTO GroupsLectures (GroupId, LectureId) VALUES
(1,1),(2,2),(3,3),(3,4),(4,5),(4,6);

-- ===============================================
-- 4. SELECT-запити для домашки
-- ===============================================
-- Приклади для перевірки
-- 1. Вивести таблицю кафедр у зворотному порядку полів
SELECT Building, Financing, FacultyId, Name, Id FROM Departments;

-- 2. Назви груп та їх рейтинги
SELECT Name AS [Group Name], Rating AS [Group Rating] FROM Groups;

-- 3. Прізвища викладачів, % ставки від надбавки і % від зарплати
SELECT Surname, 
       Premium*100.0/NULLIF(Salary,0) AS [Premium%], 
       (Salary+Premium)*100.0/NULLIF(Salary,0) AS [Salary+Premium%]
FROM Teachers;

-- 4. The dean of faculty …
SELECT 'The dean of faculty ' + Name + ' is ' + Dean AS FacultyInfo FROM Faculties;

-- 5. Викладачі-професори з зарплатою > 1050
SELECT Surname FROM Teachers WHERE IsProfessor = 1 AND Salary > 1050;

-- 6. Кафедри з фондом <11000 або >25000
SELECT Name FROM Departments WHERE Financing < 11000 OR Financing > 25000;

-- 7. Назви факультетів, окрім Computer Science
SELECT Name FROM Faculties WHERE Name <> 'Computer Science';

-- 8. Прізвища і посади викладачів, які не професори
SELECT Surname, Position FROM Teachers WHERE IsProfessor = 0;

-- 9. Асистенти з надбавкою 160..550
SELECT Surname, Position, Salary, Premium 
FROM Teachers 
WHERE IsAssistant=1 AND Premium BETWEEN 160 AND 550;

-- 10. Прізвища та ставки асистентів
SELECT Surname, Salary FROM Teachers WHERE IsAssistant=1;

-- 11. Викладачі, прийняті до 01.01.2000
SELECT Surname, Position FROM Teachers WHERE EmploymentDate < '2000-01-01';

-- 12. Назви кафедр до 'Software Development'
SELECT Name AS [Name of Department] FROM Departments WHERE Name < 'Software Development' ORDER BY Name;

-- 13. Асистенти з зарплатою (Salary+Premium) <=1200
SELECT Surname FROM Teachers WHERE IsAssistant=1 AND (Salary+Premium) <= 1200;

-- 14. Групи 5-го курсу з рейтингом 2..4
SELECT Name FROM Groups WHERE Year=5 AND Rating BETWEEN 2 AND 4;

-- 15. Асистенти з Salary < 550 або Premium <200
SELECT Surname FROM Teachers WHERE IsAssistant=1 AND (Salary<550 OR Premium<200);

-- ===============================================
-- 5. Агрегати
-- ===============================================
-- Кількість викладачів кафедри 'Software Development'
SELECT COUNT(*) AS NumTeachers FROM Teachers t
JOIN Departments d ON d.Id = 1;

-- Середня ставка викладачів факультету 'Computer Science'
SELECT AVG(Salary) AS AvgSalary FROM Teachers t
JOIN Departments d ON t.Id=d.Id
JOIN Faculties f ON d.FacultyId=f.Id
WHERE f.Name='Computer Science';
