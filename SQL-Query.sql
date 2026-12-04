CREATE DATABASE SALES_DASHBOARD;
USE SALES_DASHBOARD;

CREATE TABLE CUSTOMERS(
Customer_ID INT PRIMARY KEY,
Customer_Name VARCHAR(100) NOT NULL,
Gender VARCHAR(10),
City VARCHAR(50),
State VARCHAR(50),
Region VARCHAR(50));

CREATE TABLE Products (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Cost_Price DECIMAL(10,2)
); 

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Order_Date DATE,
    Payment_Method VARCHAR(30),
    Order_Status VARCHAR(20),
    
    FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID)
);

CREATE TABLE Order_Details (
    Order_Detail_ID INT PRIMARY KEY,
    Order_ID INT,
    Product_ID INT,
    Quantity INT,

    FOREIGN KEY (Order_ID)
        REFERENCES Orders(Order_ID),

    FOREIGN KEY (Product_ID)
        REFERENCES Products(Product_ID)
);

INSERT INTO Customers
(Customer_ID, Customer_Name, Gender, City, State, Region)
VALUES
(1, 'Arun Kumar', 'Male', 'Chennai', 'Tamil Nadu', 'South'),
(2, 'Priya Sharma', 'Female', 'Bengaluru', 'Karnataka', 'South'),
(3, 'Rahul Verma', 'Male', 'Mumbai', 'Maharashtra', 'West'),
(4, 'Sneha Patel', 'Female', 'Ahmedabad', 'Gujarat', 'West'),
(5, 'Karthik Raj', 'Male', 'Hyderabad', 'Telangana', 'South'),
(6, 'Ananya Singh', 'Female', 'Delhi', 'Delhi', 'North'),
(7, 'Vikram Mehta', 'Male', 'Jaipur', 'Rajasthan', 'North'),
(8, 'Divya Iyer', 'Female', 'Coimbatore', 'Tamil Nadu', 'South'),
(9, 'Rohan Gupta', 'Male', 'Kolkata', 'West Bengal', 'East'),
(10, 'Meera Nair', 'Female', 'Kochi', 'Kerala', 'South'),
(11, 'Aditya Rao', 'Male', 'Pune', 'Maharashtra', 'West'),
(12, 'Kavya Reddy', 'Female', 'Vijayawada', 'Andhra Pradesh', 'South'),
(13, 'Sanjay Das', 'Male', 'Bhubaneswar', 'Odisha', 'East'),
(14, 'Neha Kapoor', 'Female', 'Lucknow', 'Uttar Pradesh', 'North'),
(15, 'Manoj Shah', 'Male', 'Surat', 'Gujarat', 'West'),
(16, 'Ishita Bose', 'Female', 'Kolkata', 'West Bengal', 'East'),
(17, 'Arjun Menon', 'Male', 'Chennai', 'Tamil Nadu', 'South'),
(18, 'Pooja Verma', 'Female', 'Delhi', 'Delhi', 'North'),
(19, 'Naveen Kumar', 'Male', 'Patna', 'Bihar', 'East'),
(20, 'Lakshmi Devi', 'Female', 'Madurai', 'Tamil Nadu', 'South'),
(21, 'Rakesh Yadav', 'Male', 'Kanpur', 'Uttar Pradesh', 'North'),
(22, 'Aishwarya Rao', 'Female', 'Mysuru', 'Karnataka', 'South'),
(23, 'Deepak Joshi', 'Male', 'Dehradun', 'Uttarakhand', 'North'),
(24, 'Nandini Roy', 'Female', 'Kolkata', 'West Bengal', 'East'),
(25, 'Suresh Babu', 'Male', 'Thiruvananthapuram', 'Kerala', 'South'),
(26, 'Riya Malhotra', 'Female', 'Chandigarh', 'Chandigarh', 'North'),
(27, 'Abhishek Jain', 'Male', 'Indore', 'Madhya Pradesh', 'West'),
(28, 'Shruti Desai', 'Female', 'Vadodara', 'Gujarat', 'West'),
(29, 'Mohammed Imran', 'Male', 'Hyderabad', 'Telangana', 'South'),
(30, 'Swathi Krishnan', 'Female', 'Salem', 'Tamil Nadu', 'South'),
(31, 'Harish Pandey', 'Male', 'Varanasi', 'Uttar Pradesh', 'North'),
(32, 'Shreya Agarwal', 'Female', 'Noida', 'Uttar Pradesh', 'North'),
(33, 'Gaurav Sinha', 'Male', 'Ranchi', 'Jharkhand', 'East'),
(34, 'Tanvi Kulkarni', 'Female', 'Nagpur', 'Maharashtra', 'West'),
(35, 'Ajay Prasad', 'Male', 'Gaya', 'Bihar', 'East'),
(36, 'Madhuri Rao', 'Female', 'Visakhapatnam', 'Andhra Pradesh', 'South'),
(37, 'Vishal Thakur', 'Male', 'Shimla', 'Himachal Pradesh', 'North'),
(38, 'Komal Arora', 'Female', 'Amritsar', 'Punjab', 'North'),
(39, 'Siddharth Roy', 'Male', 'Guwahati', 'Assam', 'East'),
(40, 'Pallavi Sen', 'Female', 'Siliguri', 'West Bengal', 'East'),
(41, 'Nikhil Shetty', 'Male', 'Mangaluru', 'Karnataka', 'South'),
(42, 'Bhavana Nair', 'Female', 'Kochi', 'Kerala', 'South'),
(43, 'Tarun Choudhary', 'Male', 'Jodhpur', 'Rajasthan', 'North'),
(44, 'Anjali Mishra', 'Female', 'Prayagraj', 'Uttar Pradesh', 'North'),
(45, 'Ravi Teja', 'Male', 'Warangal', 'Telangana', 'South'),
(46, 'Pavithra Kumar', 'Female', 'Tiruchirappalli', 'Tamil Nadu', 'South'),
(47, 'Yash Patel', 'Male', 'Rajkot', 'Gujarat', 'West'),
(48, 'Simran Kaur', 'Female', 'Ludhiana', 'Punjab', 'North'),
(49, 'Aman Khan', 'Male', 'Srinagar', 'Jammu and Kashmir', 'North'),
(50, 'Keerthi Reddy', 'Female', 'Tirupati', 'Andhra Pradesh', 'South');

SELECT * FROM CUSTOMERS;
INSERT INTO Products
(Product_ID, Product_Name, Category, Price, Cost_Price)
VALUES
(1, 'Laptop Pro 14', 'Electronics', 75000.00, 58000.00),
(2, 'Laptop Air 13', 'Electronics', 62000.00, 47000.00),
(3, 'Smartphone X', 'Electronics', 45000.00, 32000.00),
(4, 'Smartphone Y', 'Electronics', 28000.00, 19500.00),
(5, 'Tablet Pro', 'Electronics', 35000.00, 25000.00),
(6, 'Wireless Headphones', 'Accessories', 4500.00, 2800.00),
(7, 'Bluetooth Speaker', 'Accessories', 3500.00, 2100.00),
(8, 'Wireless Mouse', 'Accessories', 1500.00, 850.00),
(9, 'Mechanical Keyboard', 'Accessories', 4200.00, 2600.00),
(10, 'USB-C Hub', 'Accessories', 2200.00, 1300.00),
(11, 'Office Chair', 'Furniture', 12000.00, 8000.00),
(12, 'Study Table', 'Furniture', 9500.00, 6200.00),
(13, 'Bookshelf', 'Furniture', 7000.00, 4500.00),
(14, 'Standing Desk', 'Furniture', 18000.00, 12500.00),
(15, 'Running Shoes', 'Footwear', 5500.00, 3200.00),
(16, 'Casual Sneakers', 'Footwear', 4200.00, 2500.00),
(17, 'Sports Sandals', 'Footwear', 2800.00, 1600.00),
(18, 'Backpack', 'Fashion', 2500.00, 1400.00),
(19, 'Smart Watch', 'Wearables', 8500.00, 5600.00),
(20, 'Travel Bag', 'Fashion', 4500.00, 2700.00);

INSERT INTO Orders
(Order_ID, Customer_ID, Order_Date, Payment_Method, Order_Status)
VALUES
(1001, 1, '2026-01-05', 'UPI', 'Completed'),
(1002, 2, '2026-01-07', 'Credit Card', 'Completed'),
(1003, 3, '2026-01-12', 'Debit Card', 'Completed'),
(1004, 4, '2026-01-18', 'UPI', 'Completed'),
(1005, 5, '2026-01-22', 'Cash', 'Completed'),
(1006, 6, '2026-01-25', 'Credit Card', 'Completed'),
(1007, 7, '2026-01-28', 'Net Banking', 'Completed'),
(1008, 8, '2026-01-30', 'UPI', 'Completed'),
(1009, 9, '2026-02-03', 'Debit Card', 'Completed'),
(1010, 10, '2026-02-06', 'UPI', 'Completed'),
(1011, 11, '2026-02-10', 'Credit Card', 'Completed'),
(1012, 12, '2026-02-14', 'Cash', 'Completed'),
(1013, 13, '2026-02-18', 'UPI', 'Completed'),
(1014, 14, '2026-02-21', 'Debit Card', 'Completed'),
(1015, 15, '2026-02-25', 'Net Banking', 'Completed'),
(1016, 16, '2026-02-27', 'UPI', 'Completed'),
(1017, 17, '2026-03-02', 'Credit Card', 'Completed'),
(1018, 18, '2026-03-05', 'UPI', 'Completed'),
(1019, 19, '2026-03-09', 'Debit Card', 'Completed'),
(1020, 20, '2026-03-12', 'Cash', 'Completed'),
(1021, 21, '2026-03-15', 'UPI', 'Completed'),
(1022, 22, '2026-03-18', 'Credit Card', 'Completed'),
(1023, 23, '2026-03-21', 'Net Banking', 'Completed'),
(1024, 24, '2026-03-24', 'UPI', 'Completed'),
(1025, 25, '2026-03-27', 'Debit Card', 'Completed'),
(1026, 26, '2026-04-01', 'UPI', 'Completed'),
(1027, 27, '2026-04-04', 'Credit Card', 'Completed'),
(1028, 28, '2026-04-07', 'Cash', 'Completed'),
(1029, 29, '2026-04-10', 'UPI', 'Completed'),
(1030, 30, '2026-04-13', 'Debit Card', 'Completed'),
(1031, 31, '2026-04-16', 'Credit Card', 'Completed'),
(1032, 32, '2026-04-19', 'UPI', 'Completed'),
(1033, 33, '2026-04-22', 'Net Banking', 'Completed'),
(1034, 34, '2026-04-25', 'Debit Card', 'Completed'),
(1035, 35, '2026-04-28', 'UPI', 'Completed'),
(1036, 36, '2026-05-02', 'Credit Card', 'Completed'),
(1037, 37, '2026-05-05', 'UPI', 'Completed'),
(1038, 38, '2026-05-08', 'Cash', 'Completed'),
(1039, 39, '2026-05-11', 'Debit Card', 'Completed'),
(1040, 40, '2026-05-14', 'UPI', 'Completed'),
(1041, 41, '2026-05-17', 'Credit Card', 'Completed'),
(1042, 42, '2026-05-20', 'Net Banking', 'Completed'),
(1043, 43, '2026-05-23', 'UPI', 'Completed'),
(1044, 44, '2026-05-26', 'Debit Card', 'Completed'),
(1045, 45, '2026-05-29', 'UPI', 'Completed'),
(1046, 46, '2026-06-01', 'Credit Card', 'Completed'),
(1047, 47, '2026-06-04', 'UPI', 'Completed'),
(1048, 48, '2026-06-07', 'Cash', 'Completed'),
(1049, 49, '2026-06-10', 'Debit Card', 'Completed'),
(1050, 50, '2026-06-13', 'UPI', 'Completed'),
(1051, 1, '2026-06-16', 'Credit Card', 'Completed'),
(1052, 2, '2026-06-19', 'UPI', 'Completed'),
(1053, 3, '2026-06-22', 'Net Banking', 'Completed'),
(1054, 4, '2026-06-25', 'Debit Card', 'Completed'),
(1055, 5, '2026-06-28', 'UPI', 'Completed'),
(1056, 6, '2026-07-02', 'Credit Card', 'Completed'),
(1057, 7, '2026-07-05', 'UPI', 'Completed'),
(1058, 8, '2026-07-08', 'Cash', 'Completed'),
(1059, 9, '2026-07-11', 'Debit Card', 'Completed'),
(1060, 10, '2026-07-14', 'UPI', 'Completed'),
(1061, 11, '2026-07-17', 'Credit Card', 'Completed'),
(1062, 12, '2026-07-20', 'UPI', 'Completed'),
(1063, 13, '2026-07-23', 'Net Banking', 'Completed'),
(1064, 14, '2026-07-26', 'Debit Card', 'Completed'),
(1065, 15, '2026-07-29', 'UPI', 'Completed'),
(1066, 16, '2026-08-01', 'Credit Card', 'Completed'),
(1067, 17, '2026-08-03', 'UPI', 'Completed'),
(1068, 18, '2026-08-05', 'Cash', 'Completed'),
(1069, 19, '2026-08-07', 'Debit Card', 'Completed'),
(1070, 20, '2026-08-09', 'UPI', 'Completed'),
(1071, 21, '2026-08-11', 'Credit Card', 'Completed'),
(1072, 22, '2026-08-13', 'UPI', 'Completed'),
(1073, 23, '2026-08-15', 'Net Banking', 'Completed'),
(1074, 24, '2026-08-17', 'Debit Card', 'Completed'),
(1075, 25, '2026-08-19', 'UPI', 'Completed'),
(1076, 26, '2026-08-20', 'Credit Card', 'Completed'),
(1077, 27, '2026-08-21', 'UPI', 'Completed'),
(1078, 28, '2026-08-22', 'Cash', 'Completed'),
(1079, 29, '2026-08-23', 'Debit Card', 'Completed'),
(1080, 30, '2026-08-24', 'UPI', 'Completed'),
(1081, 31, '2026-01-15', 'Credit Card', 'Cancelled'),
(1082, 32, '2026-02-12', 'UPI', 'Cancelled'),
(1083, 33, '2026-03-17', 'Debit Card', 'Cancelled'),
(1084, 34, '2026-04-14', 'Cash', 'Cancelled'),
(1085, 35, '2026-05-18', 'UPI', 'Cancelled'),
(1086, 36, '2026-06-15', 'Credit Card', 'Cancelled'),
(1087, 37, '2026-07-12', 'Debit Card', 'Cancelled'),
(1088, 38, '2026-07-25', 'UPI', 'Cancelled'),
(1089, 39, '2026-08-10', 'Net Banking', 'Cancelled'),
(1090, 40, '2026-08-18', 'UPI', 'Cancelled'),
(1091, 41, '2026-01-20', 'Credit Card', 'Completed'),
(1092, 42, '2026-02-20', 'UPI', 'Completed'),
(1093, 43, '2026-03-20', 'Debit Card', 'Completed'),
(1094, 44, '2026-04-20', 'UPI', 'Completed'),
(1095, 45, '2026-05-20', 'Credit Card', 'Completed'),
(1096, 46, '2026-06-20', 'UPI', 'Completed'),
(1097, 47, '2026-07-20', 'Cash', 'Completed'),
(1098, 48, '2026-08-20', 'Debit Card', 'Completed'),
(1099, 49, '2026-08-21', 'UPI', 'Completed'),
(1100, 50, '2026-08-22', 'Credit Card', 'Completed');

INSERT INTO Order_Details
(Order_Detail_ID, Order_ID, Product_ID, Quantity)
VALUES
(1,1001,1,1),
(2,1001,8,2),
(3,1002,3,1),
(4,1002,6,2),
(5,1003,11,1),
(6,1003,15,2),
(7,1004,4,2),
(8,1004,9,1),
(9,1005,2,1),
(10,1005,18,3),
(11,1006,5,2),
(12,1006,10,1),
(13,1007,19,1),
(14,1007,7,2),
(15,1008,12,1),
(16,1008,20,2),
(17,1009,1,1),
(18,1009,6,3),
(19,1010,3,2),
(20,1010,8,2),
(21,1011,14,1),
(22,1011,9,2),
(23,1012,15,2),
(24,1012,18,1),
(25,1013,4,1),
(26,1013,7,3),
(27,1014,5,1),
(28,1014,10,2),
(29,1015,2,2),
(30,1015,19,1),
(31,1016,11,1),
(32,1016,16,2),
(33,1017,1,1),
(34,1017,20,2),
(35,1018,3,1),
(36,1018,6,2),
(37,1019,13,1),
(38,1019,17,2),
(39,1020,4,2),
(40,1020,8,3),
(41,1021,5,1),
(42,1021,9,2),
(43,1022,19,1),
(44,1022,15,2),
(45,1023,12,1),
(46,1023,18,2),
(47,1024,2,1),
(48,1024,10,3),
(49,1025,14,1),
(50,1025,7,2),
(51,1026,1,2),
(52,1026,6,1),
(53,1027,3,1),
(54,1027,9,2),
(55,1028,11,1),
(56,1028,20,2),
(57,1029,4,2),
(58,1029,8,2),
(59,1030,5,1),
(60,1030,15,3),
(61,1031,2,1),
(62,1031,19,2),
(63,1032,13,1),
(64,1032,10,2),
(65,1033,1,1),
(66,1033,7,2),
(67,1034,14,1),
(68,1034,18,3),
(69,1035,3,2),
(70,1035,6,1),
(71,1036,12,1),
(72,1036,16,2),
(73,1037,4,1),
(74,1037,9,2),
(75,1038,5,2),
(76,1038,20,1),
(77,1039,2,1),
(78,1039,15,2),
(79,1040,19,1),
(80,1040,8,3),
(81,1041,11,1),
(82,1041,10,2),
(83,1042,1,1),
(84,1042,6,2),
(85,1043,3,1),
(86,1043,18,2),
(87,1044,13,1),
(88,1044,7,2),
(89,1045,14,1),
(90,1045,9,2),
(91,1046,4,2),
(92,1046,16,1),
(93,1047,5,1),
(94,1047,20,2),
(95,1048,2,2),
(96,1048,8,1),
(97,1049,19,1),
(98,1049,15,2),
(99,1050,12,1),
(100,1050,6,3);

INSERT INTO Order_Details
(Order_Detail_ID, Order_ID, Product_ID, Quantity)
VALUES
(101,1051,1,1),
(102,1051,8,2),
(103,1052,3,2),
(104,1052,6,1),
(105,1053,11,1),
(106,1053,15,2),
(107,1054,4,1),
(108,1054,9,3),
(109,1055,2,1),
(110,1055,18,2),
(111,1056,5,1),
(112,1056,10,2),
(113,1057,19,1),
(114,1057,7,2),
(115,1058,12,1),
(116,1058,20,2),
(117,1059,1,2),
(118,1059,6,1),
(119,1060,3,1),
(120,1060,8,3),
(121,1061,14,1),
(122,1061,9,2),
(123,1062,15,1),
(124,1062,18,2),
(125,1063,4,2),
(126,1063,7,1),
(127,1064,5,1),
(128,1064,10,3),
(129,1065,2,2),
(130,1065,19,1),
(131,1066,11,1),
(132,1066,16,2),
(133,1067,1,1),
(134,1067,20,2),
(135,1068,3,2),
(136,1068,6,1),
(137,1069,13,1),
(138,1069,17,2),
(139,1070,4,1),
(140,1070,8,3),
(141,1071,5,2),
(142,1071,9,1),
(143,1072,19,1),
(144,1072,15,2),
(145,1073,12,1),
(146,1073,18,2),
(147,1074,2,1),
(148,1074,10,2),
(149,1075,14,1),
(150,1075,7,3),
(151,1076,1,1),
(152,1076,6,2),
(153,1077,3,1),
(154,1077,9,2),
(155,1078,11,1),
(156,1078,20,2),
(157,1079,4,2),
(158,1079,8,1),
(159,1080,5,1),
(160,1080,15,2),
(161,1081,2,1),
(162,1081,19,2),
(163,1082,13,1),
(164,1082,10,2),
(165,1083,1,1),
(166,1083,7,2),
(167,1084,14,1),
(168,1084,18,2),
(169,1085,3,1),
(170,1085,6,2),
(171,1086,12,1),
(172,1086,16,2),
(173,1087,4,2),
(174,1087,9,1),
(175,1088,5,1),
(176,1088,20,2),
(177,1089,2,1),
(178,1089,8,3),
(179,1090,19,1),
(180,1090,15,2),
(181,1091,11,1),
(182,1091,10,2),
(183,1092,1,1),
(184,1092,6,2),
(185,1093,3,1),
(186,1093,18,2),
(187,1094,13,1),
(188,1094,7,2),
(189,1095,14,1),
(190,1095,9,2),
(191,1096,4,2),
(192,1096,16,1),
(193,1097,5,1),
(194,1097,20,2),
(195,1098,2,2),
(196,1098,8,1),
(197,1099,19,1),
(198,1099,15,2),
(199,1100,12,1),
(200,1100,6,3);

-- SALES PERFORMANCE ANALYSIS
-- Total Revenue 
SELECT SUM((PRODUCTS.PRICE)*(ORDER_DETAILS.QUANTITY)) AS TOTAL_REVENUE
FROM PRODUCTS JOIN ORDER_DETAILS
ON PRODUCTS.PRODUCT_ID = ORDER_DETAILS.PRODUCT_ID
JOIN ORDERS ON ORDER_DETAILS.ORDER_ID= ORDERS.ORDER_ID 
WHERE ORDERS.Order_Status = 'Completed';

-- Total Orders 
SELECT COUNT(*) TOTAL_ORDERS FROM ORDERS WHERE ORDER_STATUS="COMPLETED";

-- Total Quantity Sold 
SELECT SUM(ORDER_DETAILS.QUANTITY) TOT_QNT 
FROM ORDER_DETAILS JOIN ORDERS 
ON ORDER_DETAILS.ORDER_ID= ORDERS.ORDER_ID 
WHERE ORDERS.ORDER_STATUS="COMPLETED";

-- Total Profit 
SELECT SUM((PRODUCTS.PRICE-PRODUCTS.COST_PRICE)* ORDER_DETAILS.QUANTITY) TOT_PROFIT 
FROM PRODUCTS JOIN ORDER_DETAILS 
ON PRODUCTS.Product_ID = ORDER_DETAILS.Product_ID
JOIN Orders
ON ORDER_DETAILS.Order_ID = ORDERS.Order_ID
WHERE ORDERS.Order_Status = 'Completed';

-- Average Order Value 
SELECT SUM(PRODUCTS.Price * ORDER_DETAILS.Quantity) / COUNT(DISTINCT ORDERS.Order_ID) AS Average_Order_Value
FROM Products JOIN Order_Details 
ON PRODUCTS.Product_ID = Order_Details.Product_ID
JOIN Orders
ON Order_Details.Order_ID = ORDERS.Order_ID
WHERE ORDERS.Order_Status = 'Completed';

-- Profit Margin 
SELECT (SUM((PRODUCTS.Price - PRODUCTS.Cost_Price) * ORDER_DETAILS.Quantity) 
/ SUM(PRODUCTS.Price * ORDER_DETAILS.Quantity)) * 100 AS Profit_Margin
FROM Products JOIN Order_Details
ON PRODUCTS.Product_ID = Order_Details.Product_ID
JOIN Orders
ON Order_Details.Order_ID = Orders.Order_ID
WHERE ORDERS.Order_Status = 'Completed';

-- Product Analysis
-- Sales by Product 
SELECT DISTINCT(PRODUCTS.PRODUCT_NAME), SUM(ORDER_DETAILS.QUANTITY) AS QNTY, SUM(PRODUCTS.PRICE * ORDER_DETAILS.QUANTITY)
AS TOT_PRICE FROM PRODUCTS JOIN ORDER_DETAILS 
ON PRODUCTS.PRODUCT_ID = ORDER_DETAILS.PRODUCT_ID 
JOIN Orders
ON Order_Details.Order_ID = Orders.Order_ID
WHERE ORDERS.Order_Status = 'Completed' GROUP BY PRODUCTS.PRODUCT_NAME;

-- Quantity Sold by Product 
SELECT DISTINCT(PRODUCTS.PRODUCT_NAME), SUM(ORDER_DETAILS.QUANTITY) AS QNTY 
FROM PRODUCTS JOIN ORDER_DETAILS 
ON PRODUCTS.PRODUCT_ID = ORDER_DETAILS.PRODUCT_ID 
JOIN Orders ON Order_Details.Order_ID = Orders.Order_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY PRODUCTS.PRODUCT_NAME order by qnty desc;

-- Top-Selling Product 
SELECT PRODUCTS.PRODUCT_NAME, SUM(ORDER_DETAILS.QUANTITY) AS QNTY 
FROM PRODUCTS JOIN ORDER_DETAILS 
ON PRODUCTS.PRODUCT_ID = ORDER_DETAILS.PRODUCT_ID  
JOIN Orders ON Order_Details.Order_ID = Orders.Order_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY PRODUCTS.PRODUCT_ID, PRODUCTS.PRODUCT_NAME
ORDER BY QNTY DESC LIMIT 1;

-- Top 5 Products 
SELECT PRODUCTS.PRODUCT_NAME, SUM(ORDER_DETAILS.QUANTITY) AS QNTY 
FROM PRODUCTS JOIN ORDER_DETAILS 
ON PRODUCTS.PRODUCT_ID = ORDER_DETAILS.PRODUCT_ID  
JOIN Orders ON Order_Details.Order_ID = Orders.Order_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY PRODUCTS.PRODUCT_ID, PRODUCTS.PRODUCT_NAME
ORDER BY QNTY DESC LIMIT 5;

-- Highest Revenue Product
SELECT p.Product_Name, SUM(p.Price * od.Quantity) AS Revenue
FROM Products p JOIN Order_Details od
ON p.Product_ID = od.Product_ID
JOIN Orders o
ON od.Order_ID = o.Order_ID
WHERE o.Order_Status = 'Completed'
GROUP BY p.Product_ID, p.Product_Name
ORDER BY Revenue DESC
LIMIT 1;

-- Highest Profit Product 
SELECT p.Product_Name, SUM((p.Price - p.Cost_Price) * od.Quantity) AS Profit
FROM Products p
JOIN Order_Details od
ON p.Product_ID = od.Product_ID
JOIN Orders o
ON od.Order_ID = o.Order_ID
WHERE o.Order_Status = 'Completed'
GROUP BY p.Product_ID, p.Product_Name
ORDER BY Profit DESC
LIMIT 1;

-- Category Analysis
-- Sales by Category 
SELECT DISTINCT(PRODUCTS.CATEGORY), SUM(ORDER_DETAILS.QUANTITY) AS QNTY 
FROM PRODUCTS JOIN ORDER_DETAILS 
ON PRODUCTS.PRODUCT_ID = ORDER_DETAILS.PRODUCT_ID 
JOIN Orders ON Order_Details.Order_ID = Orders.Order_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY PRODUCTS.CATEGORY order by qnty desc;

-- Profit by Category 
SELECT PRODUCTS.CATEGORY, SUM((PRODUCTS.Price - PRODUCTS.Cost_Price) * ORDER_DETAILS.Quantity) AS Profit
FROM PRODUCTS JOIN ORDER_DETAILS 
ON PRODUCTS.PRODUCT_ID = ORDER_DETAILS.PRODUCT_ID 
JOIN Orders ON Order_Details.Order_ID = Orders.Order_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY PRODUCTS.CATEGORY order by profit desc;

-- Best Performing Category 
SELECT PRODUCTS.CATEGORY, SUM(ORDER_DETAILS.QUANTITY) AS QNTY 
FROM PRODUCTS JOIN ORDER_DETAILS 
ON PRODUCTS.PRODUCT_ID = ORDER_DETAILS.PRODUCT_ID  
JOIN Orders ON Order_Details.Order_ID = Orders.Order_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY PRODUCTS.PRODUCT_ID, PRODUCTS.PRODUCT_NAME
ORDER BY QNTY DESC LIMIT 1;

-- Regional Analysis 
-- Sales by Region 
SELECT CUSTOMERS.REGION, SUM(PRODUCTS.PRICE*ORDER_DETAILS.QUANTITY) AS SALES 
FROM CUSTOMERS JOIN ORDERS 
ON CUSTOMERS.CUSTOMER_ID = ORDERS.CUSTOMER_ID 
JOIN ORDER_DETAILS ON Orders.Order_ID=Order_Details.Order_ID
JOIN PRODUCTS ON ORDER_DETAILS.PRODUCT_ID=PRODUCTS.PRODUCT_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY CUSTOMERS.REGION 
ORDER BY SALES DESC;

-- Sales by City
SELECT CUSTOMERS.CITY, SUM(PRODUCTS.PRICE*ORDER_DETAILS.QUANTITY) AS SALES 
FROM CUSTOMERS JOIN ORDERS 
ON CUSTOMERS.CUSTOMER_ID = ORDERS.CUSTOMER_ID 
JOIN ORDER_DETAILS ON Orders.Order_ID=Order_Details.Order_ID
JOIN PRODUCTS ON ORDER_DETAILS.PRODUCT_ID=PRODUCTS.PRODUCT_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY CUSTOMERS.CITY 
ORDER BY SALES DESC;

-- Best Performing Region 
SELECT CUSTOMERS.REGION, SUM(PRODUCTS.PRICE*ORDER_DETAILS.QUANTITY) AS SALES 
FROM CUSTOMERS JOIN ORDERS 
ON CUSTOMERS.CUSTOMER_ID = ORDERS.CUSTOMER_ID 
JOIN ORDER_DETAILS ON Orders.Order_ID=Order_Details.Order_ID
JOIN PRODUCTS ON ORDER_DETAILS.PRODUCT_ID=PRODUCTS.PRODUCT_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY CUSTOMERS.REGION 
ORDER BY SALES DESC LIMIT 1;

-- Lowest Performing Region
SELECT CUSTOMERS.REGION, SUM(PRODUCTS.PRICE*ORDER_DETAILS.QUANTITY) AS SALES 
FROM CUSTOMERS JOIN ORDERS 
ON CUSTOMERS.CUSTOMER_ID = ORDERS.CUSTOMER_ID 
JOIN ORDER_DETAILS ON Orders.Order_ID=Order_Details.Order_ID
JOIN PRODUCTS ON ORDER_DETAILS.PRODUCT_ID=PRODUCTS.PRODUCT_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY CUSTOMERS.REGION 
ORDER BY SALES LIMIT 1;

-- Customer Analysis 
-- Customer-wise Sales
SELECT CUSTOMERS.CUSTOMER_NAME, SUM(PRODUCTS.PRICE*ORDER_DETAILS.QUANTITY) AS SALES 
FROM CUSTOMERS JOIN ORDERS 
ON CUSTOMERS.CUSTOMER_ID = ORDERS.CUSTOMER_ID 
JOIN ORDER_DETAILS ON Orders.Order_ID=Order_Details.Order_ID
JOIN PRODUCTS ON ORDER_DETAILS.PRODUCT_ID=PRODUCTS.PRODUCT_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY CUSTOMERS.CUSTOMER_NAME order by sales desc;

-- Customer-wise Order Count 
SELECT c.Customer_ID, c.Customer_Name, COUNT(o.Order_ID) AS Total_Orders
FROM Customers c JOIN Orders o
ON c.Customer_ID = o.Customer_ID
WHERE o.Order_Status = 'Completed'
GROUP BY c.Customer_ID, c.Customer_Name
ORDER BY Total_Orders DESC;

-- Top 5 Customers 
SELECT CUSTOMERS.CUSTOMER_NAME, SUM(PRODUCTS.PRICE*ORDER_DETAILS.QUANTITY) AS SALES 
FROM CUSTOMERS JOIN ORDERS 
ON CUSTOMERS.CUSTOMER_ID = ORDERS.CUSTOMER_ID 
JOIN ORDER_DETAILS ON Orders.Order_ID=Order_Details.Order_ID
JOIN PRODUCTS ON ORDER_DETAILS.PRODUCT_ID=PRODUCTS.PRODUCT_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY CUSTOMERS.CUSTOMER_ID
ORDER BY SALES DESC LIMIT 5;

-- Customers with Multiple Orders 
SELECT c.Customer_ID, c.Customer_Name, COUNT(o.Order_ID) AS Total_Orders
FROM Customers c
JOIN Orders o
ON c.Customer_ID = o.Customer_ID
WHERE o.Order_Status = 'Completed'
GROUP BY c.Customer_ID, c.Customer_Name
HAVING COUNT(o.Order_ID) > 1
ORDER BY Total_Orders DESC;

-- Monthly Sales Analysis
-- Monthly Sales 
SELECT DATE_FORMAT(o.Order_Date, '%Y-%m') AS Month, SUM(p.Price * od.Quantity) AS Total_Sales
FROM Orders o
JOIN Order_Details od
ON o.Order_ID = od.Order_ID
JOIN Products p
ON od.Product_ID = p.Product_ID
WHERE o.Order_Status = 'Completed'
GROUP BY DATE_FORMAT(o.Order_Date, '%Y-%m')
ORDER BY Month;

-- Monthly Profit 
SELECT DATE_FORMAT(o.Order_Date, '%Y-%m') AS Month, SUM((p.Price - p.Cost_Price) * od.Quantity) AS Total_Profit
FROM Orders o
JOIN Order_Details od
ON o.Order_ID = od.Order_ID
JOIN Products p
ON od.Product_ID = p.Product_ID
WHERE o.Order_Status = 'Completed'
GROUP BY DATE_FORMAT(o.Order_Date, '%Y-%m')
ORDER BY Month;

-- Monthly Orders 
SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS Month, COUNT(*) AS Total_Orders
FROM Orders WHERE Order_Status = 'Completed'
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Month;

-- Highest Sales Month 
SELECT DATE_FORMAT(o.Order_Date, '%Y-%m') AS Month, SUM(p.Price * od.Quantity) AS Total_Sales
FROM Orders o
JOIN Order_Details od ON o.Order_ID = od.Order_ID
JOIN Products p ON od.Product_ID = p.Product_ID
WHERE o.Order_Status = 'Completed'
GROUP BY DATE_FORMAT(o.Order_Date, '%Y-%m')
ORDER BY Total_Sales DESC
LIMIT 1;

-- Lowest Sales Month
SELECT DATE_FORMAT(o.Order_Date, '%Y-%m') AS Month, SUM(p.Price * od.Quantity) AS Total_Sales
FROM Orders o
JOIN Order_Details od ON o.Order_ID = od.Order_ID
JOIN Products p ON od.Product_ID = p.Product_ID
WHERE o.Order_Status = 'Completed'
GROUP BY DATE_FORMAT(o.Order_Date, '%Y-%m')
ORDER BY Total_Sales LIMIT 1;

-- month by month change --
WITH Monthly_Sales AS (
    SELECT
        DATE_FORMAT(o.Order_Date, '%Y-%m') AS Month,
        SUM(p.Price * od.Quantity) AS Total_Sales
    FROM Orders o
    JOIN Order_Details od
        ON o.Order_ID = od.Order_ID
    JOIN Products p
        ON od.Product_ID = p.Product_ID
    WHERE o.Order_Status = 'Completed'
    GROUP BY DATE_FORMAT(o.Order_Date, '%Y-%m')
),

Sales_Comparison AS (
    SELECT
        Month,
        Total_Sales,
        LAG(Total_Sales) OVER (ORDER BY Month) AS Previous_Month_Sales
    FROM Monthly_Sales
)

SELECT
    Month,
    Total_Sales,
    Previous_Month_Sales,
    CASE
        WHEN Total_Sales > Previous_Month_Sales THEN 'Increased'
        WHEN Total_Sales < Previous_Month_Sales THEN 'Decreased'
        WHEN Total_Sales = Previous_Month_Sales THEN 'No Change'
        ELSE 'No Previous Month'
    END AS Sales_Change
FROM Sales_Comparison
ORDER BY Month;

-- Payment Analysis 
-- Sales by Payment Method 
SELECT o.Payment_Method, SUM(p.Price * od.Quantity) AS Sales
FROM Orders o JOIN Order_Details od
ON o.Order_ID = od.Order_ID
JOIN Products p 
ON od.Product_ID = p.Product_ID
WHERE o.Order_Status = 'Completed'
GROUP BY o.Payment_Method;

-- Orders by Payment Method 
SELECT Payment_Method, COUNT(*) AS Total_Orders
FROM Orders
WHERE Order_Status = 'Completed'
GROUP BY Payment_Method;

-- Most Used Payment Method 
SELECT Payment_Method, COUNT(PAYMENT_METHOD) AS Total_Orders
FROM Orders WHERE Order_Status = 'Completed'
GROUP BY Payment_Method
ORDER BY Total_Orders DESC
LIMIT 1;

-- Order Analysis 
-- Completed Orders 
SELECT COUNT(*) AS COMPLETED_ORDERS FROM Orders WHERE Order_Status = 'Completed';

-- Cancelled Orders
SELECT COUNT(*) FROM Orders WHERE Order_Status = 'CANCELLED';

-- Order Status Distribution 
SELECT Order_Status, COUNT(*) AS Number_of_Orders
FROM Orders
GROUP BY Order_Status;

-- Cancellation Rate 
SELECT COUNT(CASE WHEN Order_Status = 'Cancelled' THEN 1 END) * 100.0 / COUNT(*) AS Cancellation_Rate
FROM Orders;

-- Profit Analysis 
-- Profit by Product 
SELECT p.Product_Name, SUM((p.Price - p.Cost_Price) * od.Quantity) AS Total_Profit
FROM Products p
JOIN Order_Details od
ON p.Product_ID = od.Product_ID
JOIN Orders o
ON od.Order_ID = o.Order_ID
WHERE o.Order_Status = 'Completed'
GROUP BY p.Product_ID, p.Product_Name;

-- Profit by Category 
SELECT p.Category, SUM((p.Price - p.Cost_Price) * od.Quantity) AS Total_Profit
FROM Products p
JOIN Order_Details od
ON p.Product_ID = od.Product_ID
JOIN Orders o
ON od.Order_ID = o.Order_ID
WHERE o.Order_Status = 'Completed'
GROUP BY p.Category;

-- Total Profit 
SELECT SUM((p.Price - p.Cost_Price) * od.Quantity) AS Total_Profit
FROM Products p
JOIN Order_Details od
ON p.Product_ID = od.Product_ID
JOIN Orders o
ON od.Order_ID = o.Order_ID
WHERE o.Order_Status = 'Completed';

-- Profit Margin
SELECT (SUM((PRODUCTS.Price - PRODUCTS.Cost_Price) * ORDER_DETAILS.Quantity) 
/ SUM(PRODUCTS.Price * ORDER_DETAILS.Quantity)) * 100 AS Profit_Margin
FROM Products JOIN Order_Details
ON PRODUCTS.Product_ID = Order_Details.Product_ID
JOIN Orders
ON Order_Details.Order_ID = Orders.Order_ID
WHERE ORDERS.Order_Status = 'Completed';

-- Most Profitable Product
SELECT p.Product_Name, SUM((p.Price - p.Cost_Price) * od.Quantity) AS Total_Profit
FROM Products p
JOIN Order_Details od
ON p.Product_ID = od.Product_ID
JOIN Orders o
ON od.Order_ID = o.Order_ID
WHERE o.Order_Status = 'Completed'
GROUP BY p.Product_ID, p.Product_Name
ORDER BY Total_Profit DESC
LIMIT 1;

-- ------------------------------ --------------------- --
-- DASHBOARD_QUERY --
-- ------------------------------ --------------------- --
SELECT SUM(p.Price * od.Quantity) AS Total_Revenue, COUNT(*) AS Total_Orders, SUM(od.Quantity) AS Total_Quantity_Sold, SUM((p.Price - p.Cost_Price) * od.Quantity) AS Total_Profit, SUM(p.Price * od.Quantity) / COUNT(DISTINCT o.Order_ID) AS Average_Order_Value,  (SUM((p.Price - p.Cost_Price) * od.Quantity)
    / SUM(p.Price * od.Quantity)) * 100 AS Profit_Margin
FROM Products p
JOIN Order_Details od ON p.Product_ID = od.Product_ID
JOIN Orders o ON od.Order_ID = o.Order_ID
WHERE o.Order_Status = 'Completed';

-- ------------------------------ --------------------- --
-- MONTHLY SALES DASHBOARD QUERY --
-- ------------------------------ --------------------- --
SELECT DATE_FORMAT(ORDERS.Order_Date, '%Y-%m') AS Month, SUM(PRODUCTS.Price * ORDER_DETAILS.Quantity) AS Total_Sales, SUM((PRODUCTS.Price - PRODUCTS.Cost_Price) * ORDER_DETAILS.Quantity) AS Tot_Profit,  COUNT(ORDERS.Order_ID) AS Total_Orders,SUM(ORDER_DETAILS.QUANTITY) AS QNTY  
FROM Orders 
JOIN Order_Details  ON ORDERS.Order_ID = ORDER_DETAILS.Order_ID
JOIN Products  ON ORDER_DETAILS.Product_ID = PRODUCTS.Product_ID
WHERE ORDERS.Order_Status = 'Completed'
GROUP BY DATE_FORMAT(ORDERS.Order_Date, '%Y-%m')
ORDER BY Total_Sales;

-- ------------------------------ --------------------- --
-- CATEGORY DASHBOARD QUERY --
-- ------------------------------ --------------------- --
SELECT DISTINCT(PRODUCTS.CATEGORY), SUM(ORDER_DETAILS.QUANTITY) AS QNTY, SUM((PRODUCTS.Price - PRODUCTS.Cost_Price) * ORDER_DETAILS.Quantity) AS Tot_Profit, SUM(PRODUCTS.PRICE*ORDER_DETAILS.QUANTITY) AS Tot_sales 
FROM PRODUCTS JOIN ORDER_DETAILS 
ON PRODUCTS.PRODUCT_ID = ORDER_DETAILS.PRODUCT_ID 
JOIN Orders ON Order_Details.Order_ID = Orders.Order_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY PRODUCTS.CATEGORY;

-- ------------------------------ --------------------- --
-- REGION DASHBOARD QUERY --
-- ------------------------------ --------------------- --
SELECT CUSTOMERS.REGION, SUM(PRODUCTS.PRICE*ORDER_DETAILS.QUANTITY) AS TOT_SALES, SUM((PRODUCTS.Price - PRODUCTS.Cost_Price) * ORDER_DETAILS.Quantity) AS TOT_PROFIT, COUNT(ORDERS.Order_ID) AS Total_Orders 
FROM CUSTOMERS JOIN ORDERS 
ON CUSTOMERS.CUSTOMER_ID = ORDERS.CUSTOMER_ID 
JOIN ORDER_DETAILS ON Orders.Order_ID=Order_Details.Order_ID
JOIN PRODUCTS ON ORDER_DETAILS.PRODUCT_ID=PRODUCTS.PRODUCT_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY CUSTOMERS.REGION 
ORDER BY TOT_SALES DESC;

-- ------------------------------ --------------------- --
-- PRODUCT DASHBOARD QUERY --
-- ------------------------------ --------------------- --
SELECT DISTINCT(PRODUCTS.PRODUCT_NAME), PRODUCTS.CATEGORY, SUM(ORDER_DETAILS.QUANTITY) AS QNTY, SUM(PRODUCTS.PRICE * ORDER_DETAILS.QUANTITY)
AS REVENUE, SUM((PRODUCTS.Price - PRODUCTS.Cost_Price) * ORDER_DETAILS.Quantity) AS Tot_Profit FROM PRODUCTS JOIN ORDER_DETAILS 
ON PRODUCTS.PRODUCT_ID = ORDER_DETAILS.PRODUCT_ID 
JOIN Orders
ON Order_Details.Order_ID = Orders.Order_ID
WHERE ORDERS.Order_Status = 'Completed' GROUP BY PRODUCTS.PRODUCT_NAME,PRODUCTS.CATEGORY ORDER BY REVENUE DESC;

-- ------------------------------ --------------------- --
-- CUSTOMER DASHBOARD QUERY --
-- ------------------------------ --------------------- --
SELECT CUSTOMERS.CUSTOMER_NAME, CUSTOMERS.REGION, COUNT(ORDERS.Order_ID) AS Total_Orders,   SUM(PRODUCTS.PRICE*ORDER_DETAILS.QUANTITY) AS REVENUE, SUM((PRODUCTS.Price - PRODUCTS.Cost_Price) * ORDER_DETAILS.Quantity) AS PROFIT
FROM CUSTOMERS JOIN ORDERS 
ON CUSTOMERS.CUSTOMER_ID = ORDERS.CUSTOMER_ID 
JOIN ORDER_DETAILS ON Orders.Order_ID=Order_Details.Order_ID
JOIN PRODUCTS ON ORDER_DETAILS.PRODUCT_ID=PRODUCTS.PRODUCT_ID
WHERE ORDERS.Order_Status = 'Completed' 
GROUP BY CUSTOMERS.CUSTOMER_NAME, CUSTOMERS.REGION ORDER BY REVENUE DESC;

-- ------------------------------ --------------------- --
-- PAYMENT DASHBOARD QUERY --
-- ------------------------------ --------------------- --
SELECT ORDERS.Payment_Method, COUNT(ORDERS.Order_ID) AS Total_Orders, SUM(PRODUCTS.Price * ORDER_DETAILS.Quantity) AS TOT_Sales
FROM Orders  JOIN Order_Details 
ON ORDERS.Order_ID = Order_Details.Order_ID
JOIN Products 
ON Order_Details.Product_ID = Products.Product_ID
WHERE ORDERS.Order_Status = 'Completed'
GROUP BY ORDERS.Payment_Method;

-- ------------------------------ --------------------- --
-- ORDER STATUS DASHBOARD QUERY --
-- ------------------------------ --------------------- --
SELECT ORDER_STATUS, COUNT(ORDER_ID) AS TOTAL_ORDERS FROM ORDERS GROUP BY ORDER_STATUS;
-- ------------------------------ --------------------- --
-- SALES DASHBORD --
-- ------------------------------ --------------------- --
SELECT SUM(P.PRICE*OD.QUANTITY) AS REVENUE, SUM((P.PRICE-P.COST_PRICE)*OD.QUANTITY) AS PROFIT,
COUNT(OD.ORDER_ID) AS TOT_ORDERS FROM PRODUCTS P JOIN ORDER_DETAILS OD 
ON P.PRODUCT_ID=OD.PRODUCT_ID;

-- ------------------------------ --------------------- --
-- MONTHLY SALES DASHBORD --
-- ------------------------------ --------------------- --
SELECT MONTH(O.ORDER_DATE) AS MONTHS, SUM(P.PRICE*OD.QUANTITY) AS SALES, SUM(P.PRICE-P.COST_PRICE) AS PROFIT,
COUNT(O.ORDER_ID) AS TOT_ORDERS FROM PRODUCTS P JOIN ORDER_DETAILS OD
ON P.PRODUCT_ID=OD.PRODUCT_ID
JOIN ORDERS O
ON O.ORDER_ID=OD.ORDER_ID
GROUP BY MONTHS ORDER BY SALES DESC;
  

























