-- Question 1
-- Showing the total payment amount for each payment date
SELECT paymentDate, SUM(amount) AS totalAmount
FROM payments
GROUP BY paymentDate
ORDER BY paymentDate DESC
LIMIT 5;


-- Question 2
-- Finding the average credit limit of each customer
SELECT customerName, country, AVG(creditLimit) AS averageCreditLimit
FROM customers
GROUP BY customerName, country;


-- Question 3
-- Finding the total price of products ordered
SELECT productCode, quantityOrdered, SUM(priceEach * quantityOrdered) AS totalPrice
FROM orderdetails
GROUP BY productCode, quantityOrdered;


-- Question 4
-- Finding the highest payment amount for each check number
SELECT checkNumber, MAX(amount) AS highestAmount
FROM payments
GROUP BY checkNumber;
