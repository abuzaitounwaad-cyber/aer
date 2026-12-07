USE FoodDeliveryDB;
GO

 
-- 1. Insert Restaurants
USE FoodDeliveryDB;
GO

INSERT INTO dbo.Restaurants
(RestaurantName, Address, Phone)
VALUES
('Pizza House', 'Irbid', '0791111111'),
('Burger King', 'Amman', '0792222222'),
('Chicken House', 'Irbid', '0793333333');
GO

SELECT * FROM dbo.Restaurants;
 

-- 2. Insert Customers

 USE FoodDeliveryDB;
GO

INSERT INTO dbo.Customers
(CustomerName, Email, Phone)
VALUES
('Ahmad Ali', 'ahmad@gmail.com', '0781111111'),
('Sara Mohammad', 'sara@gmail.com', '0782222222'),
('Omar Khaled', 'omar@gmail.com', '0783333333');
GO

SELECT * FROM dbo.Customers;

-- 3. Insert MenuItems
  USE FoodDeliveryDB;
GO
INSERT INTO dbo.MenuItems
(ItemName, Price, RestaurantID)
VALUES
('Margherita Pizza', 8.50, 1),
('Pepperoni Pizza', 10.00, 1),
('Cheese Burger', 6.00, 2),
('Chicken Burger', 7.50, 2),
('Fried Chicken', 9.00, 6);

GO

SELECT * FROM dbo.MenuItems;

 
 
   
-- 4. Insert Orders

  INSERT INTO dbo.Orders
(OrderDate, OrderStatus, CustomerID, RestaurantID)
VALUES
('2026-12-01', 'Delivered', 1, 1),
('2026-12-02', 'Pending', 2, 5),
('2026-12-03', 'Delivered', 3, 6),
('2026-12-04', 'Pending', 4, 1);

GO

SELECT * FROM dbo.Orders;INSERT INTO dbo.Orders
(OrderDate, OrderStatus, CustomerID, RestaurantID)
VALUES
('2026-12-01', 'Delivered', 1, 1),
('2026-12-02', 'Pending', 2, 5),
('2026-12-03', 'Delivered', 3, 6),
('2026-12-04', 'Pending', 4, 1);

GO

SELECT * FROM dbo.Orders;

-- 5. Insert OrderDetails
INSERT INTO OrderDetails
(OrderID, MenuItemID, Quantity, Price)
VALUES
(1, 1, 2, 5.00),
(1, 2, 1, 7.00),
(2, 3, 2, 4.00),
(3, 1, 1, 5.00);
 select*
 from orderDetails;
(OrderID, MenuItemID, Quantity, Price)
VALUES
(1, 1, 2, 8.50),
(1, 2, 1, 10.00),
(2, 3, 2, 6.00),
(3, 4, 1, 7.50),
(4, 5, 2, 9.00);

GO

SELECT * 
FROM OrderDetails;