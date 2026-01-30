-- SQL skripta za inicijalizaciju baze podataka za HotelManagement
CREATE DATABASE IF NOT EXISTS hotel3;
USE hotel3;

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(200),
  email VARCHAR(200) UNIQUE,
  password VARCHAR(255),
  securityQuestion VARCHAR(500),
  answer VARCHAR(200),
  address VARCHAR(200),
  status VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS room (
  roomNo VARCHAR(10) PRIMARY KEY,
  roomType VARCHAR(200),
  bed VARCHAR(200),
  price DECIMAL(10,2),
  status VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS customer (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(200),
  mobileNumber VARCHAR(20),
  nationality VARCHAR(200),
  gender VARCHAR(50),
  email VARCHAR(200),
  idProof VARCHAR(200),
  address VARCHAR(500),
  checkIn DATE,
  roomNo VARCHAR(10),
  bed VARCHAR(200),
  roomType VARCHAR(200),
  pricePerDay DECIMAL(10,2),
  numberOfDaysStay INT,
  totalAmount DECIMAL(10,2),
  checkout DATE,
  FOREIGN KEY (roomNo) REFERENCES room(roomNo)
);

-- Primjer: dodavanje admin usera (lozinka treba biti hashirana u produkciji)
INSERT INTO users (name,email,password,status) VALUES ('Admin','admin@example.com','admin', 'false');

