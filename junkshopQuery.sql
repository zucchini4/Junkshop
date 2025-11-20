CREATE DATABASE LMD_JunkShopDBB;
use LMD_JunkShopDBB

CREATE TABLE users (
	userID int Identity (1,1) Primary key,
	email varchar (100) not null,
	userName varchar (50) not null,
	passwordHash nvarchar (50) not null,
    Role NVARCHAR(50) NOT NULL CHECK(Role IN ('Admin','Cashier','InventoryManager')),
	createdAt DATETIME DEFAULT GETDATE()
);

INSERT INTO users (userName, passwordHash, Role)
VALUES			  ('admin', '123', 'Admin');

SELECT * From users

CREATE TABLE scraps (
    scrapID INT IDENTITY(1,1) PRIMARY KEY,
    scrapType NVARCHAR(50) NOT NULL,		--Copper, Metal, Glass
    grade NVARCHAR(10) NOT NULL,			--A, B, C
    unitPrice DECIMAL(10,2) NOT NULL, 
    createdAt DATETIME DEFAULT GETDATE()
);

CREATE TABLE Transactions (
    transactionID INT IDENTITY(1,1) PRIMARY KEY,
    userID INT NOT NULL,
    transactionType NVARCHAR(10) NOT NULL CHECK(transactionType IN ('Buy','Sell')),
    totalAmount DECIMAL(10,2) NOT NULL,
    transactionDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (userID) REFERENCES users(userID)
);

CREATE TABLE TransactionDetails (
    detailID INT IDENTITY(1,1) PRIMARY KEY,
    transactionID INT NOT NULL,
    scrapID INT NOT NULL,
    weight DECIMAL(10,2) NOT NULL,
    unitPrice DECIMAL(10,2) NOT NULL,
    subtotal AS (weight * unitPrice) PERSISTED,
    FOREIGN KEY (transactionID) REFERENCES Transactions(transactionID),
    FOREIGN KEY (scrapID) REFERENCES scraps(scrapID)
);

CREATE TABLE FinancialReports (
    reportID INT IDENTITY(1,1) PRIMARY KEY,
    reportDate DATE NOT NULL,
    totalIncome DECIMAL(12,2) NOT NULL,
    totalExpenses DECIMAL(12,2) NOT NULL,
    netProfit AS (totalIncome - totalExpenses) PERSISTED
);

CREATE TABLE Customers (
    customerID INT IDENTITY(1,1) PRIMARY KEY,
    fullName NVARCHAR(100) NOT NULL,
    contactNumber NVARCHAR(20),
    address NVARCHAR(255)
);

CREATE TABLE CustomerTransactions (
    customerTransactionID INT IDENTITY(1,1) PRIMARY KEY,
    customerID INT NOT NULL,
    transactionID INT NOT NULL,
    FOREIGN KEY (customerID) REFERENCES customers(customerID),
    FOREIGN KEY (transactionID) REFERENCES transactions(transactionID)
);

select * from InventoryLogs
CREATE TABLE InventoryLogs (
    logID INT IDENTITY(1,1) PRIMARY KEY,
    scrapID INT NOT NULL,
    changeQty DECIMAL(10,2) NOT NULL,
    actionType NVARCHAR(20) NOT NULL CHECK(actionType IN ('Add','Sale','Adjustment')),
    userID INT NOT NULL,
    logDate DATETIME DEFAULT GETDATE(),
    remarks NVARCHAR(255),
    FOREIGN KEY (scrapID) REFERENCES scraps(scrapID),
    FOREIGN KEY (userID) REFERENCES users(userID)
);
select * from inventory
CREATE TABLE inventory (
    inventoryID INT IDENTITY(1,1) PRIMARY KEY,
    scrapID INT NOT NULL,
    quantity DECIMAL(10,2) NOT NULL,
    lastUpdated DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (scrapID) REFERENCES scraps(scrapID)
);

CREATE TABLE Expenses (
    expenseID INT IDENTITY(1,1) PRIMARY KEY,
    expenseName NVARCHAR(100) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    expenseDate DATETIME DEFAULT GETDATE(),
    userID INT NOT NULL,
    FOREIGN KEY (userID) REFERENCES users(userID)
);

select * from UserSessions

delete from UserSessions
where userID = 9
CREATE TABLE UserSessions (
    sessionID INT IDENTITY(1,1) PRIMARY KEY,
    userID INT NOT NULL,
    loginTime DATETIME DEFAULT GETDATE(),
    logoutTime DATETIME NULL,
    isActive BIT DEFAULT 1,
    FOREIGN KEY (userID) REFERENCES Users(userID)
);


use LMD_JunkShopDBB;