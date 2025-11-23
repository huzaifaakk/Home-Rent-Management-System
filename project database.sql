CREATE TABLE Admins (
    admin_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    password VARCHAR(255) NOT NULL
);
select * from tenants
select * from Owners
select * from PropertyInfo
select* from PropertyAudit

select * from Feedback	

select * from PropertyAudit
-- Recreate Owners table with IDENTITY primary key
CREATE TABLE Owners (
    owner_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    password VARCHAR(255) NOT NULL
);
exec DeleteProperty 5

-- Recreate PropertyInfo table with IDENTITY primary key
CREATE TABLE PropertyInfo (
    property_id INT IDENTITY(1,1) PRIMARY KEY,
    owner_id INT,
    address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    zip_code VARCHAR(10) NOT NULL,
    property_type VARCHAR(50) NOT NULL,
    description TEXT
);


-- Recreate Tenants table with IDENTITY primary key
CREATE TABLE Tenants (
    tenant_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    password VARCHAR(255) NOT NULL
);

-- Recreate Payment table with IDENTITY primary key
CREATE TABLE Payment (
    payment_id INT IDENTITY(1,1) PRIMARY KEY,
    tenant_id INT,
    amount DECIMAL(10, 2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_status VARCHAR(50) NOT NULL
);

-- Recreate Maintenance table with IDENTITY primary key
CREATE TABLE Maintenance (
    maintenance_id INT IDENTITY(1,1) PRIMARY KEY,
    tenant_id INT,
    property_id INT,
    request_date DATE NOT NULL,
    status VARCHAR(50) NOT NULL,
    description TEXT NOT NULL
);

-- Recreate Feedback table with IDENTITY primary key
CREATE TABLE Feedback (
    feedback_id INT IDENTITY(1,1) PRIMARY KEY,
    tenant_id INT,
    feedback_date DATE NOT NULL,
    comments TEXT NOT NULL,
    rating INT CHECK (rating >= 1 AND rating <= 5)
);

-- Recreate RentAdjustment table with IDENTITY primary key
CREATE TABLE RentAdjustment (
    adjustment_id INT IDENTITY(1,1) PRIMARY KEY,
    tenant_id INT,
    property_id INT,
    adjustment_date DATE NOT NULL,
    new_rent_amount DECIMAL(10, 2) NOT NULL
);

-- Recreate OwnerDocuments table with IDENTITY primary key
CREATE TABLE OwnerDocuments (
    document_id INT IDENTITY(1,1) PRIMARY KEY,
    owner_id INT,
    document_type VARCHAR(50) NOT NULL,
    document_path VARCHAR(255) NOT NULL
);

-- Recreate PetInfo table with IDENTITY primary key
CREATE TABLE PetInfo (
    pet_id INT IDENTITY(1,1) PRIMARY KEY,
    tenant_id INT,
    pet_name VARCHAR(100) NOT NULL,
    pet_type VARCHAR(50) NOT NULL,
    breed VARCHAR(100)
);

-- Recreate EmergencyDetails table with IDENTITY primary key
CREATE TABLE EmergencyDetails (
    emergency_id INT IDENTITY(1,1) PRIMARY KEY,
    tenant_id INT,
    contact_name VARCHAR(100) NOT NULL,
    contact_phone VARCHAR(15) NOT NULL,
    relationship VARCHAR(50) NOT NULL
);

-- Recreate Complaints table with IDENTITY primary key
CREATE TABLE Complaints (
    complaint_id INT IDENTITY(1,1) PRIMARY KEY,
    tenant_id INT,
    property_id INT,
    complaint_date DATE NOT NULL,
    description TEXT NOT NULL,
    status VARCHAR(50) NOT NULL
);

-- Recreate ParkingSpaces table with IDENTITY primary key
CREATE TABLE ParkingSpaces (
    parking_id INT IDENTITY(1,1) PRIMARY KEY,
    property_id INT,
    tenant_id INT,
    space_number VARCHAR(50) NOT NULL,
    assigned_date DATE NOT NULL
);

CREATE TABLE Bookings (
    booking_id INT IDENTITY(1,1) PRIMARY KEY,
    tenant_id INT,
    property_id INT,
    booking_date DATE NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(50) NOT NULL,
    FOREIGN KEY (tenant_id) REFERENCES Tenants(tenant_id),
    FOREIGN KEY (property_id) REFERENCES PropertyInfo(property_id)
);
ALTER TABLE PropertyInfo
ADD status VARCHAR(50) NOT NULL DEFAULT 'Available';

ALTER TABLE PropertyInfo ADD CONSTRAINT FK_PropertyInfo_Owner FOREIGN KEY (owner_id) REFERENCES Owners(owner_id);
ALTER TABLE Maintenance ADD CONSTRAINT FK_Maintenance_Tenant FOREIGN KEY (tenant_id) REFERENCES Tenants(tenant_id);
ALTER TABLE Maintenance ADD CONSTRAINT FK_Maintenance_Property FOREIGN KEY (property_id) REFERENCES PropertyInfo(property_id);
ALTER TABLE Payment ADD CONSTRAINT FK_Payment_Tenant FOREIGN KEY (tenant_id) REFERENCES Tenants(tenant_id);
ALTER TABLE RentAdjustment ADD CONSTRAINT FK_RentAdjustment_Tenant FOREIGN KEY (tenant_id) REFERENCES Tenants(tenant_id);
ALTER TABLE RentAdjustment ADD CONSTRAINT FK_RentAdjustment_Property FOREIGN KEY (property_id) REFERENCES PropertyInfo(property_id);
ALTER TABLE OwnerDocuments ADD CONSTRAINT FK_OwnerDocuments_Owner FOREIGN KEY (owner_id) REFERENCES Owners(owner_id);
ALTER TABLE PetInfo ADD CONSTRAINT FK_PetInfo_Tenant FOREIGN KEY (tenant_id) REFERENCES Tenants(tenant_id);
ALTER TABLE EmergencyDetails ADD CONSTRAINT FK_EmergencyDetails_Tenant FOREIGN KEY (tenant_id) REFERENCES Tenants(tenant_id);
ALTER TABLE Complaints ADD CONSTRAINT FK_Complaints_Tenant FOREIGN KEY (tenant_id) REFERENCES Tenants(tenant_id);
ALTER TABLE Complaints ADD CONSTRAINT FK_Complaints_Property FOREIGN KEY (property_id) REFERENCES PropertyInfo(property_id);
ALTER TABLE ParkingSpaces ADD CONSTRAINT FK_ParkingSpaces_Property FOREIGN KEY (property_id) REFERENCES PropertyInfo(property_id);
ALTER TABLE ParkingSpaces ADD CONSTRAINT FK_ParkingSpaces_Tenant FOREIGN KEY (tenant_id) REFERENCES Tenants(tenant_id);

------ ADMIN VIEWS--------
CREATE VIEW AvailableOwnersProperties AS
SELECT 
    PropertyInfo.property_id,
    PropertyInfo.owner_id,
    Owners.name AS owner_name,
    PropertyInfo.address,
    PropertyInfo.city,
    PropertyInfo.state,
    PropertyInfo.zip_code,
    PropertyInfo.property_type,
    PropertyInfo.description,
    PropertyInfo.status
FROM 
    PropertyInfo
JOIN
    Owners ON PropertyInfo.owner_id = Owners.owner_id
WHERE 
    PropertyInfo.status = 'Available';
	select * from AvailableOwnersProperties

CREATE VIEW View_ALLProperties AS
SELECT 
    property_id,
    owner_id,
    address,
    city,
    state,
    zip_code,
    property_type,
    description
FROM PropertyInfo;
select * from View_ALLProperties
CREATE VIEW View_PropertyOwnerPaymentInfo AS
SELECT 
    p.property_id,
    o.owner_id,
    pay.payment_id,
    pay.tenant_id,
    pay.amount,
    pay.payment_date,
    pay.payment_status
FROM 
    PropertyInfo p
INNER JOIN 
    Owners o ON p.owner_id = o.owner_id
INNER JOIN 
    Tenants t ON t.tenant_id = p.property_id
INNER JOIN 
    Payment pay ON t.tenant_id = pay.tenant_id;
INNER JOIN 
    PropertyInfo p ON m.property_id = p.property_id
INNER JOIN 
    Owners o ON p.owner_id = o.owner_id;

	select * from View_AllTenantsWithProperties

	select* from View_MaintenanceWithDetails


CREATE VIEW Vw_AllTenantsWithProperties AS
SELECT 
    t.tenant_id,
    t.name,
    t.email,
    t.phone,
    p.property_id,
    p.property_type,
    p.address,
    p.city,
    p.state,
    p.zip_code
FROM 
    Tenants t
LEFT JOIN 
    Bookings b ON t.tenant_id = b.tenant_id
LEFT JOIN 
    PropertyInfo p ON b.property_id = p.property_id;
	select * from Vw_AllTenantsWithProperties

CREATE VIEW View_MaintenanceWithDetails AS
SELECT 
    m.maintenance_id,
    m.tenant_id,
    m.property_id,
    m.request_date,
    m.status AS maintenance_status,
    m.description AS maintenance_description,
    o.owner_id,
    o.name AS owner_name,
    p.address,
    p.city,
    p.state,
    p.zip_code,
    p.property_type,
    p.description AS property_description
FROM 
    Maintenance m
INNER JOIN 
    PropertyInfo p ON m.property_id = p.property_id
INNER JOIN 
    Owners o ON p.owner_id = o.owner_id;
	select * from View_MaintenanceWithDetails

----------------procedure
CREATE PROCEDURE DeleteProperty
    @property_id INT
AS
BEGIN
    
    IF EXISTS (SELECT 1 FROM PropertyInfo WHERE property_id = @property_id)
    BEGIN
       
        BEGIN TRANSACTION;

        BEGIN TRY
            
            DELETE FROM Bookings WHERE property_id = @property_id;
            DELETE FROM Maintenance WHERE property_id = @property_id;
            DELETE FROM Payment WHERE tenant_id IN (SELECT tenant_id FROM Tenants WHERE tenant_id IN (SELECT tenant_id FROM Bookings WHERE property_id = @property_id));

            DELETE FROM Complaints WHERE property_id = @property_id;

            DELETE FROM RentAdjustment WHERE property_id = @property_id;

            DELETE FROM Utilities WHERE property_id = @property_id;

            DELETE FROM ParkingSpaces WHERE property_id = @property_id;

            DELETE FROM PropertyInfo WHERE property_id = @property_id;

            COMMIT TRANSACTION;
        END TRY
        BEGIN CATCH
            ROLLBACK TRANSACTION;

           
            PRINT 'An error occurred while deleting the property and its related records: ' + ERROR_MESSAGE();
        END CATCH
    END
    ELSE
    BEGIN

        PRINT 'Property ID does not exist.';
    END
END;
CREATE PROCEDURE GetOwnerFeedback
    @owner_id INT
AS
BEGIN
    SELECT 
        P.address,
        T.name AS tenant_name,
        F.feedback_date,
        F.comments,
        F.rating
    FROM 
        PropertyInfo P
        INNER JOIN Tenants T ON P.property_id = T.tenant_id
        INNER JOIN Feedback F ON T.tenant_id = F.tenant_id
    WHERE 
        P.owner_id = @owner_id;
END;

CREATE PROCEDURE UpdateOwnerInfo
    @owner_id INT,
    @name VARCHAR(100),
    @email VARCHAR(100),
    @phone VARCHAR(15),
    @password VARCHAR(255)
AS
BEGIN
    UPDATE Owners
    SET
        name = @name,
        email = @email,
        phone = @phone,
        password = @password
    WHERE
        owner_id = @owner_id;
END;

CREATE PROCEDURE InsertOwnerDocument
    @owner_id INT,
    @document_type VARCHAR(50),
    @document_path VARCHAR(255)
AS
BEGIN
    INSERT INTO OwnerDocuments (owner_id, document_type, document_path)
    VALUES (@owner_id, @document_type, @document_path);
END;

CREATE PROCEDURE InsertOwner
    @name VARCHAR(100),
    @email VARCHAR(100),
    @phone VARCHAR(15),
    @password VARCHAR(255)
AS
BEGIN
    INSERT INTO Owners (name, email, phone, password)
    VALUES (@name, @email, @phone, @password);
END;

select * from OwnerDocuments
select * from Owners

CREATE FUNCTION GetOwnerPropertyFeedback (@OwnerID INT)
RETURNS TABLE
AS
RETURN
(
    SELECT 
        p.property_id,
        f.feedback_id,
        f.feedback_date,
        f.comments,
        f.rating
    FROM 
        PropertyInfo p
    INNER JOIN 
        Feedback f ON p.property_id = f.tenant_id
    WHERE 
        p.owner_id = @OwnerID
);







	

INSERT INTO Admins (name, email, phone, password) VALUES
('Ahmed Ali', 'ahmed.ali@example.com', '03001234567', 'password123'),
('Sara Khan', 'sara.khan@example.com', '03012345678', 'password123'),
('Usman Tariq', 'usman.tariq@example.com', '03023456789', 'password123'),
('Ayesha Noor', 'ayesha.noor@example.com', '03034567890', 'password123'),
('Bilal Saeed', 'bilal.saeed@example.com', '03045678901', 'password123');


INSERT INTO Owners (name, email, phone, password) VALUES
('Farhan Ali', 'farhan.ali@example.com', '03101234567', 'password123'),
('Nadia Hussain', 'nadia.hussain@example.com', '03112345678', 'password123'),
('Rehan Ahmed', 'rehan.ahmed@example.com', '03123456789', 'password123'),
('Samina Khan', 'samina.khan@example.com', '03134567890', 'password123'),
('Zainab Noor', 'zainab.noor@example.com', '03145678901', 'password123');


INSERT INTO PropertyInfo (owner_id, address, city, state, zip_code, property_type, description) VALUES
(1, '123 Clifton Road', 'Karachi', 'Sindh', '75500', 'Apartment', '2 Bed, 2 Bath'),
(2, '456 Gulberg Avenue', 'Lahore', 'Punjab', '54000', 'House', '3 Bed, 3 Bath'),
(3, '789 F-10/3', 'Islamabad', 'Capital', '44000', 'Apartment', '1 Bed, 1 Bath'),
(4, '101 Bahria Town', 'Rawalpindi', 'Punjab', '46000', 'House', '4 Bed, 4 Bath'),
(5, '202 Defence', 'Karachi', 'Sindh', '75500', 'House', '5 Bed, 5 Bath');


INSERT INTO Tenants (name, email, phone, password) VALUES
('Ali Raza', 'ali.raza@example.com', '03201234567', 'password123'),
('Mehwish Khan', 'mehwish.khan@example.com', '03212345678', 'password123'),
('Omer Farooq', 'omer.farooq@example.com', '03223456789', 'password123'),
('Sana Ahmed', 'sana.ahmed@example.com', '03234567890', 'password123'),
('Hina Malik', 'hina.malik@example.com', '03245678901', 'password123');


INSERT INTO Payment (tenant_id, amount, payment_date, payment_status) VALUES
(1, 50000, '2024-01-01', 'Paid'),
(2, 60000, '2024-01-05', 'Paid'),
(3, 45000, '2024-01-10', 'Paid'),
(4, 70000, '2024-01-15', 'Pending'),
(5, 80000, '2024-01-20', 'Paid');


INSERT INTO Maintenance (tenant_id, property_id, request_date, status, description) VALUES
(1, 1, '2024-02-01', 'Pending', 'AC not working'),
(2, 2, '2024-02-05', 'In Progress', 'Water leakage'),
(3, 3, '2024-02-10', 'Completed', 'Paint peeling'),
(4, 4, '2024-02-15', 'Pending', 'Door lock broken'),
(5, 5, '2024-02-20', 'In Progress', 'Geyser not working');


INSERT INTO Feedback (tenant_id, feedback_date, comments, rating) VALUES
(1, '2024-03-01', 'Great service', 5),
(2, '2024-03-05', 'Satisfactory', 4),
(3, '2024-03-10', 'Could be better', 3),
(4, '2024-03-15', 'Not happy', 2),
(5, '2024-03-20', 'Excellent', 5);

INSERT INTO RentAdjustment (tenant_id, property_id, adjustment_date, new_rent_amount) VALUES
(1, 1, '2024-04-01', 55000),
(2, 2, '2024-04-05', 62000),
(3, 3, '2024-04-10', 47000),
(4, 4, '2024-04-15', 72000),
(5, 5, '2024-04-20', 83000);

INSERT INTO OwnerDocuments (owner_id, document_type, document_path) VALUES
(1, 'Lease Agreement', '/docs/lease_agreement_farhan.pdf'),
(2, 'Property Deed', '/docs/property_deed_nadia.pdf'),
(3, 'Maintenance Records', '/docs/maintenance_rehan.pdf'),
(4, 'Insurance Policy', '/docs/insurance_samina.pdf'),
(5, 'Tax Documents', '/docs/tax_zainab.pdf');

INSERT INTO PetInfo (tenant_id, pet_name, pet_type, breed) VALUES
(1, 'Tommy', 'Dog', 'German Shepherd'),
(2, 'Kitty', 'Cat', 'Persian'),
(3, 'Bella', 'Dog', 'Labrador'),
(4, 'Rocky', 'Bird', 'Parrot'),
(5, 'Oscar', 'Cat', 'Siamese');


INSERT INTO EmergencyDetails (tenant_id, contact_name, contact_phone, relationship) VALUES
(1, 'Adeel Raza', '03301234567', 'Brother'),
(2, 'Sara Khan', '03312345678', 'Sister'),
(3, 'Zain Farooq', '03323456789', 'Friend'),
(4, 'Rabia Ahmed', '03334567890', 'Mother'),
(5, 'Ali Malik', '03345678901', 'Father');


INSERT INTO Complaints (tenant_id, property_id, complaint_date, description, status) VALUES
(1, 1, '2024-05-01', 'Noise from construction', 'Pending'),
(2, 2, '2024-05-05', 'Broken window', 'Resolved'),
(3, 3, '2024-05-10', 'Foul smell', 'In Progress'),
(4, 4, '2024-05-15', 'Loud neighbors', 'Pending'),
(5, 5, '2024-05-20', 'Electrical issues', 'Resolved');



CREATE TABLE Bookings (
    booking_id INT IDENTITY(1,1) PRIMARY KEY,
    tenant_id INT,
    property_id INT,
    booking_date DATE NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(50) NOT NULL,
    FOREIGN KEY (tenant_id) REFERENCES Tenants(tenant_id),
    FOREIGN KEY (property_id) REFERENCES PropertyInfo(property_id)
);
select * from Bookings
 

insert into Bookings(tenant_id, property_id, booking_date, start_date, end_date, status)
values(3, 5, '2024-5-4', '2024-9-8', '2025-7-8', 'Occupied') 
 
 ALTER TABLE Utilities ADD CONSTRAINT FK_Utilities_Property FOREIGN KEY (property_id) REFERENCES PropertyInfo(property_id);

 CREATE TABLE Utilities (
    utility_id INT IDENTITY(1,1) PRIMARY KEY,
    property_id INT,
    utility_type VARCHAR(50) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    due_date DATE NOT NULL,
    payment_status VARCHAR(50) NOT NULL
);


CREATE TABLE PropertyAudit (
    audit_id INT IDENTITY(1,1) PRIMARY KEY,
    property_id INT,
    deleted_at DATETIME DEFAULT GETDATE()
);


CREATE TRIGGER trg_PropertyAuditOnDelete
ON PropertyInfo
AFTER DELETE
AS
BEGIN
    INSERT INTO PropertyAudit (property_id)
    SELECT property_id
    FROM deleted;
END;

exec DeleteProperty 4;


select * from PropertyAudit




insert into Maintenance(tenant_id,request_date,status,description)
values (3,'2023-03-09','in progress','rusty stairs')


select * from Maintenance

--Trigger for updating PropertyInfo status when a maintenance request is completed:
	CREATE TRIGGER trg_AfterMaintenanceUpdate
ON Maintenance
AFTER UPDATE
AS
BEGIN
    IF UPDATE(status)
    BEGIN
        UPDATE PropertyInfo
        SET status = 'Available'
        WHERE property_id IN (SELECT property_id FROM inserted WHERE status = 'Completed');
    END;
END;

alter table 