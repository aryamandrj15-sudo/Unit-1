-- =====================================
-- NSE / BSE TRADING SYSTEM DATABASE
-- =====================================

CREATE DATABASE IF NOT EXISTS TradingDB;
USE TradingDB;

-- =====================================
-- 1. ACCOUNT TABLE (TRADERS)
-- =====================================
CREATE TABLE ACCOUNT (
    AccountID INT PRIMARY KEY AUTO_INCREMENT,
    TraderName VARCHAR(100),
    Balance DECIMAL(15,2)
);

-- =====================================
-- 2. INSTRUMENT TABLE (STOCKS)
-- =====================================
CREATE TABLE INSTRUMENT (
    InstrumentID INT PRIMARY KEY AUTO_INCREMENT,
    Symbol VARCHAR(20),   -- e.g., RELIANCE, TCS
    CompanyName VARCHAR(100)
);

-- =====================================
-- 3. ORDER TABLE (BUY/SELL ORDERS)
-- =====================================
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    AccountID INT,
    InstrumentID INT,
    OrderType ENUM('BUY','SELL'),
    Quantity INT,
    Price DECIMAL(10,2),
    Status ENUM('OPEN','MATCHED','CANCELLED') DEFAULT 'OPEN',
    OrderTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (AccountID) REFERENCES ACCOUNT(AccountID),
    FOREIGN KEY (InstrumentID) REFERENCES INSTRUMENT(InstrumentID)
);

-- =====================================
-- 4. TRADE TABLE (MATCHED ORDERS)
-- =====================================
CREATE TABLE TRADE (
    TradeID INT PRIMARY KEY AUTO_INCREMENT,
    BuyOrderID INT,
    SellOrderID INT,
    InstrumentID INT,
    Quantity INT,
    Price DECIMAL(10,2),
    TradeTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (BuyOrderID) REFERENCES ORDERS(OrderID),
    FOREIGN KEY (SellOrderID) REFERENCES ORDERS(OrderID),
    FOREIGN KEY (InstrumentID) REFERENCES INSTRUMENT(InstrumentID)
);

-- =====================================
-- 5. SAMPLE DATA
-- =====================================
INSERT INTO ACCOUNT (TraderName, Balance) VALUES
('Aryaman', 1000000),
('Rahul', 1000000);

INSERT INTO INSTRUMENT (Symbol, CompanyName) VALUES
('RELIANCE', 'Reliance Industries'),
('TCS', 'Tata Consultancy Services');

-- =====================================
-- 6. PLACE ORDERS
-- =====================================

-- Buy order
INSERT INTO ORDERS (AccountID, InstrumentID, OrderType, Quantity, Price)
VALUES (1, 1, 'BUY', 10, 2500);

-- Sell order
INSERT INTO ORDERS (AccountID, InstrumentID, OrderType, Quantity, Price)
VALUES (2, 1, 'SELL', 10, 2500);

-- =====================================
-- 7. MATCHING ENGINE (SIMPLIFIED)
-- ACID TRANSACTION DEMO
-- =====================================

START TRANSACTION;

-- Insert trade (match buy + sell)
INSERT INTO TRADE (BuyOrderID, SellOrderID, InstrumentID, Quantity, Price)
VALUES (1, 2, 1, 10, 2500);

-- Update order status
UPDATE ORDERS SET Status = 'MATCHED' WHERE OrderID IN (1,2);

-- Deduct balance from buyer
UPDATE ACCOUNT 
SET Balance = Balance - (10 * 2500)
WHERE AccountID = 1;

-- Add balance to seller
UPDATE ACCOUNT 
SET Balance = Balance + (10 * 2500)
WHERE AccountID = 2;

COMMIT;

-- If any error happens → rollback everything
-- ROLLBACK;

-- =====================================
-- 8. VIEW TRADES
-- =====================================
SELECT * FROM TRADE;

-- =====================================
-- 9. DENORMALIZED SUMMARY (FAST ACCESS)
-- =====================================
CREATE TABLE MARKET_SUMMARY (
    InstrumentID INT,
    LastTradedPrice DECIMAL(10,2),
    TotalVolume INT,
    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO MARKET_SUMMARY VALUES
(1, 2500, 1000, NOW());

SELECT * FROM MARKET_SUMMARY;