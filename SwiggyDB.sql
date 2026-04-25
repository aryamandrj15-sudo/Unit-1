-- =====================================
-- SWIGGY DATABASE (3-TIER ARCHITECTURE)
-- =====================================

CREATE DATABASE IF NOT EXISTS SwiggyDB;
USE SwiggyDB;

-- =====================================
-- 1. CUSTOMER TABLE
-- =====================================
CREATE TABLE CUSTOMER (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50)
);

-- =====================================
-- 2. RESTAURANT TABLE
-- =====================================
CREATE TABLE RESTAURANT (
    RestaurantID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    City VARCHAR(50),
    Rating DECIMAL(2,1)
);

-- =====================================
-- 3. MENU ITEMS
-- =====================================
CREATE TABLE MENU_ITEM (
    ItemID INT PRIMARY KEY AUTO_INCREMENT,
    RestaurantID INT,
    ItemName VARCHAR(100),
    Price DECIMAL(10,2),
    Available BOOLEAN DEFAULT TRUE,

    FOREIGN KEY (RestaurantID) REFERENCES RESTAURANT(RestaurantID)
);

-- =====================================
-- 4. ORDERS
-- =====================================
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    RestaurantID INT,
    TotalAmount DECIMAL(10,2),
    Status VARCHAR(20),
    OrderTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (CustomerID) REFERENCES CUSTOMER(CustomerID),
    FOREIGN KEY (RestaurantID) REFERENCES RESTAURANT(RestaurantID)
);

-- =====================================
-- 5. ORDER ITEMS
-- =====================================
CREATE TABLE ORDER_ITEM (
    OrderItemID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ItemID INT,
    Quantity INT,

    FOREIGN KEY (OrderID) REFERENCES ORDERS(OrderID),
    FOREIGN KEY (ItemID) REFERENCES MENU_ITEM(ItemID)
);

-- =====================================
-- 6. DELIVERY PARTNER
-- =====================================
CREATE TABLE DELIVERY_PARTNER (
    PartnerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Phone VARCHAR(15),
    Status VARCHAR(20)
);

-- =====================================
-- 7. DELIVERY TABLE
-- =====================================
CREATE TABLE DELIVERY (
    DeliveryID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    PartnerID INT,
    DeliveryStatus VARCHAR(20),

    FOREIGN KEY (OrderID) REFERENCES ORDERS(OrderID),
    FOREIGN KEY (PartnerID) REFERENCES DELIVERY_PARTNER(PartnerID)
);

-- =====================================
-- 8. PROMOTIONS
-- =====================================
CREATE TABLE PROMOTION (
    PromoID INT PRIMARY KEY AUTO_INCREMENT,
    Code VARCHAR(20),
    Discount DECIMAL(5,2)
);

-- =====================================
-- 9. REVIEWS
-- =====================================
CREATE TABLE REVIEW (
    ReviewID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    RestaurantID INT,
    Rating INT,
    Comment TEXT,

    FOREIGN KEY (CustomerID) REFERENCES CUSTOMER(CustomerID),
    FOREIGN KEY (RestaurantID) REFERENCES RESTAURANT(RestaurantID)
);

-- =====================================
-- SAMPLE DATA
-- =====================================
INSERT INTO CUSTOMER (Name, Phone, City)
VALUES ('Aryaman', '9999999999', 'Mumbai');

INSERT INTO RESTAURANT (Name, City, Rating)
VALUES ('Dominos', 'Mumbai', 4.5),
       ('Burger King', 'Mumbai', 4.2);

INSERT INTO MENU_ITEM (RestaurantID, ItemName, Price)
VALUES (1, 'Pizza', 299),
       (1, 'Garlic Bread', 149),
       (2, 'Burger', 199);

-- =====================================
-- PLACE ORDER
-- =====================================
INSERT INTO ORDERS (CustomerID, RestaurantID, TotalAmount, Status)
VALUES (1, 1, 448, 'PLACED');

INSERT INTO ORDER_ITEM (OrderID, ItemID, Quantity)
VALUES (1, 1, 1),
       (1, 2, 1);

-- =====================================
-- DELIVERY ASSIGNMENT
-- =====================================
INSERT INTO DELIVERY_PARTNER (Name, Phone, Status)
VALUES ('Ravi', '8888888888', 'AVAILABLE');

INSERT INTO DELIVERY (OrderID, PartnerID, DeliveryStatus)
VALUES (1, 1, 'OUT_FOR_DELIVERY');

