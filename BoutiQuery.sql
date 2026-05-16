CREATE DATABASE BoutiQueryy;
USE BoutiQueryy;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    dob DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE Brands (
    brand_id INT PRIMARY KEY AUTO_INCREMENT,
    brand_name VARCHAR(50) NOT NULL
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(50),
    size VARCHAR(10),
    color VARCHAR(20),
    price DECIMAL(10,2),
    stock INT CHECK (stock >= 0),
    brand_id INT,
    
    FOREIGN KEY (brand_id) REFERENCES Brands(brand_id)
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20) DEFAULT 'Pending',

    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),

    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
CREATE TABLE Birthday_Offers (
    offer_id INT PRIMARY KEY AUTO_INCREMENT,
    offer_name VARCHAR(100),
    discount_percent INT,
    valid_days INT,
    coupon_code VARCHAR(20)
);
INSERT INTO Birthday_Offers (offer_name, discount_percent, valid_days, coupon_code)
VALUES ('Birthday Special 20% OFF', 20, 7, 'BDAY20');
CREATE TABLE Customer_Offers (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    offer_id INT,
    issue_date DATE,

    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (offer_id) REFERENCES Birthday_Offers(offer_id)
);
SELECT customer_id, name, email
FROM Customers
WHERE MONTH(dob) = MONTH(CURDATE())
AND DAY(dob) = DAY(CURDATE());
INSERT INTO Customer_Offers (customer_id, offer_id, issue_date)
SELECT customer_id, 1, CURDATE()
FROM Customers
WHERE MONTH(dob) = MONTH(CURDATE())
AND DAY(dob) = DAY(CURDATE());
SELECT 
b.brand_name,
SUM(p.price * oi.quantity) AS total_sales
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
JOIN Brands b ON p.brand_id = b.brand_id
GROUP BY b.brand_name;


