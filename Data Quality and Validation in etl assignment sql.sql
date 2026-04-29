create database data_quality_and_validation_in_Etl_assignment;
use data_quality_and_validation_in_Etl_assignment;

--Inserting data Sales_Transactions dataset for all questions

create table Sales_Transactions( 
Txn_ID int,
Customer_ID varchar(5),
Customer_Name VARCHAR(100),
Product_Id VARCHAR(10),
Quantity INT,
Txn_Amount INT,
Txn_Date DATE,
City VARCHAR(50));
 
 INSERT INTO Sales_Transactions VALUES
(201,'C101','Rahul Mehta','P11','2','4000','2025-12-01','Mumbai'),
(202,'C102','Anjali Rao','P12','1','1500','2025-12-01','Bengaluru'),
(203,'C101','Rahul Mehta','P11','2','4000','2025-12-01','Mumbai'),
(204,'C103','Suresh Iyer','P13','3','6000','2025-12-02','Chennai'),
(205,'C104','Neha Singh','P14',NULL,'2500','2025-12-02','Delhi'),
(206,'C105','N/A','P15','1',NULL,'2025-12-03','Pune'),
(207,'C106','Amit Verma','P16','1','1800',NULL,'Pune'),
(208,'C101','Rahul Mehta','P11','2','4000','2025-12-01','Mumbai');

--Question 7 : Write an SQL query on  to list all duplicate keys and their counts using the business key (Customer_ID + Product_ID + Txn_Date + Txn_Amount )

SELECT 
    Customer_ID,
    Product_ID,
    Txn_Date,
    Txn_Amount,
    COUNT(*) AS duplicate_count
FROM Sales_Transactions
GROUP BY 
    Customer_ID,
    Product_ID,
    Txn_Date,
    Txn_Amount
HAVING COUNT(*) > 1;

--Creating Customers_Master table for Question 8
--Enforcing Referential Integrity, Identify Sales_Transactions.Customer_ID values that violate referential integrity when joined with 
Customers_Master and write a query to detect such violations?

create table Customers_Master (
Customer_ID varchar(5),
Customer_Name varchar(50),
City varchar(15));

insert into Customers_Master values 
("C101", "Rahul Mehta", "Mumbai"),
("C102" , "Anjali Rao" , "Bengaluru"),
("C103", "Suresh Iyer" , "Chennai"),
("C104" , "Neha Singh" , "Delhi");

SELECT DISTINCT s.Customer_ID
FROM Sales_Transactions s
LEFT JOIN Customers_Master c
ON s.Customer_ID = c.Customer_ID
WHERE c.Customer_ID IS NULL;
