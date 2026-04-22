create database store_management;
use store_management;

create table Regions(
	regionId int primary key auto_increment,
    regionName varchar(30)
);

create table Stores(
	storeId int primary key auto_increment,
    storeName varchar(30),
    regionId int,
    foreign key (regionId) references Regions(regionId)
);

create table Staffs(
	staffId int primary key auto_increment,
    fullName varchar(50),
    storeId int,
    foreign key (storeId) references Stores(storeId)
);

INSERT INTO Regions (regionId, regionName)
VALUES 
(1, 'Miền Bắc'),
(2, 'Miền Nam');

INSERT INTO Stores (storeId, storeName, regionId)
VALUES 
(101, 'CH Hà Nội', 1),
(102, 'CH HCM', 2);

INSERT INTO Staffs (staffId, fullName, storeId)
VALUES 
(1001, 'Nguyen Van A', 101),
(1002, 'Tran Thi B', 101),
(1003, 'Le Van C', 102);

select fullName Name
from Staffs
where storeId in (select storeId
from Stores 
where regionId in (select regionId 
from Regions
where regionName like 'Miền Bắc'));

