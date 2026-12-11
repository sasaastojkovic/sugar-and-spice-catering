-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 11, 2026 at 08:44 PM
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
-- Database: `sands`
--

-- --------------------------------------------------------

--
-- Table structure for table `korisnik`
--

CREATE TABLE `korisnik` (
  `korisnik_id` int(11) NOT NULL,
  `korisnickoIme` varchar(50) NOT NULL,
  `sifra` varchar(225) NOT NULL,
  `ime` varchar(50) NOT NULL,
  `prezime` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `uloga_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `korisnik`
--

INSERT INTO `korisnik` (`korisnik_id`, `korisnickoIme`, `sifra`, `ime`, `prezime`, `email`, `uloga_id`) VALUES
(1, 'admin', 'admin123', 'Admin', 'Admin', 'admin@admin.com', 3),
(11, 'menadzer1', '1234', 'Milan', 'Menadzer', 'menadzer1@example.com', 2),
(16, 'sasa01', '123', 'Sasa', 'Stojkovic', 'sasa@gmail.com', 1),
(22, 'Stojan', '123', 'Stojan', 'Anic', 'st@gmail.com', 1),
(24, 'lena', '123', 'Lena', 'Savic', 'lena@gmail.com', 1),
(26, 'kaca', '123', 'Kaca', 'Kacic', 'kaca@gmail.com', 1),
(27, 'jovan', '123', 'Jovan', 'Jovic', 'jovan@gmail.com', 1),
(28, 'luka', '123', 'luka', 'lukic', 'luka@gmail.com', 1);

-- --------------------------------------------------------

--
-- Table structure for table `narudzbine`
--

CREATE TABLE `narudzbine` (
  `narudzbina_id` int(11) NOT NULL,
  `korisnik_id` int(11) NOT NULL,
  `proizvod_id` int(11) DEFAULT NULL,
  `datum` timestamp NOT NULL DEFAULT current_timestamp(),
  `tip` enum('proizvod','paket') NOT NULL DEFAULT 'proizvod',
  `paket_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `narudzbine`
--

INSERT INTO `narudzbine` (`narudzbina_id`, `korisnik_id`, `proizvod_id`, `datum`, `tip`, `paket_id`) VALUES
(3, 16, 3, '2025-07-21 09:49:59', 'proizvod', NULL),
(4, 11, 1, '2025-07-21 10:10:00', 'paket', 1),
(5, 16, 7, '2025-07-23 13:50:38', 'proizvod', NULL),
(15, 16, NULL, '2025-07-23 14:00:33', 'paket', 2),
(16, 16, 1, '2025-07-23 14:00:40', 'proizvod', NULL),
(17, 22, NULL, '2025-07-23 14:43:09', 'paket', 2),
(18, 22, 5, '2025-07-23 14:43:13', 'proizvod', NULL),
(19, 24, 11, '2025-07-25 21:08:33', 'proizvod', NULL),
(20, 24, NULL, '2025-07-25 21:08:38', 'paket', 5),
(22, 26, 12, '2025-07-26 08:04:18', 'proizvod', NULL),
(23, 26, NULL, '2025-07-26 09:53:17', 'paket', 3),
(24, 26, 3, '2025-07-26 09:53:23', 'proizvod', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `paket`
--

CREATE TABLE `paket` (
  `paket_id` int(11) NOT NULL,
  `ime_paketa` varchar(50) NOT NULL,
  `opis_paketa` text DEFAULT NULL,
  `iznos` decimal(10,2) NOT NULL,
  `brojOsoba` int(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `paket`
--

INSERT INTO `paket` (`paket_id`, `ime_paketa`, `opis_paketa`, `iznos`, `brojOsoba`) VALUES
(1, 'Porodični meni', 'Kompletan ručak za celu porodicu. Tradicionalna jela koja svi vole. Uključuje:Musaka,Grilovano povrće,Grčka salata,Krempita\r\n\r\n', 15000.00, 4),
(2, 'Poslovni ručak', 'Pohovani kačkavalj, Losos sa blitvom, Mix salata, Cheesecake', 18000.00, 6),
(3, 'Vegetarijanski paket', 'Falafel, Quinoa salata, Ratatouille, Pita sa jabukama', 9000.00, 3),
(4, 'Rođendanski specijal', 'Mini sendviči, Kiflice sa sirom, Pica, Čokoladna torta', 25000.00, 10),
(5, 'Romantična večera za dvoje', 'Biftek sa pireom, Grilovana paprika i tikvica, Crveno vino, Tiramisu', 7500.00, 2),
(6, 'Vikend porcija', 'Pica, Omlet, Palačinke, Pomfrit, Voćna torta', 10000.00, 2),
(7, 'Koktel grickalice', 'Kanapei, Rolnice sa lososom, Mini tartovi, Voćni ražnjići', 30000.00, 15),
(8, 'Slatki kutak', 'Cheesecake, Schwarzwald torta, Krempita, Tiramisu', 14000.00, 8);

-- --------------------------------------------------------

--
-- Table structure for table `proizvod`
--

CREATE TABLE `proizvod` (
  `proizvod_id` int(11) NOT NULL,
  `ime_proizvoda` varchar(100) NOT NULL,
  `opis` text DEFAULT NULL,
  `cena` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `proizvod`
--

INSERT INTO `proizvod` (`proizvod_id`, `ime_proizvoda`, `opis`, `cena`) VALUES
(1, 'Palačinke', 'Slatke palacinke krem, plazma, banana, sladoled od maline', 250.00),
(2, 'Burger Klasik', 'Klasični bruger meso, onion rings, dresing, paradajz, ajsberg, čedar 200g', 650.00),
(3, 'Čizburger', 'Čizburger junece meso premium, cedar sir, burger sos, kiseli krastavci, ajsberg salata, crveni luk, pomfrit 150g', 500.00),
(4, 'Musaka', 'Tradicionalna musaka sa krompirom i mlevenim mesom', 650.00),
(5, 'Gulaš', 'Domaći gulaš od junećeg mesa sa pire krompirom', 700.00),
(6, 'Pohovani kačkavalj', 'Hrskavi pohovani kačkavalj sa tartar sosom', 550.00),
(7, 'Grčka salata', 'Osvježavajuća salata sa fetom, maslinama i krastavcem', 400.00),
(8, 'Krempita', 'Klasični kremasti desert sa lisnatim testom', 300.00),
(9, 'Voćna torta', 'Lagani biskvit sa šlagom i sezonskim voćem', 450.00),
(10, 'Punjene paprike', 'Paprika punjena mesom i pirinčem u paradajz sosu', 600.00),
(11, 'Sarma', 'Listovi kupusa punjeni mesom i pirinčem, kuvani u sosu', 750.00),
(12, 'Pita sa sirom', 'Tradicionalna domaća pita sa sirom i jajima', 400.00);

-- --------------------------------------------------------

--
-- Table structure for table `uloga`
--

CREATE TABLE `uloga` (
  `uloga_id` int(11) NOT NULL,
  `naziv_uloge` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `uloga`
--

INSERT INTO `uloga` (`uloga_id`, `naziv_uloge`) VALUES
(1, 'korisnik'),
(2, 'menadzer'),
(3, 'admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `korisnik`
--
ALTER TABLE `korisnik`
  ADD PRIMARY KEY (`korisnik_id`),
  ADD UNIQUE KEY `korisnickoIme` (`korisnickoIme`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `uloga_id` (`uloga_id`);

--
-- Indexes for table `narudzbine`
--
ALTER TABLE `narudzbine`
  ADD PRIMARY KEY (`narudzbina_id`),
  ADD KEY `korisnik_id` (`korisnik_id`),
  ADD KEY `proizvod_id` (`proizvod_id`),
  ADD KEY `paket_id` (`paket_id`);

--
-- Indexes for table `paket`
--
ALTER TABLE `paket`
  ADD PRIMARY KEY (`paket_id`);

--
-- Indexes for table `proizvod`
--
ALTER TABLE `proizvod`
  ADD PRIMARY KEY (`proizvod_id`);

--
-- Indexes for table `uloga`
--
ALTER TABLE `uloga`
  ADD PRIMARY KEY (`uloga_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `korisnik`
--
ALTER TABLE `korisnik`
  MODIFY `korisnik_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `narudzbine`
--
ALTER TABLE `narudzbine`
  MODIFY `narudzbina_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `paket`
--
ALTER TABLE `paket`
  MODIFY `paket_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `proizvod`
--
ALTER TABLE `proizvod`
  MODIFY `proizvod_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `uloga`
--
ALTER TABLE `uloga`
  MODIFY `uloga_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `korisnik`
--
ALTER TABLE `korisnik`
  ADD CONSTRAINT `korisnik_ibfk_1` FOREIGN KEY (`uloga_id`) REFERENCES `uloga` (`uloga_id`);

--
-- Constraints for table `narudzbine`
--
ALTER TABLE `narudzbine`
  ADD CONSTRAINT `narudzbine_ibfk_1` FOREIGN KEY (`korisnik_id`) REFERENCES `korisnik` (`korisnik_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `narudzbine_ibfk_2` FOREIGN KEY (`proizvod_id`) REFERENCES `proizvod` (`proizvod_id`),
  ADD CONSTRAINT `narudzbine_ibfk_3` FOREIGN KEY (`paket_id`) REFERENCES `paket` (`paket_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
