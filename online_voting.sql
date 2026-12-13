-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 13, 2026 at 02:06 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `online_voting`
--

-- --------------------------------------------------------

--
-- Table structure for table `allvoter`
--

CREATE TABLE `allvoter` (
  `id` int(11) NOT NULL,
  `party_id` int(11) DEFAULT NULL,
  `party_name` varchar(255) DEFAULT NULL,
  `candidate` varchar(255) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `user_name` varchar(255) DEFAULT NULL,
  `user_mobile` varchar(255) DEFAULT NULL,
  `date` varchar(255) DEFAULT NULL,
  `time` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `allvoter`
--

INSERT INTO `allvoter` (`id`, `party_id`, `party_name`, `candidate`, `user_id`, `user_name`, `user_mobile`, `date`, `time`) VALUES
(5, 3, 'Bjp', 'anil sharma', 1, 'example', '1234567890', '25/05/2024', '12:38:50am'),
(6, 84, 'chor party', 'chor hu', 440, 'shobel', '477477477', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `candidate`
--

CREATE TABLE `candidate` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `mobile` bigint(255) DEFAULT NULL,
  `dob` varchar(255) DEFAULT NULL,
  `pimg` varchar(255) DEFAULT NULL,
  `party_name` varchar(255) DEFAULT NULL,
  `party_img` varchar(255) DEFAULT NULL,
  `vote` bigint(255) DEFAULT NULL,
  `menifesto` mediumtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `candidate`
--

INSERT INTO `candidate` (`id`, `name`, `mobile`, `dob`, `pimg`, `party_name`, `party_img`, `vote`, `menifesto`) VALUES
(3, 'anil sharma', 8783784779, '12/04/1985', './candidate/mens-cloth2.webp', 'Bjp', 'candidate/bjp.png', 1, 'Guarantee of service, good governance and poor welfare in the coming five years&Free ration, water and gas connection and zero electricity bill from PM Suryaghar for the next five years.&bjp will come black money from outside india&we will give 15lakh per person'),
(4, 'jayant chaudhry', 9847477438, '05/05/1973', './candidate/mens-cloth2.webp', 'congress', 'candidate/cong.png', 0, ' Environment,Climate Change and Disaster Management&Rural and Urban Development&Saving Democracy, Removing Fear, Restoring Freedom&Senior Citizens, Persons with Disabilities, and LGBTQIA&job,education and sport [8] => Environment,Climate Change and Disaster Management&Rural and Urban Development&Saving Democracy, Removing Fear, Restoring Freedom&Senior Citizens, Persons with Disabilities, and LGBTQIA&job,education and sport ');

-- --------------------------------------------------------

--
-- Table structure for table `position`
--

CREATE TABLE `position` (
  `pid` int(11) NOT NULL,
  `position_name` varchar(255) DEFAULT NULL,
  `seat` bigint(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `position`
--

INSERT INTO `position` (`pid`, `position_name`, `seat`) VALUES
(1, 'prime minister', 543),
(2, 'chief minister', 70);

-- --------------------------------------------------------

--
-- Table structure for table `programer`
--

CREATE TABLE `programer` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `language` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `programer`
--

INSERT INTO `programer` (`id`, `name`, `language`) VALUES
(1, 'mohd kaif', 'php,react,css'),
(2, '', ''),
(3, 'sateesh kausak', 'php,python,c++');

-- --------------------------------------------------------

--
-- Table structure for table `signup`
--

CREATE TABLE `signup` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `mobile` bigint(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `pimg` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT 0,
  `service` varchar(255) DEFAULT 'user',
  `dob` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `signup`
--

INSERT INTO `signup` (`id`, `name`, `mobile`, `password`, `address`, `pimg`, `status`, `service`, `dob`) VALUES
(3, 'fahad saifi', 7847488806, 'fahad123', 'seelampur delhi', './upload/sky.jpg', 0, 'user', '14/03/2002'),
(5, 'aman khan', 9483838247, 'khan', ' mohanpuri maujpur', './upload/download.jpg', 0, 'user', '2002-06-15'),
(8, 'ashif shaikh', 7849499394, 'ashif shaikh', 'jafrabad delhi', './upload/earbuds-prod-5.webp', 0, 'user', '2024-05-16'),
(9, 'mohd kaif', 8368639598, 'kaif', 'Mohanpuri maujpur delhi-110053', './upload/kaif.jpg', 0, 'user', '2002-06-15');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT 'delhi'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`id`, `name`, `city`) VALUES
(121, 'mohd kaif', 'delhi'),
(122, 'mohd ashif', 'mumbai'),
(123, 'akshay kumar', 'delhi'),
(124, 'salman khan', 'mumbai'),
(125, 'sonakshi sinha', 'patna'),
(126, 'neha sharma', 'patna'),
(127, 'mithun chakerbatty', 'kolkata'),
(128, 'mamta banerjee', 'kolkata'),
(129, 'farhan akhtar', 'mumbai'),
(130, 'sarukh khan', 'delhi'),
(131, 'umran khan', 'kashmir'),
(132, 'faheem khan', 'delhi'),
(133, 'amir khan', 'kolkata');

-- --------------------------------------------------------

--
-- Table structure for table `students2`
--

CREATE TABLE `students2` (
  `ID` int(11) NOT NULL,
  `NAME` varchar(20) NOT NULL,
  `AGE` int(11) NOT NULL,
  `city` char(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students2`
--

INSERT INTO `students2` (`ID`, `NAME`, `AGE`, `city`) VALUES
(0, 'salman khan', 56, 'mumbai'),
(1, 'rajeshwar', 34, 'kolkata'),
(2, 'mohd kaif', 24, 'patna'),
(3, 'sateesh kushak', 37, 'punjab'),
(4, 'amir khan', 54, 'lahor'),
(5, 'deleep kumar', 98, 'lukhnow'),
(6, 'hema malin', 78, 'punjab'),
(7, 'aryan khan', 23, 'mumbai'),
(8, 'akshay kumar', 48, 'delhi'),
(9, 'kadir khan', 93, 'up'),
(10, 'rajesh khanna', 88, 'mumbai'),
(11, 'suhana khan', 25, 'mumbai'),
(12, 'farhan akhtar', 38, 'hydrabad'),
(13, 'kaviya maran', 29, 'hydrabad');

-- --------------------------------------------------------

--
-- Table structure for table `test`
--

CREATE TABLE `test` (
  `id` int(11) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `seat` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `test`
--

INSERT INTO `test` (`id`, `title`, `seat`) VALUES
(1, 'A', 14),
(1, 'B', 8),
(1, 'C', 20);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `allvoter`
--
ALTER TABLE `allvoter`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `$user_id` (`user_id`);

--
-- Indexes for table `candidate`
--
ALTER TABLE `candidate`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `mobile` (`mobile`),
  ADD UNIQUE KEY `party_name` (`party_name`);

--
-- Indexes for table `position`
--
ALTER TABLE `position`
  ADD PRIMARY KEY (`pid`),
  ADD UNIQUE KEY `position_name` (`position_name`);

--
-- Indexes for table `programer`
--
ALTER TABLE `programer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `signup`
--
ALTER TABLE `signup`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `mobile` (`mobile`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `students2`
--
ALTER TABLE `students2`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `test`
--
ALTER TABLE `test`
  ADD UNIQUE KEY `title` (`title`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `allvoter`
--
ALTER TABLE `allvoter`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `candidate`
--
ALTER TABLE `candidate`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `position`
--
ALTER TABLE `position`
  MODIFY `pid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `programer`
--
ALTER TABLE `programer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `signup`
--
ALTER TABLE `signup`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=134;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
