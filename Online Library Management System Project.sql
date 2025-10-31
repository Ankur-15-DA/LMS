--1.CREATE A PROJECT ON ONLINE BASED Library Management System
--An online library management system offers a user-friendly way of issuing books and also viewing different books and titles available under a category. 

--Take the example of your college library, where both teachers and students can issue books. Usually, the number of days within which you have to return the book varies for both the groups. Also, each book has a unique ID, even if they are copies of the same book by the same author. So, a library management system has an entry for every book, capturing who has issued it, the issue duration, and the amount of fine, if any.

--1.	Analysing Database and Create Conceptual Schemas
--2.	Decompose all table to minimum Space Oriented
--3.	Describe all table Relationship
--4.	Find all Super Keys
--5.	Use All Types of Constraint on the Table
--6.	Create a Procedure for Required function

--Project Online Library Management System
--Create a database for the library

create database library_db
use library_db

--create tables for branches,employees,members,books,issued status and return status
--Branches
create table branch
(
Branch_ID varchar(10) primary key,
Manager_ID varchar(10),
Branch_Address varchar(30),
Contact_No varchar(15)
)
Insert into branch(Branch_ID,Manager_ID,Branch_Address,Contact_No)
values('101','A101','Delhi','9650532567'),
('102','A102','Mumbai','9550532567'),
('103','A101','Chennai','9850532567'),
('104','A101','Kolkata','9250532567')
select *from branch
--Employees
create table employees
(
Emp_ID varchar(10) primary key,
Emp_Name varchar(30),
Position varchar(30),
Salary decimal(10,2),
Branch_ID varchar(10) foreign key(Branch_ID) references branch(Branch_ID)
)
Insert into employees(Emp_ID,Emp_Name,Position,Salary,Branch_ID)
values('A11','Amit','Assistant Manager',45000,'101'),
('A12','Sumit','General Manager',55000,'102'),
('A13','Romi','Branch Manager',50000,'103'),
('A14','Mini','Senior Manager',60000,'104')
select *from employees

--Members
create table members
(
Member_ID varchar(10) primary key,
Member_Name varchar(30),
Member_Address varchar(50),
Contact_No varchar(15),
Reg_Date Date 
)
Insert into members(Member_ID,Member_Name,Member_Address,Contact_No,Reg_Date)
values('C111','Sunil','Mumbai','8989898989','2023-01-01'),
('C112','Bobby','Pune','8999898989','2021-11-06'),
('C113','Anil','Goa','8089898989','2013-09-03'),
('C114','Kajal','Chennai','9989898989','2023-07-05')
select*from members
--Books
create table books
(
ISBN varchar(50) primary key,
Book_Title varchar(80),
Category varchar(30),
Rental_Price Decimal(10,2),
Status varchar(10),
Author varchar(30),
Publisher varchar(30)
)
Insert into books(ISBN,Book_Title,Category,Rental_Price,Status,Author,Publisher)
values('978-1-60129-456-2','To Kill a Mocking Bird','Classic',6.00,'Yes','Harper Lee','J.B.Lippincott & Co.'),
('121-1-54312-345-2','Godan','Novel',7.00,'Yes','Munshi Premchand','Amrit'),
('122-1-24312-345-2','The God','Spritual',8.00,'Yes','Brett Lee','Lalita'),
('123-1-34312-345-2','Midnight Children','Novel',5.00,'Yes','Salman Rushdie','Altaf'),
('124-1-44312-345-2','A Suitable Boy','Novel',5.00,'Yes','Vikram Seth','Aman'),
('125-1-54312-345-2','Malgudi Days','Novel',14.00,'Yes','R.K Narayan','Karan'),
('126-1-64312-345-2','Physics','Classic',9.00,'Yes','Chitra Banerjee','Divakurni'),
('127-1-74312-345-2','Art of Living','Novel',15.00,'Yes','Osho','Dayanand')
select *from books


--Issued Status

create table issued_status
(
Issued_ID varchar(10) primary key,
Issued_Member_ID varchar(10),
Issued_Book_Name varchar(80),
Issued_Date date,
Issued_Book_ISBN varchar(50),
Issued_Emp_ID varchar(10) foreign key (Issued_Member_ID) references members(Member_ID),
Foreign key (Issued_Emp_ID) references employees(Emp_ID),
Foreign key (Issued_Book_ISBN) references books(ISBN),
)
Insert into issued_status(Issued_ID,Issued_Member_ID,Issued_Book_Name,Issued_Date,Issued_Book_ISBN,Issued_Emp_ID)
values('AB101','C111','Godan','2023-01-04','121-1-54312-345-2','A11'),
('AB102','C112','The God','2023-01-04','122-1-24312-345-2','A12'),
('AB103','C113','Midnight Children','2023-01-04','123-1-34312-345-2','A13'),
('AB104','C114','The Heart','2023-01-04','122-2-53312-345-2','A14'),
('AB105','C113','The Avengers','2023-01-04','121-1-31312-345-2','A13')
select *from issued_status

--Return Status

create table return_status
(
Return_ID varchar(10) primary key,
Issued_ID varchar(30),
Return_Book_Name varchar(80),
Return_Date date,
Return_Book_ISBN varchar(50),
Foreign key (Return_Book_ISBN) references books(ISBN)
)
Insert into return_status(Return_ID,Issued_ID,Return_Book_Name,Return_Date,Return_Book_ISBN)
values('AB101N','AB101','Godan','2023-01-04','121-1-54312-345-2'),
('AB102N','AB102','The God','2023-01-04','122-1-24312-345-2'),
('AB103N','AB103','Midnight Children','2023-01-04','123-1-34312-345-2'),
('AB104N','AB104','Godan','2023-01-04','121-1-54312-345-2')
select * from return_status
--CRUD Operations
--Add a Book

Insert into books(ISBN,Book_Title,Category,Rental_Price,Status,Author,Publisher)
values('977-1-60129-456-2','Atomic Habits','Classic',6.00,'Yes','Harris David','J.B & Co.')
select *from books

--Update Member Address
Update members set Member_Address='125 West Mangal Bazaar'
where Member_ID='C113'

--Delete Issued Status Record
delete from issued_status where
Issued_ID='AB104'

--Retrive all books issued by Employee
select *from issued_status
where Issued_Emp_ID = 'A11'

--List Members who have issued more than one book
select Issued_Member_ID,
COUNT(*) from issued_status 
group by Issued_Member_ID
Having COUNT(*)>1

--List Available Books
select * from books
where Status = 'Yes'

--Create Table of Books Issued Count
select b.ISBN,b.Book_Title,
COUNT(ist.Issued_Id) As Issued_Count into book_issued_cnt from issued_status As ist 
join books as b on ist.Issued_Book_ISBN=b.ISBN
Group by b.ISBN,b.Book_Title

select*from book_issued_cnt