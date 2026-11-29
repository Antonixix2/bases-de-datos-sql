CREATE TABLE SUPPLIER (
    SupplierIdentifier INT IDENTITY(1,1) PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    ContactEmail VARCHAR(200) NOT NULL,
    City NVARCHAR(20) NOT NULL CHECK (City IN ('Alicante','Elche'))
);

CREATE TABLE PRODUCT (
    ProductIdentifier CHAR(4) PRIMARY KEY CHECK (ProductIdentifier LIKE '[A-Z][A-Z][0-9][0-9]'),
    ProductName NVARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL CHECK (Price >= 0),
    SupplierIdentifier INT NOT NULL
        FOREIGN KEY REFERENCES SUPPLIER(SupplierIdentifier)
);