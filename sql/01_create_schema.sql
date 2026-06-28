-- Bearcat Holdings Property Management Database
-- Generated from MySQL Workbench physical model for local/demo setup.
-- Review before production use; this is an academic project schema.

CREATE DATABASE IF NOT EXISTS term_project;
USE term_project;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `legal_document`;
DROP TABLE IF EXISTS `listing`;
DROP TABLE IF EXISTS `paymentmethod`;
DROP TABLE IF EXISTS `PaymentPurpose`;
DROP TABLE IF EXISTS `vendor_has_address`;
DROP TABLE IF EXISTS `party`;
DROP TABLE IF EXISTS `address`;
DROP TABLE IF EXISTS `organization`;
DROP TABLE IF EXISTS `vendor`;
DROP TABLE IF EXISTS `inspection`;
DROP TABLE IF EXISTS `pmc_office`;
DROP TABLE IF EXISTS `pmc_employee`;
DROP TABLE IF EXISTS `payment_transaction`;
DROP TABLE IF EXISTS `contract`;
DROP TABLE IF EXISTS `property`;
DROP TABLE IF EXISTS `rental_agreement`;
DROP TABLE IF EXISTS `tenant`;
DROP TABLE IF EXISTS `customer`;
DROP TABLE IF EXISTS `person`;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE `person` (
  `partyId` INT NOT NULL,
  `firstName` VARCHAR(100) NOT NULL,
  `middleName` VARCHAR(100),
  `lastName` VARCHAR(100) NOT NULL,
  `dateOfBirth` DATE NOT NULL,
  `emailAddress` VARCHAR(255) NOT NULL,
  `phoneNumber` VARCHAR(20) NOT NULL,
  `idType` VARCHAR(100) NOT NULL,
  `idNumber` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`partyId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `customer` (
  `partyId` INT NOT NULL,
  PRIMARY KEY (`partyId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `tenant` (
  `partyId` INT NOT NULL,
  `screeningStatus` VARCHAR(100),
  PRIMARY KEY (`partyId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `rental_agreement` (
  `legalDocumentId` INT NOT NULL,
  `propertyId` INT NOT NULL,
  `tenantPartyId` INT NOT NULL,
  `renewalOption` VARCHAR(100) NOT NULL,
  `totalCost` FLOAT NOT NULL,
  PRIMARY KEY (`legalDocumentId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `property` (
  `propertyId` INT NOT NULL,
  `propertyValue` FLOAT NOT NULL,
  `status` VARCHAR(45) NOT NULL,
  `title` VARCHAR(100) NOT NULL,
  `weeklyRentingCost` FLOAT NOT NULL,
  `images` BLOB NOT NULL,
  `description` MEDIUMTEXT NOT NULL,
  `vendorPreference` VARCHAR(45),
  `numOfBeds` INT,
  `numOfBaths` INT,
  `propertySize` FLOAT,
  `addressId` INT NOT NULL,
  `customerPartyId` INT NOT NULL,
  PRIMARY KEY (`propertyId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `contract` (
  `legalDocumentId` INT NOT NULL,
  `propertyId` INT NOT NULL,
  `officeId` INT NOT NULL,
  `feeType` VARCHAR(100) NOT NULL,
  `fee` FLOAT NOT NULL,
  PRIMARY KEY (`legalDocumentId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `payment_transaction` (
  `transactionId` INT NOT NULL,
  `type` VARCHAR(100) NOT NULL,
  `timestamp` DATETIME NOT NULL,
  `amount` FLOAT NOT NULL,
  `paymentPurposeId` INT NOT NULL,
  `paymentMethodId` INT NOT NULL,
  `legalDocumentId` INT NOT NULL,
  PRIMARY KEY (`transactionId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `pmc_employee` (
  `partyId` INT NOT NULL,
  `officeId` INT NOT NULL,
  `role` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`partyId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `pmc_office` (
  `officeId` INT NOT NULL,
  `officeName` VARCHAR(255) NOT NULL,
  `phoneNumber` VARCHAR(20) NOT NULL,
  `emailAddress` VARCHAR(255) NOT NULL,
  `addressId` INT NOT NULL,
  PRIMARY KEY (`officeId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `inspection` (
  `inspectionId` INT NOT NULL,
  `propertyId` INT NOT NULL,
  `vendorId` INT NOT NULL,
  `timestamp` DATETIME NOT NULL,
  `result` VARCHAR(100),
  `notes` MEDIUMTEXT,
  `status` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`inspectionId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `vendor` (
  `vendorId` INT NOT NULL,
  `name` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`vendorId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `organization` (
  `organizationId` INT NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `emailAddress` VARCHAR(255) NOT NULL,
  `phoneNumber` VARCHAR(20) NOT NULL,
  `idType` VARCHAR(100) NOT NULL,
  `idNumber` VARCHAR(255) NOT NULL,
  `partyId` INT NOT NULL,
  PRIMARY KEY (`organizationId`, `partyId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `address` (
  `addressId` INT NOT NULL,
  `street_one` VARCHAR(255) NOT NULL,
  `street_two` VARCHAR(255),
  `city` VARCHAR(100) NOT NULL,
  `state` VARCHAR(100) NOT NULL,
  `country` VARCHAR(100) NOT NULL,
  `zipcode` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`addressId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `party` (
  `partyId` INT NOT NULL,
  PRIMARY KEY (`partyId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `vendor_has_address` (
  `vendorId` INT NOT NULL,
  `address_addressId` INT NOT NULL,
  `fromdate` DATETIME,
  `todate` DATETIME,
  PRIMARY KEY (`vendorId`, `address_addressId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `PaymentPurpose` (
  `paymentPurposeId` INT NOT NULL AUTO_INCREMENT,
  `purpose` VARCHAR(45),
  PRIMARY KEY (`paymentPurposeId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `paymentmethod` (
  `paymentMethodId` INT NOT NULL,
  `method` VARCHAR(45),
  PRIMARY KEY (`paymentMethodId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `listing` (
  `listingId` INT NOT NULL,
  `dateListing` VARCHAR(45),
  `listingprice` VARCHAR(45),
  `propertyId` INT NOT NULL,
  `pmcEmployeePartyId` INT NOT NULL,
  PRIMARY KEY (`listingId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `legal_document` (
  `legalDocumentId` INT NOT NULL,
  `startDate` DATE NOT NULL,
  `endDate` DATE NOT NULL,
  PRIMARY KEY (`legalDocumentId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Foreign key constraints
ALTER TABLE `person`
  ADD CONSTRAINT `fk_person_party1` FOREIGN KEY (`partyId`)
  REFERENCES `party` (`partyId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `customer`
  ADD CONSTRAINT `fk_customer_party1` FOREIGN KEY (`partyId`)
  REFERENCES `party` (`partyId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `tenant`
  ADD CONSTRAINT `fk_tenant_party1` FOREIGN KEY (`partyId`)
  REFERENCES `party` (`partyId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `rental_agreement`
  ADD CONSTRAINT `propertyId` FOREIGN KEY (`propertyId`)
  REFERENCES `property` (`propertyId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `rental_agreement`
  ADD CONSTRAINT `fk_rental_agreement_legal_document1` FOREIGN KEY (`legalDocumentId`)
  REFERENCES `legal_document` (`legalDocumentId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `rental_agreement`
  ADD CONSTRAINT `fk_rental_agreement_tenant1` FOREIGN KEY (`tenantPartyId`)
  REFERENCES `tenant` (`partyId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `property`
  ADD CONSTRAINT `fk_property_address1` FOREIGN KEY (`addressId`)
  REFERENCES `address` (`addressId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `property`
  ADD CONSTRAINT `fk_property_customer1` FOREIGN KEY (`customerPartyId`)
  REFERENCES `customer` (`partyId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `contract`
  ADD CONSTRAINT `fk_contract_property1` FOREIGN KEY (`propertyId`)
  REFERENCES `property` (`propertyId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `contract`
  ADD CONSTRAINT `officeId` FOREIGN KEY (`officeId`)
  REFERENCES `pmc_office` (`officeId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `contract`
  ADD CONSTRAINT `fk_contract_legal_document1` FOREIGN KEY (`legalDocumentId`)
  REFERENCES `legal_document` (`legalDocumentId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `payment_transaction`
  ADD CONSTRAINT `fk_payment_transaction_PaymentPurpose1` FOREIGN KEY (`paymentPurposeId`)
  REFERENCES `PaymentPurpose` (`paymentPurposeId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `payment_transaction`
  ADD CONSTRAINT `fk_payment_transaction_paymentmethod1` FOREIGN KEY (`paymentMethodId`)
  REFERENCES `paymentmethod` (`paymentMethodId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `payment_transaction`
  ADD CONSTRAINT `fk_payment_transaction_legal_document1` FOREIGN KEY (`legalDocumentId`)
  REFERENCES `legal_document` (`legalDocumentId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `pmc_employee`
  ADD CONSTRAINT `fk_pmc_employee_pmc_office1` FOREIGN KEY (`officeId`)
  REFERENCES `pmc_office` (`officeId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `pmc_employee`
  ADD CONSTRAINT `fk_pmc_employee_party1` FOREIGN KEY (`partyId`)
  REFERENCES `party` (`partyId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `pmc_office`
  ADD CONSTRAINT `fk_pmc_office_address1` FOREIGN KEY (`addressId`)
  REFERENCES `address` (`addressId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `inspection`
  ADD CONSTRAINT `fk_inspection_property1` FOREIGN KEY (`propertyId`)
  REFERENCES `property` (`propertyId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `inspection`
  ADD CONSTRAINT `vendorId` FOREIGN KEY (`vendorId`)
  REFERENCES `vendor` (`vendorId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `organization`
  ADD CONSTRAINT `fk_organization_party1` FOREIGN KEY (`partyId`)
  REFERENCES `party` (`partyId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `vendor_has_address`
  ADD CONSTRAINT `fk_vendor_has_address_vendor1` FOREIGN KEY (`vendorId`)
  REFERENCES `vendor` (`vendorId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `vendor_has_address`
  ADD CONSTRAINT `fk_vendor_has_address_address1` FOREIGN KEY (`address_addressId`)
  REFERENCES `address` (`addressId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `listing`
  ADD CONSTRAINT `fk_listing_property1` FOREIGN KEY (`propertyId`)
  REFERENCES `property` (`propertyId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `listing`
  ADD CONSTRAINT `fk_listing_pmc_employee1` FOREIGN KEY (`pmcEmployeePartyId`)
  REFERENCES `pmc_employee` (`partyId`)
  ON DELETE NO ACTION ON UPDATE NO ACTION;
