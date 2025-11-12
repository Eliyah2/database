-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Gegenereerd op: 12 nov 2025 om 10:58
-- Serverversie: 9.1.0
-- PHP-versie: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `musicdb`
--

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `albums`
--

DROP TABLE IF EXISTS `albums`;
CREATE TABLE IF NOT EXISTS `albums` (
  `AlbumId` int NOT NULL,
  `Title` varchar(160) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ArtistId` int DEFAULT NULL,
  PRIMARY KEY (`AlbumId`),
  KEY `ArtistId` (`ArtistId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Gegevens worden geëxporteerd voor tabel `albums`
--

INSERT INTO `albums` (`AlbumId`, `Title`, `ArtistId`) VALUES
(1, 'First Hits', 1),
(2, 'Sample Sounds', 2),
(3, 'Electronic Waves', 3),
(4, 'Acoustic Live', 4),
(5, 'Smooth Jazz', 5);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `artists`
--

DROP TABLE IF EXISTS `artists`;
CREATE TABLE IF NOT EXISTS `artists` (
  `ArtistId` int NOT NULL,
  `Name` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`ArtistId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Gegevens worden geëxporteerd voor tabel `artists`
--

INSERT INTO `artists` (`ArtistId`, `Name`) VALUES
(1, 'The Example Band'),
(2, 'Sample Artist'),
(3, 'Electronica Duo'),
(4, 'Solo Singer'),
(5, 'Jazz Combo');

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `customers`
--

DROP TABLE IF EXISTS `customers`;
CREATE TABLE IF NOT EXISTS `customers` (
  `CustomerId` int NOT NULL,
  `FirstName` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `LastName` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Company` varchar(80) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Address` varchar(70) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `City` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `State` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Country` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `PostalCode` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Phone` varchar(24) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Fax` varchar(24) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Email` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `SupportRepId` int DEFAULT NULL,
  PRIMARY KEY (`CustomerId`),
  KEY `SupportRepId` (`SupportRepId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Gegevens worden geëxporteerd voor tabel `customers`
--

INSERT INTO `customers` (`CustomerId`, `FirstName`, `LastName`, `Company`, `Address`, `City`, `State`, `Country`, `PostalCode`, `Phone`, `Fax`, `Email`, `SupportRepId`) VALUES
(1, 'Eliyah', 'K', 'Student', 'Street 1', 'Town', 'Province', 'Netherlands', '1234AB', '0612345678', '', 'eliyah.impelmans@student.gildeopleidingen.nl', 2),
(2, 'Sara', 'L', 'Company X', 'Street 2', 'Town', 'Province', 'Netherlands', '2345BC', '0612345679', '', 's.l@example.com', 2),
(3, 'Jon', 'D', NULL, 'Street 3', 'Town', 'Province', 'Netherlands', '3456CD', '0612345680', '', 'j.d@example.com', 3);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `employees`
--

DROP TABLE IF EXISTS `employees`;
CREATE TABLE IF NOT EXISTS `employees` (
  `EmployeeId` int NOT NULL,
  `LastName` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `FirstName` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Title` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ReportsTo` int DEFAULT NULL,
  `BirthDate` datetime DEFAULT NULL,
  `HireDate` datetime DEFAULT NULL,
  `Address` varchar(70) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `City` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `State` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Country` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `PostalCode` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Phone` varchar(24) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Fax` varchar(24) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Email` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`EmployeeId`),
  KEY `ReportsTo` (`ReportsTo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Gegevens worden geëxporteerd voor tabel `employees`
--

INSERT INTO `employees` (`EmployeeId`, `LastName`, `FirstName`, `Title`, `ReportsTo`, `BirthDate`, `HireDate`, `Address`, `City`, `State`, `Country`, `PostalCode`, `Phone`, `Fax`, `Email`) VALUES
(1, 'Boss', 'Anna', 'Manager', NULL, '1975-05-10 00:00:00', '2005-06-01 00:00:00', 'Main St 1', 'City', 'State', 'Country', '1000AA', '012345678', '', 'anna@example.com'),
(2, 'Support', 'Ben', 'Support Rep', 1, '1985-03-15 00:00:00', '2010-09-23 00:00:00', 'Side St 2', 'City', 'State', 'Country', '1001BB', '012345679', '', 'ben@example.com'),
(3, 'Tech', 'Clara', 'Technician', 1, '1990-08-20 00:00:00', '2015-01-10 00:00:00', 'Tech Rd 3', 'City', 'State', 'Country', '1002CC', '012345680', '', 'clara@example.com');

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `genres`
--

DROP TABLE IF EXISTS `genres`;
CREATE TABLE IF NOT EXISTS `genres` (
  `GenreId` int NOT NULL,
  `Name` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`GenreId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Gegevens worden geëxporteerd voor tabel `genres`
--

INSERT INTO `genres` (`GenreId`, `Name`) VALUES
(1, 'Rock'),
(2, 'Pop'),
(3, 'Electronic'),
(4, 'Acoustic'),
(5, 'Jazz');

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `invoices`
--

DROP TABLE IF EXISTS `invoices`;
CREATE TABLE IF NOT EXISTS `invoices` (
  `InvoiceId` int NOT NULL,
  `CustomerId` int DEFAULT NULL,
  `InvoiceDate` datetime DEFAULT NULL,
  `BillingAddress` varchar(70) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BillingCity` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BillingState` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BillingCountry` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BillingPostalCode` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Total` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`InvoiceId`),
  KEY `CustomerId` (`CustomerId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Gegevens worden geëxporteerd voor tabel `invoices`
--

INSERT INTO `invoices` (`InvoiceId`, `CustomerId`, `InvoiceDate`, `BillingAddress`, `BillingCity`, `BillingState`, `BillingCountry`, `BillingPostalCode`, `Total`) VALUES
(0, 1, '2025-11-06 14:54:48', 'blah blah', 'brunsum', NULL, NULL, NULL, NULL),
(1, 1, '2025-06-01 10:00:00', 'Street 1', 'Town', 'Province', 'Netherlands', '1234AB', 2.97),
(2, 2, '2025-06-02 11:30:00', 'Street 2', 'Town', 'Province', 'Netherlands', '2345BC', 3.87);

--
-- Triggers `invoices`
--
DROP TRIGGER IF EXISTS `create_job_on_new_invoice`;
DELIMITER $$
CREATE TRIGGER `create_job_on_new_invoice` AFTER INSERT ON `invoices` FOR EACH ROW BEGIN
    INSERT INTO job (
        invoice_id,
        type,
        state,
        log,                 -- Vereist omdat het NO NULL is
        created,             -- ID van de medewerker (als INT)
        createdby            -- Tijdstempel (als INT)
    )
    VALUES (
        NEW.InvoiceId,
        'print',
        'print',
        '',                  -- Lege waarde, pas aan indien nodig
        1,                   -- **LET OP:** Hardgecodeerde medewerker ID.
                             -- Als u de werkelijke ID wilt, moet deze eerst in de 'invoices' tabel staan.
        UNIX_TIMESTAMP(NOW()) -- Converteert de huidige tijd naar een INT (Unix Timestamp)
    );
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `invoice_items`
--

DROP TABLE IF EXISTS `invoice_items`;
CREATE TABLE IF NOT EXISTS `invoice_items` (
  `InvoiceLineId` int NOT NULL,
  `InvoiceId` int DEFAULT NULL,
  `TrackId` int DEFAULT NULL,
  `UnitPrice` decimal(10,2) DEFAULT NULL,
  `Quantity` int DEFAULT NULL,
  PRIMARY KEY (`InvoiceLineId`),
  KEY `InvoiceId` (`InvoiceId`),
  KEY `TrackId` (`TrackId`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Gegevens worden geëxporteerd voor tabel `invoice_items`
--

INSERT INTO `invoice_items` (`InvoiceLineId`, `InvoiceId`, `TrackId`, `UnitPrice`, `Quantity`) VALUES
(1, 1, 1, 0.99, 1),
(2, 1, 3, 0.49, 2),
(3, 2, 4, 1.29, 1),
(4, 2, 5, 1.29, 2);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `job`
--

DROP TABLE IF EXISTS `job`;
CREATE TABLE IF NOT EXISTS `job` (
  `id` int NOT NULL,
  `invoice_id` int NOT NULL,
  `type` varchar(40) NOT NULL,
  `state` enum('print','printed','printing','error','waiting') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `log` varchar(16) NOT NULL,
  `created` int NOT NULL,
  `createdby` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `media_types`
--

DROP TABLE IF EXISTS `media_types`;
CREATE TABLE IF NOT EXISTS `media_types` (
  `MediaTypeId` int NOT NULL,
  `Name` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`MediaTypeId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Gegevens worden geëxporteerd voor tabel `media_types`
--

INSERT INTO `media_types` (`MediaTypeId`, `Name`) VALUES
(1, 'MP3'),
(2, 'WAV'),
(3, 'FLAC');

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `tracks`
--

DROP TABLE IF EXISTS `tracks`;
CREATE TABLE IF NOT EXISTS `tracks` (
  `TrackId` int NOT NULL,
  `Name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `AlbumId` int DEFAULT NULL,
  `MediaTypeId` int DEFAULT NULL,
  `GenreId` int DEFAULT NULL,
  `Composer` varchar(220) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Milliseconds` int DEFAULT NULL,
  `Bytes` int DEFAULT NULL,
  `UnitPrice` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`TrackId`),
  KEY `MediaTypeId` (`MediaTypeId`),
  KEY `AlbumId` (`AlbumId`),
  KEY `GenreId` (`GenreId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Gegevens worden geëxporteerd voor tabel `tracks`
--

INSERT INTO `tracks` (`TrackId`, `Name`, `AlbumId`, `MediaTypeId`, `GenreId`, `Composer`, `Milliseconds`, `Bytes`, `UnitPrice`) VALUES
(1, 'Rock Anthem', 1, 1, 1, 'Composer A', 210000, 5000000, 0.99),
(2, 'Soft Ballad', 1, 1, 2, 'Composer B', 180000, 4200000, 0.99),
(3, 'Sample Intro', 2, 2, 2, 'Composer C', 60000, 800000, 0.49),
(4, 'Electro Beat', 3, 1, 3, 'Composer D', 240000, 6000000, 1.29),
(5, 'Ambient Flow', 3, 3, 3, 'Composer E', 300000, 7000000, 1.29),
(6, 'Acoustic One', 4, 1, 4, 'Composer F', 200000, 4500000, 0.99),
(7, 'Live Track', 4, 2, 4, 'Composer G', 260000, 6200000, 1.49),
(8, 'Jazz Night', 5, 1, 5, 'Composer H', 230000, 5500000, 1.19),
(9, 'Smooth Solo', 5, 1, 5, 'Composer I', 190000, 4300000, 0.99),
(10, 'Bonus Track', 2, 1, 2, 'Composer J', 150000, 3500000, 0.79),
(11, 'Rock Ballad', 1, 1, 1, 'Composer A', 220000, 5100000, 0.99),
(12, 'Pop Hit', 2, 1, 2, 'Composer C', 210000, 4800000, 1.09),
(13, 'Deep House', 3, 1, 3, 'Composer D', 250000, 6400000, 1.29),
(14, 'Chill Vibes', 3, 3, 3, 'Composer E', 270000, 6800000, 1.29),
(15, 'Unplugged', 4, 1, 4, 'Composer F', 205000, 4600000, 0.99),
(16, 'Live Encore', 4, 2, 4, 'Composer G', 280000, 7000000, 1.49),
(17, 'Jazz Standard', 5, 1, 5, 'Composer H', 240000, 5600000, 1.19),
(18, 'Quiet Night', 5, 1, 5, 'Composer I', 180000, 4200000, 0.99),
(19, 'Interlude', 2, 1, 2, 'Composer J', 40000, 500000, 0.49),
(20, 'Hidden Track', 1, 1, 1, 'Composer A', 120000, 3000000, 0.69);

-- --------------------------------------------------------

--
-- Stand-in structuur voor view `v_invoice_details`
-- (Zie onder voor de actuele view)
--
DROP VIEW IF EXISTS `v_invoice_details`;
CREATE TABLE IF NOT EXISTS `v_invoice_details` (
`BillingAddress` varchar(70)
,`BillingCity` varchar(40)
,`BillingCountry` varchar(40)
,`CustomerEmail` varchar(60)
,`CustomerFirstName` varchar(40)
,`CustomerLastName` varchar(20)
,`InvoiceDate` datetime
,`InvoiceId` int
,`InvoiceTotal` decimal(10,2)
,`LineTotal` decimal(20,2)
,`Quantity` int
,`TrackId` int
,`TrackName` varchar(200)
,`UnitPrice` decimal(10,2)
);

-- --------------------------------------------------------

--
-- Structuur voor de view `v_invoice_details`
--
DROP TABLE IF EXISTS `v_invoice_details`;

DROP VIEW IF EXISTS `v_invoice_details`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_invoice_details`  AS SELECT `i`.`InvoiceId` AS `InvoiceId`, `i`.`InvoiceDate` AS `InvoiceDate`, `c`.`FirstName` AS `CustomerFirstName`, `c`.`LastName` AS `CustomerLastName`, `c`.`Email` AS `CustomerEmail`, `i`.`BillingAddress` AS `BillingAddress`, `i`.`BillingCity` AS `BillingCity`, `i`.`BillingCountry` AS `BillingCountry`, `t`.`TrackId` AS `TrackId`, `t`.`Name` AS `TrackName`, `ii`.`UnitPrice` AS `UnitPrice`, `ii`.`Quantity` AS `Quantity`, (`ii`.`UnitPrice` * `ii`.`Quantity`) AS `LineTotal`, `i`.`Total` AS `InvoiceTotal` FROM (((`invoices` `i` join `customers` `c` on((`i`.`CustomerId` = `c`.`CustomerId`))) join `invoice_items` `ii` on((`i`.`InvoiceId` = `ii`.`InvoiceId`))) join `tracks` `t` on((`ii`.`TrackId` = `t`.`TrackId`))) ;

--
-- Beperkingen voor geëxporteerde tabellen
--

--
-- Beperkingen voor tabel `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_ibfk_1` FOREIGN KEY (`CustomerId`) REFERENCES `customers` (`CustomerId`);

--
-- Beperkingen voor tabel `tracks`
--
ALTER TABLE `tracks`
  ADD CONSTRAINT `tracks_ibfk_1` FOREIGN KEY (`AlbumId`) REFERENCES `albums` (`AlbumId`),
  ADD CONSTRAINT `tracks_ibfk_2` FOREIGN KEY (`GenreId`) REFERENCES `genres` (`GenreId`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
