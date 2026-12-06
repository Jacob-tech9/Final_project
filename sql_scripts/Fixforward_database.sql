CREATE DATABASE IF NOT EXISTS fixforward
    CHARACTER SET utf8mb4;

USE fixforward;


CREATE TABLE IF NOT EXISTS `product_categories` (
	`category_key` BIGINT NOT NULL UNIQUE,
	`item_type` VARCHAR(255) NOT NULL,
	`product_category_id` BIGINT NOT NULL,
	`product_category` VARCHAR(255) NOT NULL,
	PRIMARY KEY(`category_key`)
);


CREATE TABLE IF NOT EXISTS `repair_attempts_with_groups` (
	`id` VARCHAR(255) NOT NULL UNIQUE,
	`category_key` BIGINT NOT NULL,
	`group_key` BIGINT NOT NULL,
	`event_date` DATE NOT NULL,
	`data_provider` VARCHAR(255) NOT NULL,
	`country` VARCHAR(255) NOT NULL,
	`partner_product_category` VARCHAR(255) NOT NULL,
	`brand` VARCHAR(255) NOT NULL,
	`year_of_manufacture` BIGINT,
	`product_age` BIGINT,
	`repair_status` VARCHAR(255) NOT NULL,
	`repair_barrier_if_end_of_life` VARCHAR(255),
	`problem` VARCHAR(255) NOT NULL,
	PRIMARY KEY(`id`)
);


CREATE TABLE IF NOT EXISTS `repair_groups` (
	`group_key` BIGINT NOT NULL UNIQUE,
	`data_provider` VARCHAR(255) NOT NULL,
	`country` VARCHAR(255) NOT NULL,
	`group_identifier` VARCHAR(255) NOT NULL,
	PRIMARY KEY(`group_key`)
);


CREATE TABLE IF NOT EXISTS `supplier_parts_clean` (
	`listing_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT UNIQUE,
	`supplier` VARCHAR(255) NOT NULL,
	`source_page` BIGINT NOT NULL,
	`part_number` BIGINT NOT NULL,
	`price_eur` DECIMAL NOT NULL,
	`stock_status` VARCHAR(255) NOT NULL,
	`listing_text` VARCHAR(255) NOT NULL,
	PRIMARY KEY(`listing_id`)
);


CREATE TABLE IF NOT EXISTS `dim_date` (
	`event_date` DATE NOT NULL UNIQUE,
	`year` BIGINT NOT NULL,
	`quarter` BIGINT NOT NULL,
	`month_number` BIGINT NOT NULL,
	`month_name` VARCHAR(255) NOT NULL,
	`day_name` VARCHAR(255) NOT NULL,
	PRIMARY KEY(`event_date`)
);


ALTER TABLE `repair_attempts_with_groups`
ADD FOREIGN KEY(`category_key`) REFERENCES `product_categories`(`category_key`)
ON UPDATE CASCADE ON DELETE NO ACTION;
ALTER TABLE `repair_attempts_with_groups`
ADD FOREIGN KEY(`group_key`) REFERENCES `repair_groups`(`group_key`)
ON UPDATE CASCADE ON DELETE NO ACTION;
ALTER TABLE `repair_attempts_with_groups`
ADD FOREIGN KEY(`event_date`) REFERENCES `dim_date`(`event_date`)
ON UPDATE CASCADE ON DELETE NO ACTION;