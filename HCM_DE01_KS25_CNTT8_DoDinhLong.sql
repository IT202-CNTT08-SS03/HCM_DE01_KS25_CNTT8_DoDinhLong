CREATE DATABASE SalesManagement;
USE SalesManagement;
CREATE TABLE Product (
	ProductID VARCHAR(10) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Brand VARCHAR(100),
    Price DECIMAL(12,2) CHECK (Price >= 0),
    StockQantity INT DEFAULT 0 CHECK (StockQantity >= 0)
    );
  CREATE TABLE Customer (
	CustomerID VARCHAR(10) PRIMARY KEY,
    Fullname VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL ,
    Phone VARCHAR(15),
    Address VARCHAR(255)
    );  
    CREATE TABLE `Order` (
	OrderID VARCHAR(10) PRIMARY KEY,
    OrderDate DATE,
    TotalAmount DECIMAL(12,2),
    CustomerID VARCHAR(10),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
    ); 
     CREATE TABLE Order_Detail (
	OrderID VARCHAR(10),
    ProductID VARCHAR(10),
    Qantity INT,
    PriceAtOrder DECIMAL(12,2),
    PRIMARY KEY (OrderID, ProductID),
    FOREIGN KEY (OrderID) REFERENCES `Order`(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
    ); 
    ALTER TABLE `Order`
    ADD Note TEXT;
    ALTER TABLE Product
    CHANGE Brand NhaSanXuat VARCHAR(100);
    DROP TABLE Order_Detail;
    DROP TABLE `Order`;
    INSERT INTO Product
    VALUE ('A01','Macbook','Apple',25000,10),
          ('A02','Iphone 15','Apple',22000,20),
          ('A03','Samsung S23','Samsung',18000,15),
          ('A04','Samsungdex','Samsung',20000,8),
          ('A05','Asus ROG','Asus',30000,5);
	INSERT INTO Customer
    VALUE ('B01','Nguyen Van A','a@gmail.com','0984547854','HN'),
          ('B02','Nguyen Van B','b@gmail.com','0984547854','ĐN'),
          ('B03','Le Thi C','c@gmail.com','0984547854','HN'),
          ('B04','Hoang Van D','d@gmail.com','0984547854','ĐN'),
          ('B05','Tran Van E','e@gmail.com','0984547854','HCM');
	INSERT INTO `Order`
    VALUE ('DH001','2026-03-10',30000,'B01',NULL),
		  ('DH002','2026-04-10',22000,'B02',NULL),
          ('DH003','2026-05-10',18000,'B03',NULL),
          ('DH004','2026-06-10',25000,'B04',NULL),
          ('DH005','2026-07-10',30000,'B05',NULL);
    INSERT INTO Order_Detail
    VALUE ('DH001','A01',1,25000),
          ('DH002','A02',1,50000),
          ('DH003','A03',1,22000),
          ('DH004','A04',1,1800),
          ('DH005','A05',1,25000);
	UPDATE Prooduct
    SET Price = Price * 1.1
    WHERE NhaSanXuat = 'Apple';
    DELETE FROM Customer
    WHERE Phone IS NULL;
    SELECT *
    FROM Product
    WHERE Price BETWEEN 10000 AND 20000;
    