
------------------------- Creating Database ----------------------------------------------------

create database projects


use projects;

---------------------------- creating schema ----------------------------------------------------

create schema growth;

----------------------------------------* Table-1 *-----------------------------------------------------

Create table growth.Users
(
User_id int primary key identity(1,1),
Full_Name char(30),
Gender char(10),
Age int,
Marital_Status char(20),
Occupation char(100),
City char(100),
Monthly_Income decimal(10,2)
);

---------------------------------------* Table-2 *---------------------------------------------------------

create table growth.Transactions
(
Transaction_id int primary key identity(1,1),
User_id int,
Transaction_date date,
Transaction_type varchar(20),
Category_id int,
Amount decimal(10,2),
Payment_method varchar(20)
);

---------------------------------------* Table-3 *------------------------------------------------------------

create table growth.Categories
(
Category_id int primary key identity(1,1),
Category_name varchar(30)
);

---------------------------------------* Table-4 *-------------------------------------------------------------

create table growth.Saving_Goals
(
Goal_id int primary key identity(1,1),
User_id int,
Goal_name varchar(30),
Target_Amount decimal(10,2),
Saved_Amount decimal(10,2),
Target_Date date
);

----------------------------------------* Table-5 *-------------------------------------------------------------

create table growth.Investments
(
Investment_id int primary key identity(1,1),
User_id int,
Investment_type varchar(60),
Amount_Invested decimal(10,2),
Investment_Date date,
Risk_Level varchar(20)
);

-----------------------------------------* Table-6 *---------------------------------------------------------------

create table growth.Loans
(
Loan_id int primary key identity(1,1),
User_id int,
Loan_type varchar(30),
Loan_amount decimal(10,2),
Interest_rate decimal(10,2),
Monthly_EMI decimal(10,2),
Loan_status varchar(30)
);

