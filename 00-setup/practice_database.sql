CREATE DATABASE IF NOT EXISTS sql_lab;
USE sql_lab;

CREATE TABLE departments (
  dept_id INT PRIMARY KEY,
  dept_name VARCHAR(50) NOT NULL,
  location VARCHAR(50)
);

CREATE TABLE employees (
  emp_id INT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50),
  dept_id INT,
  manager_id INT,
  salary DECIMAL(10,2),
  hire_date DATE,
  city VARCHAR(50)
);

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(50),
  city VARCHAR(50),
  signup_date DATE
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  amount DECIMAL(10,2),
  status VARCHAR(20)
);

INSERT INTO departments VALUES
(1,'Sales','Kolkata'),(2,'HR','Delhi'),(3,'IT','Bengaluru'),
(4,'Finance','Mumbai'),(5,'Legal','Pune');

INSERT INTO employees VALUES
(101,'Amit','Sharma',1,NULL,95000,'2019-04-01','Kolkata'),
(102,'Priya','Das',1,101,62000,'2021-07-15','Kolkata'),
(103,'Rahul','Verma',3,101,88000,'2020-01-10','Bengaluru'),
(104,'Sneha','Iyer',3,103,72000,'2022-03-05','Bengaluru'),
(105,'Karan','Mehta',2,101,55000,'2018-11-20','Delhi'),
(106,'Neha','Gupta',4,101,78000,'2021-02-28','Mumbai'),
(107,'Arjun','Nair',3,103,69000,'2023-06-12','Chennai'),
(108,'Pooja','Roy',NULL,105,48000,'2023-09-01','Delhi');

INSERT INTO customers VALUES
(1,'Asha','Kolkata','2024-01-10'),(2,'Bilal','Delhi','2024-02-14'),
(3,'Chitra','Mumbai','2024-03-02'),(4,'Dev','Kolkata','2024-03-20'),
(5,'Esha','Pune','2024-04-11');

INSERT INTO orders VALUES
(1,1,'2024-05-01',1200.00,'DELIVERED'),(2,1,'2024-05-09',800.00,'DELIVERED'),
(3,2,'2024-05-10',450.00,'CANCELLED'),(4,3,'2024-06-01',2300.00,'DELIVERED'),
(5,3,'2024-06-15',150.00,'DELIVERED'),(6,4,'2024-06-20',999.00,'PENDING'),
(7,1,'2024-07-04',1750.00,'DELIVERED');
