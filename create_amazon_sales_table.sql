
CREATE TABLE amazon_sales (
    OrderID         VARCHAR(50),
    OrderDate       DATE,
    CustomerID      VARCHAR(50),
    CustomerName    VARCHAR(100),
    ProductID       VARCHAR(50),
    ProductName     VARCHAR(200),
    Category        VARCHAR(100),
    Brand           VARCHAR(100),
    Quantity        INT,
    UnitPrice       DECIMAL(10,2),
    Discount        DECIMAL(10,2),
    Tax             DECIMAL(10,2),
    ShippingCost    DECIMAL(10,2),
    TotalAmount     DECIMAL(12,2),
    PaymentMethod   VARCHAR(50),
    OrderStatus     VARCHAR(30),
    City            VARCHAR(100),
    State           VARCHAR(100),
    Country         VARCHAR(100),
    SellerID        VARCHAR(50)
);
