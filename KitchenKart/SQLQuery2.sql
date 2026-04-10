-- =========================================
-- USERS
-- =========================================
IF OBJECT_ID('Users', 'U') IS NULL
BEGIN
    CREATE TABLE Users (
        UserID INT IDENTITY(1,1) PRIMARY KEY,
        FullName NVARCHAR(100) NOT NULL,
        Email NVARCHAR(100) UNIQUE NOT NULL,
        PasswordHash NVARCHAR(255) NOT NULL,
        Role NVARCHAR(20) DEFAULT 'customer',
        Status NVARCHAR(20) DEFAULT 'Active',
        PhoneNumber NVARCHAR(20) NULL,
        DateOfBirth DATE NULL,
        CreatedAt DATETIME DEFAULT GETDATE()
    );
END
ELSE
BEGIN
    IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='Users' AND COLUMN_NAME='DateOfBirth')
        ALTER TABLE Users ADD DateOfBirth DATE NULL;
END
GO

-- =========================================
-- CATEGORIES
-- =========================================
IF OBJECT_ID('Categories', 'U') IS NULL
CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);
GO

-- =========================================
-- PRODUCTS
-- =========================================
IF OBJECT_ID('Products', 'U') IS NULL
CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryID INT,
    Name NVARCHAR(100),
    Description NVARCHAR(255),
    Price DECIMAL(10,2),
    Stock INT,
    ImageURL NVARCHAR(255),
    CreatedAt DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);
GO

-- =========================================
-- CART
-- =========================================
IF OBJECT_ID('Carts', 'U') IS NULL
CREATE TABLE Carts (
    CartID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT UNIQUE,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);
GO

-- =========================================
-- CART ITEMS
-- =========================================
IF OBJECT_ID('CartItems', 'U') IS NULL
CREATE TABLE CartItems (
    CartItemID INT IDENTITY(1,1) PRIMARY KEY,
    CartID INT,
    ProductID INT,
    Quantity INT DEFAULT 1,

    FOREIGN KEY (CartID) REFERENCES Carts(CartID) ON DELETE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
GO

-- =========================================
-- ORDERS
-- =========================================
IF OBJECT_ID('Orders', 'U') IS NULL
CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT,
    TotalAmount DECIMAL(10,2),
    Status NVARCHAR(50) DEFAULT 'Pending',

    ShippingAddress NVARCHAR(255),
    PaymentMethod NVARCHAR(100),
    PaymentStatus NVARCHAR(50),

    CreatedAt DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);
GO

-- =========================================
-- ORDER ITEMS
-- =========================================
IF OBJECT_ID('OrderItems', 'U') IS NULL
CREATE TABLE OrderItems (
    OrderItemID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    Price DECIMAL(10,2),

    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
GO

-- =========================================
-- ADDRESSES
-- =========================================
IF OBJECT_ID('Addresses', 'U') IS NULL
CREATE TABLE Addresses (
    AddressID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT,
    AddressLabel NVARCHAR(50),
    RecipientName NVARCHAR(100),
    StreetAddress NVARCHAR(255),
    CityRegion NVARCHAR(100),
    PhoneNumber NVARCHAR(20),
    IsDefault BIT DEFAULT 0,

    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);
GO

-- =========================================
-- PAYMENT METHODS
-- =========================================
IF OBJECT_ID('PaymentMethods', 'U') IS NULL
CREATE TABLE PaymentMethods (
    PaymentMethodID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT,
    PaymentType NVARCHAR(50),
    HolderName NVARCHAR(100),
    PaymentIdentifier NVARCHAR(100),
    IsDefault BIT DEFAULT 0,

    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);
GO

-- =========================================
-- REVIEWS
-- =========================================
IF OBJECT_ID('Reviews', 'U') IS NULL
CREATE TABLE Reviews (
    ReviewID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    UserID INT,
    Rating INT,
    Comment NVARCHAR(255),
    CreatedAt DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);
GO

-- =========================================
-- NOTIFICATIONS
-- =========================================
IF OBJECT_ID('Notifications', 'U') IS NULL
CREATE TABLE Notifications (
    NotificationID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT,
    Title NVARCHAR(150),
    Message NVARCHAR(255),
    Type NVARCHAR(50),
    IsRead BIT DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);
GO

-- =========================================
-- PASSWORD RESET (FIXED FOR TOKEN LINK)
-- =========================================
IF OBJECT_ID('PasswordResets', 'U') IS NULL
BEGIN
    CREATE TABLE PasswordResets (
        ResetID INT IDENTITY(1,1) PRIMARY KEY,
        UserID INT NOT NULL,
        ResetCode NVARCHAR(150) NOT NULL, -- IMPORTANT FIX
        ExpiryDate DATETIME NOT NULL,
        IsUsed BIT DEFAULT 0,
        CreatedAt DATETIME DEFAULT GETDATE(),

        FOREIGN KEY (UserID) REFERENCES Users(UserID)
    );
END
ELSE
BEGIN
    ALTER TABLE PasswordResets
    ALTER COLUMN ResetCode NVARCHAR(150) NOT NULL;
END
GO

-- =========================================
-- INDEXES (PERFORMANCE)
-- =========================================
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name='idx_users_email')
CREATE INDEX idx_users_email ON Users(Email);

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name='idx_orders_user')
CREATE INDEX idx_orders_user ON Orders(UserID);

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name='idx_products_category')
CREATE INDEX idx_products_category ON Products(CategoryID);

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name='idx_notifications_user')
CREATE INDEX idx_notifications_user ON Notifications(UserID);

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name='idx_password_token')
CREATE INDEX idx_password_token ON PasswordResets(ResetCode);
GO