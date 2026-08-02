CREATE TABLE Salesman(
    salesman_id INT PRIMARY KEY,
    name VARCHAR(50) ,
    city VARCHAR(50),
   commission DECIMAL(4,2)
);

CREATE TABLE Customer(
    customer_id INT PRIMARY KEY,
    cust_name VARCHAR(50),
    city VARCHAR(50),
    grade INT,
    salesman_id INT,
    FOREIGN KEY (salesman_id)   REFERENCES Salesman(salesman_id)
);

CREATE TABLE Orders(
    ord_no INT PRIMARY KEY,
    purch_amt DECIMAL(10,2),
    ord_date DATE,
    customer_id INT,
    salesman_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (salesman_id) REFERENCES Salesman(salesman_id)
);

INSERT INTO Salesman(salesman_id, name, city, commission) VALUES
(5001, 'James Hoog', 'New York', 0.15),
(5002, 'Nail Knite', 'Paris', 0.13),
(5003, 'Pit Alex', 'London', 0.11),
(5004, 'Mc Lyon', 'Paris', 0.14),
(5005, 'Paul Adam', 'Rome', 0.13),
(5006, 'Lauson Hen', 'San Jose', 0.12);

INSERT INTO Customer(customer_id, cust_name, city, grade, salesman_id) VALUES
(3002, 'Nick Rimando', 'New York', 100, 5001),
(3007, 'Orad Davis', 'California', 200, 5002),
(3005, 'Graham Zusi', 'London', 200, 5002),
(3008, 'Julian Green', 'Paris', 300, 5002),
(3004, 'Fabian Jackson', 'Paris', 300, 5005),
(3009, 'Groff Cameron', 'Berlin', 300, 5006);

#-- 1. customers and salesman living in same city
SELECT c.cust_name AS customer_name,
       s.name AS salesman_name,
       c.city
FROM Customer c
JOIN Salesman s ON c.city = s.city;

--- 2 Name of all customers along with the salesman who work for them
SELECT c.cust_name AS customer_name,
       s.name AS salesman_name
FROM Customer c
JOIN Salesman s ON c.salesman_id = s.salesman_id;

---3 Orders by customers not located in the same city as the salesman
SELECT o.ord_no,
        o.purch_amt,
        o.ord_date,
        c.city AS customer_city,
        s.city AS salesman_city
FROM Orders o
JOIN Customer c ON o.customer_id = c.customer_id
JOIN Salesman s ON o.salesman_id = s.salesman_id
WHERE c.city <> s.city;

----4 each order number followed by the name of customer
SELECT o.ord_no,
       c.cust_name AS customer_name
FROM Orders o
JOIN Customer c ON o.customer_id = c.customer_id;

--5 customer and grade number who made an order, with no-null grade and salesman city
SELECT c.cust_name AS customer_name,
       c.grade
FROM Customer c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Salesman s ON c.salesman_id = s.salesman_id
WHERE c.grade IS NOT NULL
  AND s.city IS NOT NULL
ORDER BY c.grade DESC;
       