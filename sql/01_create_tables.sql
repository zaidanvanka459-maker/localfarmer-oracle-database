-- LocalFarmer: schema (DDL) for Oracle SQL / Oracle APEX
-- 9 tables, regex-based key and phone formats, domain email checks, foreign keys, quantity range rule

CREATE TABLE Farmer (
    FarmerID CHAR(5) PRIMARY KEY CHECK (REGEXP_LIKE(FarmerID, '^FR[0-9]{3}$')),
    FarmerName VARCHAR2(50) NOT NULL CHECK (LENGTH(FarmerName) > 3),
    FarmerEmail VARCHAR2(50) NOT NULL CHECK (FarmerEmail LIKE '%@locfarmer.com'),
    FarmerAddress VARCHAR2(255) NOT NULL,
    FarmerPhone VARCHAR2(12) NOT NULL CHECK (REGEXP_LIKE(FarmerPhone, '^08[0-9]{10}$')) 
);

CREATE TABLE Customer (
    CustomerID CHAR(5) PRIMARY KEY CHECK (REGEXP_LIKE(CustomerID, '^CU[0-9]{3}$')),
    CustomerName VARCHAR(50) NOT NULL CHECK (LENGTH(CustomerName) > 3),
    CustomerGender VARCHAR(50) NOT NULL CHECK (CustomerGender IN ('Male', 'Female')),
    CustomerEmail VARCHAR(50) NOT NULL CHECK (CustomerEmail LIKE '%@gmail.com'),
    CustomerAddress VARCHAR(255) NOT NULL,
    CustomerPhone VARCHAR(12) NOT NULL CHECK (REGEXP_LIKE(CustomerPhone, '^08[0-9]{10}$')) 
);

CREATE TABLE Staff (
    StaffID CHAR(5) PRIMARY KEY CHECK (REGEXP_LIKE(StaffID, '^ST[0-9]{3}$')),
    StaffName VARCHAR(50) NOT NULL CHECK (LENGTH(StaffName) > 4),
    StaffGender VARCHAR(50) NOT NULL CHECK (StaffGender IN ('Male', 'Female')),
    StaffEmail VARCHAR(50) NOT NULL CHECK (StaffEmail LIKE '%@locstaff.com'),
    StaffAddress VARCHAR(255) NOT NULL,
    StaffPhone VARCHAR(12) NOT NULL CHECK (REGEXP_LIKE(StaffPhone, '^08[0-9]{10}$'))
);

CREATE TABLE PurchaseTransaction (
    PurchaseTransactionID CHAR(5) PRIMARY KEY CHECK (REGEXP_LIKE(PurchaseTransactionID, '^PU[0-9]{3}$')),
    StaffID CHAR(5) REFERENCES Staff(StaffID),
    FarmerID CHAR(5) REFERENCES Farmer(FarmerID),
    PurchaseDate DATE NOT NULL,
    Status VARCHAR(50) NOT NULL
);

CREATE TABLE SalesTransaction (
    SalesTransactionID CHAR(5) PRIMARY KEY CHECK (REGEXP_LIKE(SalesTransactionID, '^SL[0-9]{3}$')),
    StaffID CHAR(5) REFERENCES Staff(StaffID),
    CustomerID CHAR(5) REFERENCES Customer(CustomerID),
    SalesDate DATE NOT NULL,
    Status VARCHAR(50) NOT NULL
);

CREATE TABLE ProductType (
    ProductTypeID CHAR(5) PRIMARY KEY CHECK (REGEXP_LIKE(ProductTypeID, '^PT[0-9]{3}$')),
    ProductTypeName VARCHAR(50) NOT NULL,
    ProductTypeDescription VARCHAR(255) NOT NULL
);


CREATE TABLE Product (
    ProductID CHAR(5) PRIMARY KEY CHECK (REGEXP_LIKE(ProductID, '^PO[0-9]{3}$')),
    ProductTypeID REFERENCES ProductType(ProductTypeID),
    ProductName VARCHAR(50) NOT NULL CHECK (LENGTH(ProductName) > 3),
    ProductDescription VARCHAR(255) NOT NULL,
    ProductPurchasePrice INT NOT NULL,
    ProductSalesPrice INT NOT NULL,
    ProductStock INT NOT NULL
);

CREATE TABLE DetailPurchaseTransaction (
    PurchaseTransactionID CHAR(5) REFERENCES PurchaseTransaction(PurchaseTransactionID),
    ProductID CHAR(5) REFERENCES Product(ProductID),
    Quantity INT NOT NULL,
    PRIMARY KEY (PurchaseTransactionID, ProductID)
);

CREATE TABLE DetailSalesTransaction (
    SalesTransactionID CHAR(5) REFERENCES SalesTransaction(SalesTransactionID),
    ProductID CHAR(5) REFERENCES Product(ProductID),
    Quantity INT NOT NULL,
    PRIMARY KEY (SalesTransactionID, ProductID)
);

ALTER TABLE DetailPurchaseTransaction
ADD CONSTRAINT chk_quantity_range CHECK (Quantity BETWEEN 40 AND 80);
