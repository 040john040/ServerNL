-- Nederlandse FiveM Roleplay Server Database
-- Versie 1.0.0

-- Users table (hoofdgebruikers)
CREATE TABLE IF NOT EXISTS `users` (
    `identifier` VARCHAR(60) NOT NULL,
    `name` VARCHAR(100) NOT NULL,
    `dateofbirth` VARCHAR(10) NOT NULL,
    `bsn` VARCHAR(9) NOT NULL,
    `cash` INT(11) NOT NULL DEFAULT 500,
    `bank` INT(11) NOT NULL DEFAULT 5000,
    `black_money` INT(11) NOT NULL DEFAULT 0,
    `job` TEXT NULL DEFAULT NULL,
    `gang` TEXT NULL DEFAULT NULL,
    `position` TEXT NULL DEFAULT NULL,
    `metadata` LONGTEXT NULL DEFAULT NULL,
    `last_login` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Characters table (multi-character)
CREATE TABLE IF NOT EXISTS `characters` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `firstname` VARCHAR(50) NOT NULL,
    `lastname` VARCHAR(50) NOT NULL,
    `dateofbirth` VARCHAR(10) NOT NULL,
    `bsn` VARCHAR(9) NOT NULL,
    `gender` VARCHAR(1) NOT NULL DEFAULT 'M',
    `nationality` VARCHAR(50) NOT NULL DEFAULT 'Nederlands',
    `phone_number` VARCHAR(10) NULL DEFAULT NULL,
    `iban` VARCHAR(18) NULL DEFAULT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Jobs table
CREATE TABLE IF NOT EXISTS `jobs` (
    `name` VARCHAR(50) NOT NULL,
    `label` VARCHAR(100) NOT NULL,
    `grades` TEXT NOT NULL,
    `whitelisted` TINYINT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Gangs table
CREATE TABLE IF NOT EXISTS `gangs` (
    `name` VARCHAR(50) NOT NULL,
    `label` VARCHAR(100) NOT NULL,
    `territory` TEXT NULL DEFAULT NULL,
    PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- User Inventory
CREATE TABLE IF NOT EXISTS `user_inventory` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `name` VARCHAR(50) NOT NULL,
    `count` INT(11) NOT NULL DEFAULT 1,
    `slot` INT(11) NOT NULL DEFAULT 1,
    `metadata` TEXT NULL DEFAULT NULL,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Items table
CREATE TABLE IF NOT EXISTS `items` (
    `name` VARCHAR(50) NOT NULL,
    `label` VARCHAR(100) NOT NULL,
    `weight` DECIMAL(5,2) NOT NULL DEFAULT 0.00,
    `rare` TINYINT(1) NOT NULL DEFAULT 0,
    `can_remove` TINYINT(1) NOT NULL DEFAULT 1,
    PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Vehicles table
CREATE TABLE IF NOT EXISTS `owned_vehicles` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `plate` VARCHAR(12) NOT NULL,
    `vehicle` LONGTEXT NOT NULL,
    `type` VARCHAR(20) NOT NULL DEFAULT 'car',
    `garage` VARCHAR(50) NULL DEFAULT NULL,
    `state` TINYINT(1) NOT NULL DEFAULT 0,
    `fuel` INT(11) NOT NULL DEFAULT 100,
    `engine` INT(11) NOT NULL DEFAULT 1000,
    `body` INT(11) NOT NULL DEFAULT 1000,
    PRIMARY KEY (`id`),
    UNIQUE INDEX `plate` (`plate`),
    INDEX `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Housing table
CREATE TABLE IF NOT EXISTS `housing` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `house_id` VARCHAR(50) NOT NULL,
    `owned` TINYINT(1) NOT NULL DEFAULT 0,
    `price` INT(11) NOT NULL DEFAULT 0,
    `mortgage` INT(11) NOT NULL DEFAULT 0,
    `mortgage_remaining` INT(11) NOT NULL DEFAULT 0,
    `keys` TEXT NULL DEFAULT NULL,
    `furniture` LONGTEXT NULL DEFAULT NULL,
    `storage` LONGTEXT NULL DEFAULT NULL,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`),
    INDEX `house_id` (`house_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Banking table
CREATE TABLE IF NOT EXISTS `bank_transactions` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `type` VARCHAR(20) NOT NULL,
    `amount` INT(11) NOT NULL,
    `description` TEXT NOT NULL,
    `balance_after` INT(11) NOT NULL,
    `timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Bedrijven (businesses)
CREATE TABLE IF NOT EXISTS `businesses` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(100) NOT NULL,
    `owner` VARCHAR(60) NOT NULL,
    `type` VARCHAR(50) NOT NULL,
    `balance` INT(11) NOT NULL DEFAULT 0,
    `employees` TEXT NULL DEFAULT NULL,
    `stock` LONGTEXT NULL DEFAULT NULL,
    `coords` TEXT NOT NULL,
    PRIMARY KEY (`id`),
    INDEX `owner` (`owner`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Belastingen (taxes)
CREATE TABLE IF NOT EXISTS `tax_records` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `type` VARCHAR(50) NOT NULL,
    `amount` INT(11) NOT NULL,
    `year` INT(4) NOT NULL,
    `month` INT(2) NOT NULL,
    `paid` TINYINT(1) NOT NULL DEFAULT 0,
    `due_date` DATE NOT NULL,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Facturen (invoices)
CREATE TABLE IF NOT EXISTS `invoices` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `sender` VARCHAR(60) NOT NULL,
    `receiver` VARCHAR(60) NOT NULL,
    `amount` INT(11) NOT NULL,
    `description` TEXT NOT NULL,
    `paid` TINYINT(1) NOT NULL DEFAULT 0,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `due_date` DATE NOT NULL,
    PRIMARY KEY (`id`),
    INDEX `receiver` (`receiver`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Boetes (fines)
CREATE TABLE IF NOT EXISTS `fines` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `issuer` VARCHAR(60) NOT NULL,
    `type` VARCHAR(50) NOT NULL,
    `amount` INT(11) NOT NULL,
    `description` TEXT NOT NULL,
    `paid` TINYINT(1) NOT NULL DEFAULT 0,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Politie records
CREATE TABLE IF NOT EXISTS `police_records` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `type` VARCHAR(20) NOT NULL,
    `date` DATE NOT NULL,
    `description` TEXT NOT NULL,
    `officer` VARCHAR(60) NOT NULL,
    `points` INT(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- MDT Notes (politie)
CREATE TABLE IF NOT EXISTS `mdt_notes` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `author` VARCHAR(60) NOT NULL,
    `note` TEXT NOT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Celstraffen
CREATE TABLE IF NOT EXISTS `jail_records` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `time` INT(11) NOT NULL,
    `reason` TEXT NOT NULL,
    `officer` VARCHAR(60) NOT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `released` TINYINT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Wapens
CREATE TABLE IF NOT EXISTS `weapons` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `weapon` VARCHAR(50) NOT NULL,
    `ammo` INT(11) NOT NULL DEFAULT 0,
    `serial` VARCHAR(20) NOT NULL,
    `registered` TINYINT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`),
    INDEX `serial` (`serial`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Licenties/Vergunningen
CREATE TABLE IF NOT EXISTS `licenses` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `type` VARCHAR(50) NOT NULL,
    `issued_date` DATE NOT NULL,
    `expiry_date` DATE NOT NULL,
    `suspended` TINYINT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Telefoon
CREATE TABLE IF NOT EXISTS `phone_contacts` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `name` VARCHAR(100) NOT NULL,
    `number` VARCHAR(10) NOT NULL,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `phone_messages` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `sender` VARCHAR(10) NOT NULL,
    `receiver` VARCHAR(10) NOT NULL,
    `message` TEXT NOT NULL,
    `timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `read` TINYINT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    INDEX `receiver` (`receiver`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `phone_calls` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `caller` VARCHAR(10) NOT NULL,
    `receiver` VARCHAR(10) NOT NULL,
    `duration` INT(11) NOT NULL DEFAULT 0,
    `timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Social Media (Twitter/Instagram RP)
CREATE TABLE IF NOT EXISTS `social_posts` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `platform` VARCHAR(20) NOT NULL,
    `content` TEXT NOT NULL,
    `image` TEXT NULL DEFAULT NULL,
    `likes` INT(11) NOT NULL DEFAULT 0,
    `timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `platform` (`platform`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Meldkamer (dispatch)
CREATE TABLE IF NOT EXISTS `dispatch_calls` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `caller` VARCHAR(10) NULL DEFAULT NULL,
    `type` VARCHAR(50) NOT NULL,
    `coords` TEXT NOT NULL,
    `description` TEXT NOT NULL,
    `units` TEXT NULL DEFAULT NULL,
    `status` VARCHAR(20) NOT NULL DEFAULT 'open',
    `priority` INT(1) NOT NULL DEFAULT 1,
    `timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Casino
CREATE TABLE IF NOT EXISTS `casino_stats` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `game` VARCHAR(20) NOT NULL,
    `won` INT(11) NOT NULL DEFAULT 0,
    `lost` INT(11) NOT NULL DEFAULT 0,
    `total_played` INT(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Benzinestations
CREATE TABLE IF NOT EXISTS `fuel_stations` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `location` TEXT NOT NULL,
    `fuel_price` DECIMAL(4,2) NOT NULL DEFAULT 2.15,
    `stock` INT(11) NOT NULL DEFAULT 10000,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Logs
CREATE TABLE IF NOT EXISTS `admin_logs` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `admin` VARCHAR(60) NOT NULL,
    `action` VARCHAR(100) NOT NULL,
    `target` VARCHAR(60) NULL DEFAULT NULL,
    `details` TEXT NULL DEFAULT NULL,
    `timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `economy_logs` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `action` VARCHAR(50) NOT NULL,
    `account` VARCHAR(20) NOT NULL,
    `amount` INT(11) NOT NULL,
    `reason` TEXT NULL DEFAULT NULL,
    `timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Whitelist
CREATE TABLE IF NOT EXISTS `whitelist` (
    `identifier` VARCHAR(60) NOT NULL,
    `approved` TINYINT(1) NOT NULL DEFAULT 0,
    `approved_by` VARCHAR(60) NULL DEFAULT NULL,
    `approved_at` TIMESTAMP NULL DEFAULT NULL,
    PRIMARY KEY (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Ban systeem
CREATE TABLE IF NOT EXISTS `bans` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(60) NOT NULL,
    `reason` TEXT NOT NULL,
    `banned_by` VARCHAR(60) NOT NULL,
    `expire` TIMESTAMP NULL DEFAULT NULL,
    `permanent` TINYINT(1) NOT NULL DEFAULT 0,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- INSERT DEFAULT DATA

-- Default Jobs
INSERT INTO `jobs` (`name`, `label`, `grades`, `whitelisted`) VALUES
('werklos', 'Werkloos', '{"0":{"label":"Werkloos","salary":0}}', 0),
('politie', 'Politie', '{"0":{"label":"Aspirant","salary":2500},"1":{"label":"Agent","salary":2800},"2":{"label":"Hoofdagent","salary":3200},"3":{"label":"Brigadier","salary":3600},"4":{"label":"Inspecteur","salary":4200},"5":{"label":"Hoofdinspecteur","salary":4800},"6":{"label":"Commissaris","salary":5500}}', 1),
('ambulance', 'Ambulance', '{"0":{"label":"Stagiair","salary":2200},"1":{"label":"Verpleegkundige","salary":2600},"2":{"label":"Paramedicus","salary":3000},"3":{"label":"Senior Paramedicus","salary":3500},"4":{"label":"Arts","salary":4200},"5":{"label":"Afdelingshoofd","salary":4800}}', 1),
('anwb', 'ANWB', '{"0":{"label":"Stagiair","salary":1800},"1":{"label":"Monteur","salary":2200},"2":{"label":"Senior Monteur","salary":2600},"3":{"label":"Teamleider","salary":3000}}', 0),
('taxi', 'Taxi', '{"0":{"label":"Chauffeur","salary":1600},"1":{"label":"Ervaren Chauffeur","salary":1900}}', 0),
('vuilnisman', 'Vuilnisman', '{"0":{"label":"Vuilnisman","salary":1800},"1":{"label":"Chauffeur","salary":2000}}', 0),
('mijnwerker', 'Mijnwerker', '{"0":{"label":"Mijnwerker","salary":1700}}', 0),
('visser', 'Visser', '{"0":{"label":"Visser","salary":1500}}', 0),
('boswachter', 'Boswachter', '{"0":{"label":"Boswachter","salary":1800}}', 0);

-- Default Gangs
INSERT INTO `gangs` (`name`, `label`) VALUES
('none', 'Geen gang'),
('ballas', 'Ballas'),
('families', 'Families'),
('vagos', 'Los Santos Vagos'),
('marabunta', 'Marabunta Grande');

-- Default Items (basis items)
INSERT INTO `items` (`name`, `label`, `weight`) VALUES
('brood', 'Brood', 0.50),
('water', 'Fles Water', 0.50),
('sandwich', 'Sandwich', 0.30),
('hamburger', 'Hamburger', 0.40),
('cola', 'Cola', 0.50),
('bier', 'Bier', 0.50),
('wijn', 'Wijn', 1.00),
('wodka', 'Wodka', 1.00),
('telefoon', 'Telefoon', 0.30),
('portofoon', 'Portofoon', 0.40),
('lockpick', 'Lockpick', 0.20),
('breekijzer', 'Koevoet', 1.50),
('jerrycan', 'Jerrycan', 5.00),
('bandenwisselset', 'Bandenwisselset', 8.00),
('reparatieset', 'Reparatieset', 2.50),
('EHBO_kit', 'EHBO Kit', 1.00),
('wiet', 'Wiet', 0.01),
('wiet_zakje', 'Zakje Wiet', 0.05),
('cocaine', 'Cocaine', 0.01),
('meth', 'Meth', 0.01),
('xtc', 'XTC Pil', 0.005);
