-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Mar 19, 2025 at 09:44 AM
-- Server version: 8.0.37
-- PHP Version: 8.3.17

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ghaacad1_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int NOT NULL,
  `name` varchar(80) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `name`, `description`) VALUES
(1, 'Curriculum Resources', '-'),
(2, 'IT / Tech', '-'),
(3, 'Furnishings', '-'),
(4, 'Specials', '-'),
(5, 'Stationaries', '-'),
(6, 'Security', 'safety');

-- --------------------------------------------------------

--
-- Table structure for table `custodian`
--

CREATE TABLE `custodian` (
  `id` int NOT NULL,
  `name` varchar(80) NOT NULL,
  `email` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `custodian`
--

INSERT INTO `custodian` (`id`, `name`, `email`) VALUES
(2, 'John Achohol', ''),
(3, 'Mary Adamu', ''),
(5, 'David Aduka', ''),
(7, 'Solomon Ali', ''),
(10, 'Paschal Anyanwu', ''),
(12, 'Jennifer Asanato', ''),
(15, 'Grayom Biwul', ''),
(18, 'Peace Christian', ''),
(21, 'Tryphena Danladi', ''),
(23, 'Andrew Edet', ''),
(24, 'Zipporah Emmanuel', ''),
(25, 'Tijani Faruk', ''),
(42, 'Fawole Ibrahim', ''),
(43, 'Tong Ibrahim', ''),
(45, 'Manji James', ''),
(46, 'Dorcas John', ''),
(51, 'Chisom Obilor', ''),
(55, 'Elizabeth Phillips', ''),
(56, 'Beatrice Rabwo', ''),
(57, 'Stephen Samuel', ''),
(60, 'Faith Tang\'an', ''),
(61, 'Dorcas Thomas', ''),
(63, 'Luka Vwampe', ''),
(65, 'Haruna Yakubu Kembo', ''),
(66, 'Joyce Oriade', ''),
(67, 'Patricia Chundusu', ''),
(68, 'Mishael Dangana', ''),
(69, 'Kefas Amunka', ''),
(70, 'Ajang Maidaki', '');

-- --------------------------------------------------------

--
-- Stand-in structure for view `damaged_items`
-- (See below for the actual view)
--
CREATE TABLE `damaged_items` (
`id` int
,`product_id` int
,`product` varchar(80)
,`unit` varchar(80)
,`quantity` int
,`remark` text
,`date` timestamp
);

-- --------------------------------------------------------

--
-- Table structure for table `damage_category`
--

CREATE TABLE `damage_category` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `product_id` int NOT NULL,
  `unit_id` int NOT NULL,
  `quantity` int NOT NULL,
  `remark` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `damage_items`
-- (See below for the actual view)
--
CREATE TABLE `damage_items` (
`product_id` int
,`product` varchar(80)
,`unit` varchar(80)
,`quantity` int
,`remark` text
,`date` timestamp
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `exited_items`
-- (See below for the actual view)
--
CREATE TABLE `exited_items` (
`id` int
,`product_id` int
,`product` varchar(80)
,`unit` varchar(80)
,`quantity` int
,`receiver` varchar(80)
,`remark` text
,`date` timestamp
);

-- --------------------------------------------------------

--
-- Table structure for table `exit_item`
--

CREATE TABLE `exit_item` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `product_id` int NOT NULL,
  `unit_id` int NOT NULL,
  `quantity` int NOT NULL,
  `receiver_id` int NOT NULL,
  `remark` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `expiration_status`
-- (See below for the actual view)
--
CREATE TABLE `expiration_status` (
`id` int
,`product` varchar(80)
,`name` varchar(80)
,`quantity` int
,`expiry_date` varchar(40)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `inventory`
-- (See below for the actual view)
--
CREATE TABLE `inventory` (
`id` int
,`product_id` int
,`date` varchar(40)
,`item` varchar(80)
,`category` varchar(80)
,`supplier` varchar(80)
,`unit_id` int
,`unit` varchar(80)
,`quantity` int
,`expiry_date` varchar(40)
,`serial_number` varchar(60)
,`barcode` text
,`remark` text
);

-- --------------------------------------------------------

--
-- Table structure for table `location`
--

CREATE TABLE `location` (
  `id` int NOT NULL,
  `name` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `location`
--

INSERT INTO `location` (`id`, `name`) VALUES
(1, 'Kindergarten'),
(2, '1st Grade'),
(3, '2nd Grade'),
(4, '3rd Grade'),
(5, '4th Grade'),
(6, '5th Grade'),
(7, '6th Grade'),
(8, '7th Grade'),
(9, '8th Grade'),
(13, '9th Grade'),
(16, 'Staff Lounge'),
(18, 'The Inner Store'),
(24, 'Security Store');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `id` int NOT NULL,
  `name` varchar(80) NOT NULL,
  `category` int NOT NULL,
  `consumable` tinyint(1) NOT NULL,
  `traceable` tinyint(1) NOT NULL,
  `description` text NOT NULL,
  `expiration` tinyint(1) NOT NULL,
  `threshold` int NOT NULL,
  `serial_number` varchar(60) NOT NULL,
  `isbn` varchar(60) NOT NULL,
  `barcode` text NOT NULL,
  `subject` text NOT NULL,
  `pub_brand` text NOT NULL,
  `reorder_url` text NOT NULL,
  `reorder_status` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `receiver`
--

CREATE TABLE `receiver` (
  `id` int NOT NULL,
  `name` varchar(80) NOT NULL,
  `address` text NOT NULL,
  `phone` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `stock_level`
-- (See below for the actual view)
--
CREATE TABLE `stock_level` (
`id` int
,`name` varchar(80)
,`serial_number` varchar(60)
,`isbn` varchar(60)
,`threshold` int
,`quantity` int
,`quantity_below` bigint
,`reorder_url` text
,`reorder_status` tinyint(1)
);

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `id` int NOT NULL,
  `surname` text NOT NULL,
  `firstname` text NOT NULL,
  `middlename` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `id` int NOT NULL,
  `name` varchar(80) NOT NULL,
  `address` text NOT NULL,
  `phone` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supply`
--

CREATE TABLE `supply` (
  `id` int NOT NULL,
  `product` int NOT NULL,
  `supplier` int NOT NULL,
  `unit` int NOT NULL,
  `quantity` int NOT NULL,
  `expiry_date` varchar(40) NOT NULL,
  `serial_number` varchar(40) NOT NULL,
  `isbn` varchar(40) NOT NULL,
  `barcode` varchar(40) NOT NULL,
  `remark` text NOT NULL,
  `supply_date` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `supply_report`
-- (See below for the actual view)
--
CREATE TABLE `supply_report` (
`id` int
,`item` varchar(80)
,`supplier` varchar(80)
,`unit` varchar(80)
,`quantity` int
,`serial_number` varchar(40)
,`isbn` varchar(40)
,`barcode` varchar(40)
,`remark` text
,`supply_date` varchar(40)
);

-- --------------------------------------------------------

--
-- Table structure for table `transfer`
--

CREATE TABLE `transfer` (
  `id` int NOT NULL,
  `product_id` text NOT NULL,
  `location_id` text NOT NULL,
  `custodian_id` text NOT NULL,
  `date_moved` text NOT NULL,
  `date_expected` text NOT NULL,
  `user_id` text NOT NULL,
  `unit_id` text NOT NULL,
  `quantity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `transfer_details`
-- (See below for the actual view)
--
CREATE TABLE `transfer_details` (
`id` text
,`product` varchar(80)
,`location` varchar(60)
,`custodian` varchar(80)
,`date_moved` text
,`date_expected` text
,`auth` varchar(30)
,`quantity` int
,`unit` varchar(80)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `transfer_report`
-- (See below for the actual view)
--
CREATE TABLE `transfer_report` (
`id` int
,`product` varchar(80)
,`serial_number` varchar(60)
,`isbn` varchar(60)
,`barcode` text
,`category` varchar(80)
,`location` varchar(60)
,`custodian` varchar(80)
,`date_moved` text
,`date_expected` text
,`unit` varchar(80)
,`quantity` int
);

-- --------------------------------------------------------

--
-- Table structure for table `unit`
--

CREATE TABLE `unit` (
  `id` int NOT NULL,
  `name` varchar(80) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int NOT NULL,
  `name` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `role` varchar(40) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `password` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `name`, `email`, `role`, `status`, `password`) VALUES
(15, 'Security', 'cgrsec1@gmail.com', 'Admin', 0, '$2b$10$SXCH3z65a9ntiIoSOo7nO.xzrHbv7jcur3dzVfbQLOXWVtPAA9/du'),
(17, 'Super Admin', 'ghaaadmin1@gmail.com', 'Super', 0, '$2b$10$aWELvUKUT5u70qrq/h32SeFsoipiOHCwLMZYRgby1/v/b1oOGK.4y'),
(18, 'Hauwa Lafe', 'ghaacad31@gmail.com', 'Admin', 0, '$2b$10$SXCH3z65a9ntiIoSOo7nO.xzrHbv7jcur3dzVfbQLOXWVtPAA9/du'),
(19, 'John Camiola', 'johncamiola@gmail.com', 'Super', 0, '$2b$10$W0.1unkY8C8ecRM59HWb1.cBBWHtuvt9Q3BTETNz1PMtNussQXfQi');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `custodian`
--
ALTER TABLE `custodian`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `damage_category`
--
ALTER TABLE `damage_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `exit_item`
--
ALTER TABLE `exit_item`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `location`
--
ALTER TABLE `location`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `receiver`
--
ALTER TABLE `receiver`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `supply`
--
ALTER TABLE `supply`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transfer`
--
ALTER TABLE `transfer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `unit`
--
ALTER TABLE `unit`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `custodian`
--
ALTER TABLE `custodian`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `damage_category`
--
ALTER TABLE `damage_category`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `exit_item`
--
ALTER TABLE `exit_item`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `location`
--
ALTER TABLE `location`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `receiver`
--
ALTER TABLE `receiver`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `supply`
--
ALTER TABLE `supply`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `transfer`
--
ALTER TABLE `transfer`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `unit`
--
ALTER TABLE `unit`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

-- --------------------------------------------------------

--
-- Structure for view `damaged_items`
--
DROP TABLE IF EXISTS `damaged_items`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `damaged_items`  AS SELECT `d`.`id` AS `id`, `p`.`id` AS `product_id`, `p`.`name` AS `product`, `u`.`name` AS `unit`, `d`.`quantity` AS `quantity`, `d`.`remark` AS `remark`, `d`.`date` AS `date` FROM ((`product` `p` join `damage_category` `d` on((`p`.`id` = `d`.`product_id`))) join `unit` `u` on((`u`.`id` = `d`.`unit_id`))) ;

-- --------------------------------------------------------

--
-- Structure for view `damage_items`
--
DROP TABLE IF EXISTS `damage_items`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `damage_items`  AS SELECT `p`.`id` AS `product_id`, `p`.`name` AS `product`, `u`.`name` AS `unit`, `d`.`quantity` AS `quantity`, `d`.`remark` AS `remark`, `d`.`date` AS `date` FROM ((`product` `p` join `unit` `u`) join `damage_category` `d`) WHERE ((`p`.`id` = `d`.`product_id`) AND (`u`.`id` = `d`.`unit_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `exited_items`
--
DROP TABLE IF EXISTS `exited_items`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `exited_items`  AS SELECT `e`.`id` AS `id`, `p`.`id` AS `product_id`, `p`.`name` AS `product`, `u`.`name` AS `unit`, `e`.`quantity` AS `quantity`, `r`.`name` AS `receiver`, `e`.`remark` AS `remark`, `e`.`date` AS `date` FROM (((`product` `p` join `unit` `u`) join `receiver` `r`) join `exit_item` `e`) WHERE ((`p`.`id` = `e`.`product_id`) AND (`u`.`id` = `e`.`unit_id`) AND (`r`.`id` = `e`.`receiver_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `expiration_status`
--
DROP TABLE IF EXISTS `expiration_status`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `expiration_status`  AS SELECT `p`.`id` AS `id`, `p`.`name` AS `product`, `u`.`name` AS `name`, `supply`.`quantity` AS `quantity`, `supply`.`expiry_date` AS `expiry_date` FROM ((`product` `p` join `unit` `u`) join `supply`) WHERE ((`u`.`id` = `supply`.`unit`) AND (`p`.`expiration` < curdate())) GROUP BY `supply`.`product` ;

-- --------------------------------------------------------

--
-- Structure for view `inventory`
--
DROP TABLE IF EXISTS `inventory`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `inventory`  AS SELECT `supply`.`id` AS `id`, `supply`.`product` AS `product_id`, `supply`.`supply_date` AS `date`, `p`.`name` AS `item`, `c`.`name` AS `category`, `s`.`name` AS `supplier`, `u`.`id` AS `unit_id`, `u`.`name` AS `unit`, `supply`.`quantity` AS `quantity`, `supply`.`expiry_date` AS `expiry_date`, `p`.`serial_number` AS `serial_number`, `p`.`barcode` AS `barcode`, `supply`.`remark` AS `remark` FROM ((((`product` `p` join `supply`) join `supplier` `s`) join `unit` `u`) join `category` `c`) WHERE ((`supply`.`product` = `p`.`id`) AND (`supply`.`supplier` = `s`.`id`) AND (`supply`.`unit` = `u`.`id`) AND (`p`.`category` = `c`.`id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `stock_level`
--
DROP TABLE IF EXISTS `stock_level`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `stock_level`  AS SELECT `p`.`id` AS `id`, `i`.`item` AS `name`, `p`.`serial_number` AS `serial_number`, `p`.`isbn` AS `isbn`, `p`.`threshold` AS `threshold`, `i`.`quantity` AS `quantity`, (`i`.`quantity` - `p`.`threshold`) AS `quantity_below`, `p`.`reorder_url` AS `reorder_url`, `p`.`reorder_status` AS `reorder_status` FROM (`inventory` `i` join `product` `p`) WHERE (`i`.`product_id` = `p`.`id`) GROUP BY `p`.`name` ;

-- --------------------------------------------------------

--
-- Structure for view `supply_report`
--
DROP TABLE IF EXISTS `supply_report`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `supply_report`  AS SELECT `supply`.`id` AS `id`, `p`.`name` AS `item`, `s`.`name` AS `supplier`, `u`.`name` AS `unit`, `supply`.`quantity` AS `quantity`, `supply`.`serial_number` AS `serial_number`, `supply`.`isbn` AS `isbn`, `supply`.`barcode` AS `barcode`, `supply`.`remark` AS `remark`, `supply`.`supply_date` AS `supply_date` FROM (((`product` `p` join `supply`) join `supplier` `s`) join `unit` `u`) WHERE ((`supply`.`product` = `p`.`id`) AND (`supply`.`supplier` = `s`.`id`) AND (`supply`.`unit` = `u`.`id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `transfer_details`
--
DROP TABLE IF EXISTS `transfer_details`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `transfer_details`  AS SELECT `t`.`product_id` AS `id`, `p`.`name` AS `product`, `l`.`name` AS `location`, `c`.`name` AS `custodian`, `t`.`date_moved` AS `date_moved`, `t`.`date_expected` AS `date_expected`, `u`.`name` AS `auth`, `t`.`quantity` AS `quantity`, `unit`.`name` AS `unit` FROM (((((`transfer` `t` join `product` `p`) join `location` `l`) join `custodian` `c`) join `user` `u`) join `unit`) WHERE ((`t`.`product_id` = `p`.`id`) AND (`t`.`location_id` = `l`.`id`) AND (`t`.`custodian_id` = `c`.`id`) AND (`t`.`unit_id` = `unit`.`id`) AND (`t`.`user_id` = `u`.`id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `transfer_report`
--
DROP TABLE IF EXISTS `transfer_report`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `transfer_report`  AS SELECT `transfer`.`id` AS `id`, `p`.`name` AS `product`, `p`.`serial_number` AS `serial_number`, `p`.`isbn` AS `isbn`, `p`.`barcode` AS `barcode`, `cat`.`name` AS `category`, `l`.`name` AS `location`, `c`.`name` AS `custodian`, `transfer`.`date_moved` AS `date_moved`, `transfer`.`date_expected` AS `date_expected`, `u`.`name` AS `unit`, `transfer`.`quantity` AS `quantity` FROM (((((`product` `p` join `location` `l`) join `transfer`) join `custodian` `c`) join `unit` `u`) join `category` `cat`) WHERE ((`p`.`id` = `transfer`.`product_id`) AND (`l`.`id` = `transfer`.`location_id`) AND (`c`.`id` = `transfer`.`custodian_id`) AND (`u`.`id` = `transfer`.`user_id`) AND (`cat`.`id` = `p`.`category`)) ;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
