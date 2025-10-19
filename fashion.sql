-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 22, 2025 at 02:42 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `fashion`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `CategoryID` varchar(255) NOT NULL,
  `CategoryName` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`CategoryID`, `CategoryName`) VALUES
('C001', 'Clothing'),
('C002', 'Pants'),
('C003', 'Dress'),
('C004', 'Jacket'),
('C005', 'Bag'),
('C006', 'Shoes'),
('C007', 'Accessories'),
('C008', 'Traditional Outfit'),
('C009', 'Denim Shirt'),
('C010', 'Hat'),
('C011', 'Woven Fabric'),
('C012', 'Batik Fabric'),
('C013', 'Silk'),
('C014', 'Hawaiian Shirt'),
('C015', 'Chiffon Fabric'),
('C016', 'Woven Bag'),
('C017', 'Pumps'),
('C018', 'Fashion Dress'),
('C019', 'Sandals'),
('C020', 'Crop Top');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `CustomerID` int(100) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Gender` varchar(255) NOT NULL,
  `Age` int(100) NOT NULL,
  `Province` varchar(255) NOT NULL,
  `MemberPoint` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`CustomerID`, `Name`, `Gender`, `Age`, `Province`, `MemberPoint`) VALUES
(1, 'Wipawadee', 'Female', 24, 'Bangkok', 90),
(2, 'Thanaphat', 'Male', 35, 'Chiang Mai', 150),
(3, 'Areerat', 'Female', 62, 'Udon Thani', 230),
(4, 'Sakol', 'Male', 41, 'Khon Kaen', 70),
(5, 'Parichat', 'Female', 27, 'Nonthaburi', 50),
(6, 'Nattawat', 'Male', 22, 'Chonburi', 60),
(7, 'Siriporn', 'Female', 30, 'Ayutthaya', 80),
(8, 'Panya', 'Male', 29, 'Rayong', 55),
(9, 'Jidapha', 'Female', 45, 'Surat Thani', 130),
(10, 'Chaiwat', 'Male', 60, 'Lampang', 200),
(11, 'Penpitcha', 'Female', 19, 'Samut Prakan', 40),
(12, 'Santipap', 'Male', 70, 'Nakhon Ratchasima', 180),
(13, 'Pitchaya', 'Female', 33, 'Songkhla', 110),
(14, 'Anon', 'Male', 38, 'Ubon Ratchathani', 95),
(15, 'Ratchaneekorn', 'Female', 50, 'Chiang Rai', 150),
(16, 'Phuwadet', 'Male', 28, 'Ranong', 85),
(17, 'Kamonwan', 'Female', 34, 'Kanchanaburi', 90),
(18, 'Supachai', 'Male', 43, 'Nakhon Pathom', 70),
(19, 'Wannapha', 'Female', 31, 'Nakhon Si Thammarat', 100),
(20, 'Weerasak', 'Male', 66, 'Pathum Thani', 250);

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `EmployeeID` int(100) NOT NULL,
  `LastName` varchar(255) NOT NULL,
  `FirstName` varchar(255) NOT NULL,
  `BirthDate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`EmployeeID`, `LastName`, `FirstName`, `BirthDate`) VALUES
(1, 'Anan', 'Chaiyaphum', '2003-02-21'),
(2, 'Boonma', 'Suksai', '2003-05-07'),
(3, 'Chai', 'Wiset', '1998-06-13'),
(4, 'Dao', 'Thongchai', '2003-06-20'),
(5, 'Ekkachai', 'Rattanaporn', '2001-08-10'),
(6, 'Fon', 'Kittisak', '1999-09-04'),
(7, 'Jai', 'Sukhumvit', '1998-05-09'),
(8, 'Kanya', 'Phanich', '2001-04-15'),
(9, 'Lek', 'Suwannarat', '2005-12-20'),
(10, 'Mai', 'Charoensuk', '2004-11-14'),
(11, 'Niran ', 'Phrommak', '1998-02-15'),
(12, 'Oun', 'Lertwiset', '2004-01-31'),
(13, 'Pan', 'Wongsawat', '2003-06-17'),
(14, 'Ploy ', 'Nimsakul', '1997-05-21'),
(15, 'Preecha', 'Thanachai', '1996-05-02'),
(16, 'Ratcha', 'Somsri', '2004-08-05'),
(17, 'Somchai', 'Chaiyawan', '1999-07-28'),
(18, 'Tawee', 'Srisuk', '2001-03-20'),
(19, 'Udom', 'Kanjanapong', '1998-05-27'),
(20, 'Vichai', 'Prasert', '2005-06-25');

-- --------------------------------------------------------

--
-- Table structure for table `orderitems`
--

CREATE TABLE `orderitems` (
  `ItemID` varchar(255) NOT NULL,
  `OrderID` varchar(255) NOT NULL,
  `ProductID` varchar(255) NOT NULL,
  `Quantity` int(100) NOT NULL,
  `ItemPrice` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `orderitems`
--

INSERT INTO `orderitems` (`ItemID`, `OrderID`, `ProductID`, `Quantity`, `ItemPrice`) VALUES
('I001', 'O001', 'P002', 2, 250),
('I002', 'O002', 'P003', 3, 350),
('I003', 'O003', 'P004', 1, 450),
('I004', 'O004', 'P005', 2, 550),
('I005', 'O005', 'P006', 3, 150),
('I006', 'O006', 'P007', 1, 250),
('I007', 'O007', 'P008', 2, 350),
('I008', 'O008', 'P009', 3, 450),
('I009', 'O009', 'P010', 1, 550),
('I010', 'O010', 'P011', 2, 150),
('I011', 'O011', 'P012', 3, 250),
('I012', 'O012', 'P013', 1, 350),
('I013', 'O013', 'P014', 2, 450),
('I014', 'O014', 'P015', 3, 550),
('I015', 'O015', 'P016', 1, 150),
('I016', 'O016', 'P017', 2, 250),
('I017', 'O017', 'P018', 3, 350),
('I018', 'O018', 'P019', 1, 450),
('I019', 'O019', 'P020', 2, 550),
('I020', 'O020', 'P001', 3, 150);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `OrderID` varchar(255) NOT NULL,
  `CustomerID` int(100) NOT NULL,
  `EmployeeID` int(100) NOT NULL,
  `OrderDate` date NOT NULL,
  `TotalAmount` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`OrderID`, `CustomerID`, `EmployeeID`, `OrderDate`, `TotalAmount`) VALUES
('O001', 2, 2, '2025-07-02', 510),
('O002', 3, 5, '2025-07-03', 520),
('O003', 4, 8, '2025-07-04', 530),
('O004', 5, 10, '2025-07-05', 540),
('O005', 6, 15, '2025-07-06', 550),
('O006', 7, 20, '2025-07-07', 560),
('O007', 8, 18, '2025-07-08', 570),
('O008', 9, 16, '2025-07-09', 580),
('O009', 10, 12, '2025-07-10', 590),
('O010', 11, 13, '2025-07-11', 600),
('O011', 12, 7, '2025-07-12', 610),
('O012', 13, 9, '2025-07-13', 620),
('O013', 14, 1, '2025-07-14', 630),
('O014', 15, 3, '2025-07-15', 640),
('O015', 16, 6, '2025-07-16', 650),
('O016', 17, 4, '2025-07-17', 660),
('O017', 18, 11, '2025-07-18', 670),
('O018', 19, 14, '2025-07-19', 680),
('O019', 20, 19, '2025-07-20', 690),
('O020', 1, 17, '2025-07-21', 700);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `ProductID` varchar(255) NOT NULL,
  `ProductName` varchar(255) NOT NULL,
  `CategoryID` varchar(255) NOT NULL,
  `Price` int(100) NOT NULL,
  `Stock` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`ProductID`, `ProductName`, `CategoryID`, `Price`, `Stock`) VALUES
('P001', 'Korean Crop Top', 'C001', 290, 40),
('P002', 'Wide-Leg Pants', 'C002', 350, 35),
('P003', 'Floral Skirt', 'C007', 320, 25),
('P004', 'Traditional Cotton Shirt', 'C008', 400, 15),
('P005', 'Puff Sleeve Dress', 'C003', 450, 18),
('P006', 'Oversized Denim Jacket', 'C004', 890, 12),
('P007', 'High-Waisted Jeans', 'C002', 420, 20),
('P008', 'Thai-Inspired Pattern Shirt', 'C008', 390, 10),
('P009', 'Woven Bag (OTOP)', 'C016', 250, 30),
('P010', 'Korean Style Sandals', 'C019', 220, 50),
('P011', 'Canvas Tote Bag', 'C005', 280, 25),
('P012', 'Floral Shorts', 'C002', 300, 22),
('P013', 'Hawaiian Shirt', 'C014', 330, 40),
('P014', 'Off-Shoulder Chiffon Blouse', 'C015', 310, 20),
('P015', 'Thai Pattern Bucket Hat', 'C010', 180, 60),
('P016', 'Woven Fabric Earrings', 'C007', 120, 30),
('P017', 'Batik Pattern Dress', 'C012', 490, 14),
('P018', 'Traditional Style Pumps', 'C017', 380, 16),
('P019', 'Lao-Modern Silk Shirt', 'C013', 650, 8),
('P020', 'Silk Shoulder Bag', 'C005', 550, 12);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`CategoryID`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`CustomerID`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`EmployeeID`);

--
-- Indexes for table `orderitems`
--
ALTER TABLE `orderitems`
  ADD PRIMARY KEY (`ItemID`),
  ADD KEY `oo` (`OrderID`),
  ADD KEY `Item proId` (`ProductID`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`OrderID`),
  ADD KEY `ppk` (`CustomerID`),
  ADD KEY `em` (`EmployeeID`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`ProductID`),
  ADD KEY `Pc` (`CategoryID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orderitems`
--
ALTER TABLE `orderitems`
  ADD CONSTRAINT `Item proId` FOREIGN KEY (`ProductID`) REFERENCES `products` (`ProductID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `oo` FOREIGN KEY (`OrderID`) REFERENCES `orders` (`OrderID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `em` FOREIGN KEY (`EmployeeID`) REFERENCES `employees` (`EmployeeID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ppk` FOREIGN KEY (`CustomerID`) REFERENCES `customers` (`CustomerID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `Pc` FOREIGN KEY (`CategoryID`) REFERENCES `categories` (`CategoryID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
