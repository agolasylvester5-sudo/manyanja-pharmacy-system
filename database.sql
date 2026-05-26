-- ============================================================
--  Manyanja Pharmacy Management System
--  AI-Generated ICT Project 2026
--  Import: phpMyAdmin → New DB → Import → select this file
-- ============================================================

CREATE DATABASE IF NOT EXISTS manyanja_pharmacy
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE manyanja_pharmacy;

-- Users (plain text passwords)
CREATE TABLE users (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  full_name  VARCHAR(100) NOT NULL,
  username   VARCHAR(50)  NOT NULL UNIQUE,
  password   VARCHAR(255) NOT NULL,
  role       ENUM('Administrator','Pharmacist','Cashier') NOT NULL DEFAULT 'Cashier',
  phone      VARCHAR(20),
  status     ENUM('Active','Inactive') NOT NULL DEFAULT 'Active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Login: admin/manyanja2026 | pharmacist/pharma2026 | cashier/cash2026
INSERT INTO users (full_name,username,password,role,phone) VALUES
('Sylvester Mwangi', 'admin',       'manyanja2026', 'Administrator', '0700100001'),
('Grace Akinyi',     'pharmacist',  'pharma2026',   'Pharmacist',    '0700100002'),
('Brian Ochieng',    'cashier',     'cash2026',     'Cashier',       '0700100003');

-- Suppliers
CREATE TABLE suppliers (
  id             INT AUTO_INCREMENT PRIMARY KEY,
  company_name   VARCHAR(120) NOT NULL,
  contact_name   VARCHAR(100),
  phone          VARCHAR(20),
  email          VARCHAR(100),
  address        TEXT,
  drugs_supplied TEXT,
  created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO suppliers (company_name,contact_name,phone,email,address,drugs_supplied) VALUES
('PharmaCo Ltd',          'James Oduya',    '0701234567','james@pharmaco.co.ke',    'Tom Mboya St, Nairobi CBD',   'Paracetamol, Metformin, Ibuprofen'),
('MedSupply East Africa', 'Susan Wanjiru',  '0702345678','susan@medsupplyea.co.ke', 'Industrial Area, Nairobi',    'Amoxicillin, Omeprazole, Ciprofloxacin'),
('NovaMed Kenya',         'Ali Hassan',     '0703456789','ali@novamed.co.ke',       'Westlands, Nairobi',          'Artemether, Coartem, Quinine'),
('HealthPlus Distributors','Diana Kamau',   '0704567890','diana@healthplus.co.ke',  'Mombasa Road, Nairobi',       'Vitamin C, Zinc, Folic Acid'),
('Cosmos Pharmaceuticals', 'George Otieno', '0705678901','george@cosmos.co.ke',     'Kisumu CBD, Kisumu',          'Metronidazole, Fluconazole, Doxycycline');

-- Drugs
CREATE TABLE drugs (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  drug_name     VARCHAR(150) NOT NULL,
  category      ENUM('Analgesics','Antibiotics','Antifungals','Antivirals','Vitamins','Antacids','Antidiabetics','Antimalarials','Other') NOT NULL DEFAULT 'Other',
  quantity      INT NOT NULL DEFAULT 0,
  unit_price    DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  expiry_date   DATE NOT NULL,
  supplier_id   INT,
  reorder_level INT NOT NULL DEFAULT 10,
  description   TEXT,
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (supplier_id) REFERENCES suppliers(id) ON DELETE SET NULL
) ENGINE=InnoDB;

INSERT INTO drugs (drug_name,category,quantity,unit_price,expiry_date,supplier_id,reorder_level,description) VALUES
('Paracetamol 500mg',     'Analgesics',    200, 5.00,  '2027-06-01',1,30,'Pain and fever relief. Dosage: 1-2 tabs every 6hrs'),
('Ibuprofen 400mg',       'Analgesics',     80,12.00,  '2027-03-15',1,20,'Anti-inflammatory pain reliever'),
('Amoxicillin 500mg',     'Antibiotics',    60,45.00,  '2026-08-30',2,15,'Broad spectrum antibiotic. Full course required'),
('Ciprofloxacin 500mg',   'Antibiotics',    40,55.00,  '2026-11-20',2,10,'Fluoroquinolone antibiotic'),
('Doxycycline 100mg',     'Antibiotics',    30,38.00,  '2026-09-15',5,10,'Tetracycline antibiotic'),
('Metformin 500mg',       'Antidiabetics',  90,18.00,  '2027-12-01',1,15,'Type 2 diabetes management'),
('Glibenclamide 5mg',     'Antidiabetics',  45,22.00,  '2027-05-01',1,10,'Oral hypoglycaemic agent'),
('Artemether 80mg',       'Antimalarials',  15,125.00, '2026-07-30',3,20,'Malaria treatment — acute phase'),
('Coartem 20/120mg',      'Antimalarials',  20,180.00, '2026-10-01',3,15,'Combination antimalarial therapy'),
('Quinine 300mg',         'Antimalarials',   8,95.00,  '2025-12-31',3,10,'Severe malaria treatment'),
('Omeprazole 20mg',       'Antacids',       75,22.00,  '2027-09-15',2,15,'Proton pump inhibitor for acidity'),
('Metronidazole 400mg',   'Antibiotics',    55,18.00,  '2027-01-20',5,15,'Antiprotozoal and antibacterial'),
('Fluconazole 150mg',     'Antifungals',    30,65.00,  '2026-12-15',5,10,'Antifungal — oral thrush, candida'),
('Vitamin C 1000mg',      'Vitamins',      120,12.00,  '2028-01-01',4,25,'Immune system support'),
('Folic Acid 5mg',        'Vitamins',       80, 8.00,  '2027-06-01',4,20,'Essential for prenatal care'),
('Zinc 20mg Tablets',     'Vitamins',       60,10.00,  '2027-08-01',4,15,'Immune and wound healing support'),
('Diclofenac 50mg',       'Analgesics',     50,14.00,  '2026-10-15',1,15,'NSAID for inflammation and pain');

-- Patients
CREATE TABLE patients (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  patient_no  VARCHAR(10) NOT NULL UNIQUE,
  first_name  VARCHAR(60) NOT NULL,
  last_name   VARCHAR(60) NOT NULL,
  age         INT,
  gender      ENUM('Male','Female','Other'),
  phone       VARCHAR(20),
  national_id VARCHAR(20),
  `condition` VARCHAR(200),
  address     TEXT,
  allergies   VARCHAR(200),
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO patients (patient_no,first_name,last_name,age,gender,phone,national_id,`condition`,address,allergies) VALUES
('P001','John',   'Kariuki',  47,'Male',  '0712345678','12345678','Hypertension, Type 2 Diabetes','Kasarani, Nairobi',  'Penicillin'),
('P002','Mary',   'Otieno',   34,'Female','0723456789','23456789','Gestational Diabetes',         'Mombasa Town',      'None'),
('P003','Peter',  'Mwangi',   29,'Male',  '0734567890','34567890','Malaria (recurrent)',           'Kisumu Central',    'Sulfa drugs'),
('P004','Fatuma', 'Hassan',   41,'Female','0745678901','45678901','Peptic Ulcer Disease',          'Mombasa North',     'Aspirin'),
('P005','David',  'Oloo',     55,'Male',  '0756789012','56789012','Chronic Hypertension',         'Eldoret Town',      'None'),
('P006','Agnes',  'Wanjiku',  38,'Female','0767890123','67890123','Type 1 Diabetes',              'Ruiru, Kiambu',     'None'),
('P007','Samuel', 'Njoroge',  23,'Male',  '0778901234','78901234','None',                         'Thika Town',        'None'),
('P008','Esther', 'Auma',     31,'Female','0789012345','89012345','Asthma',                       'Nakuru Town',       'Ibuprofen'),
('P009','Hassan', 'Abdullahi',62,'Male',  '0790123456','90123456','Diabetes, Hypertension',       'Garissa Town',      'Penicillin, Sulfa'),
('P010','Rose',   'Chebet',   27,'Female','0701234567','01234567','Fungal Infection',             'Eldoret North',     'None');

-- Sales
CREATE TABLE sales (
  id           INT AUTO_INCREMENT PRIMARY KEY,
  receipt_no   VARCHAR(15) NOT NULL UNIQUE,
  patient_id   INT NOT NULL,
  drug_id      INT NOT NULL,
  quantity     INT NOT NULL,
  unit_price   DECIMAL(10,2) NOT NULL,
  total_amount DECIMAL(10,2) NOT NULL,
  notes        TEXT,
  served_by    INT NOT NULL,
  sale_date    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  FOREIGN KEY (drug_id)    REFERENCES drugs(id) ON DELETE CASCADE,
  FOREIGN KEY (served_by)  REFERENCES users(id)
) ENGINE=InnoDB;

INSERT INTO sales (receipt_no,patient_id,drug_id,quantity,unit_price,total_amount,notes,served_by,sale_date) VALUES
('REC-0001',1, 6, 30,18.00, 540.00,'Monthly Metformin supply',          1,'2026-01-05 09:15:00'),
('REC-0002',2,15, 60, 8.00, 480.00,'Prenatal folic acid — 2 months',    2,'2026-01-07 10:30:00'),
('REC-0003',3, 9,  1,180.00,180.00,'Malaria treatment — Coartem course',1,'2026-01-10 14:00:00'),
('REC-0004',4,11, 14,22.00, 308.00,'PPI therapy for peptic ulcer',      2,'2026-01-12 11:00:00'),
('REC-0005',5, 1, 20, 5.00, 100.00,'Paracetamol for mild fever',        3,'2026-01-15 08:45:00'),
('REC-0006',6, 7, 30,22.00, 660.00,'Glibenclamide monthly supply',      1,'2026-01-18 09:00:00'),
('REC-0007',7, 3,  7,45.00, 315.00,'Amoxicillin course — chest infection',2,'2026-01-20 13:30:00'),
('REC-0008',8, 2, 10,12.00, 120.00,'Ibuprofen — avoid (Asthma noted)',  1,'2026-01-22 10:15:00'),
('REC-0009',9, 1, 10, 5.00,  50.00,'Paracetamol for general pain',      3,'2026-01-25 16:00:00'),
('REC-0010',10,13, 1,65.00,  65.00,'Fluconazole single dose',           2,'2026-01-28 12:00:00');
