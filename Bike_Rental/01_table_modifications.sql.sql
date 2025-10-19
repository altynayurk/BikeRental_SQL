IF DB_ID('BikeRental') IS NULL
BEGIN
    CREATE DATABASE BikeRental;
END
GO

USE BikeRental;
GO

create table [Bicycle]
(
   [Id] int IDENTITY(1,1) not null,
   [Brand] varchar(50)  not null,
   [RentPrice] int not null, 
   primary key(Id)
)

create table [Client]
(
   [Id] int IDENTITY(1,1) not null,
   [Name] varchar(10) not null,
   [Passport] varchar(50) not null,
   [Phone number] varchar(50) not null,
   [Country] varchar(50) not null,
   primary key(Id)
)

create table [Staff]
(
   [Id] int IDENTITY(1,1) not null,
   [Name] varchar(10) not null, 
   [Passport] varchar(50) not null,
   [Date] date not null, 
   primary key(Id)
)

create table [Detail] 
(
   [Id] int IDENTITY(1,1) not null,
   [Brand] varchar(50)  not null,
   [Type] varchar(50) not null, 
   [Name] varchar(50) not null, 
   [Price] int not null,
   primary key(Id) 

)
create table [DetailForBicycle] 
(
   [BicycleId] int not null,
   [DetailId] int not null,
   FOREIGN KEY ([BicycleId]) REFERENCES [Bicycle] ([Id]),
   FOREIGN KEY ([DetailId]) REFERENCES [Detail] ([Id])
)
create table [ServiceBook] 
(
   [BicycleId] int not null,
   [DetailId] int not null,
   [Date] date not null,
   [Price] int not null, 
   [StaffId] int not null,
   FOREIGN KEY ([BicycleId]) REFERENCES [Bicycle] ([Id]),
   FOREIGN KEY ([StaffId]) REFERENCES [Staff] ([Id]),
   FOREIGN KEY ([DetailId]) REFERENCES [Detail] ([Id])
)
create table [RentBook] 
(
   [Id] int IDENTITY(1,1) not null,
   [Date] date not null, 
   [Time] int not null, 
   [Paid] bit not null, 
   [BicycleId] int not null,
   [ClientId] int not null,
   [StaffId] int not null,
   FOREIGN KEY ([BicycleId]) REFERENCES [Bicycle] ([Id]),
   FOREIGN KEY ([StaffId]) REFERENCES [Staff] ([Id]),
   FOREIGN KEY ([ClientId]) REFERENCES [Client] ([Id])
) 
-- 1) 
-- 1. Увеличим длину строковых полей 
ALTER TABLE Client ALTER COLUMN [Name] VARCHAR(50) NOT NULL;
ALTER TABLE Staff ALTER COLUMN [Name] VARCHAR(50) NOT NULL;
ALTER TABLE Bicycle ALTER COLUMN [Brand] VARCHAR(100) NOT NULL;

-- 2. Исправим столбец Phone number → PhoneNumber
EXEC sp_rename 'Client.[Phone number]', 'PhoneNumber', 'COLUMN';

-- 3. Изменим RentPrice и Detail.Price на DECIMAL(10,2)
ALTER TABLE Bicycle ALTER COLUMN RentPrice DECIMAL(10,2) NOT NULL;
ALTER TABLE Detail ALTER COLUMN Price DECIMAL(10,2) NOT NULL;
ALTER TABLE ServiceBook ALTER COLUMN Price DECIMAL(10,2) NOT NULL;
-- 4. Избежать дублирования пар велосипед–деталь
ALTER TABLE DetailForBicycle
ADD CONSTRAINT PK_DetailForBicycle PRIMARY KEY (BicycleId, DetailId);

-- 2) 
INSERT INTO [Bicycle] ([Brand], [RentPrice]) VALUES
('AlmatyBike', 1500),
('AstanaSpeed', 1800),
('NomadWheels', 2200),
('SteppeRide', 1700),
('EcoPedal', 2000);
INSERT INTO [Client] ([Name], [Passport], [PhoneNumber], [Country]) VALUES
('Aruzhan', 'ID1234567', '+7 701 555 1201', 'Kazakhstan'),
('Dias', 'ID9876543', '+7 705 432 1100', 'Kazakhstan'),
('Samat', 'AB7654321', '+996 557 001 223', 'Kyrgyzstan'),
('Ainur', 'KZ9988776', '+7 771 334 2288', 'Kazakhstan'),
('Valeria', 'UZ1122334', '+998 90 556 3344', 'Uzbekistan');
INSERT INTO [Staff] ([Name], [Passport], [Date]) VALUES
('Yerlan', 'ST112233', '2022-03-15'),
('Madina', 'ST223344', '2021-11-02'),
('Alisher', 'ST334455', '2023-06-25'),
('Dana', 'ST445566', '2022-12-12'),
('Arman', 'ST556677', '2020-09-05');
INSERT INTO [Detail] ([Brand], [Type], [Name], [Price]) VALUES
('Shimano', 'Gear', 'Rear Derailleur', 4500),
('Kenda', 'Tire', 'Mountain Tire 26"', 8000),
('Tektro', 'Brake', 'Hydraulic Brake Set', 9500),
('SRAM', 'Chain', '12-Speed Chain', 5200),
('Giant', 'Seat', 'Comfort Saddle', 6000);
INSERT INTO [DetailForBicycle] ([BicycleId], [DetailId]) VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 4),
(4, 5),
(5, 1);
INSERT INTO [ServiceBook] ([BicycleId], [DetailId], [Date], [Price], [StaffId]) VALUES
(1, 1, '2023-07-14', 5000, 1),
(2, 3, '2024-02-20', 8000, 2),
(3, 4, '2024-05-10', 7000, 3),
(4, 5, '2023-11-30', 6500, 4),
(5, 2, '2024-08-22', 6000, 5);
INSERT INTO [RentBook] ([Date], [Time], [Paid], [BicycleId], [ClientId], [StaffId]) VALUES
('2024-09-01', 3, 1, 1, 1, 1),
('2024-09-02', 5, 1, 2, 2, 2),
('2024-09-05', 2, 0, 3, 3, 3),
('2024-09-07', 4, 1, 4, 4, 4),
('2024-09-08', 1, 1, 5, 5, 5);