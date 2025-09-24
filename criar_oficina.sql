-- Criação do banco de dados para o cenário de Oficina
CREATE DATABASE AutoRepairShop;
USE AutoRepairShop;

-- Criar tabela cliente
CREATE TABLE Client (
idClient INT AUTO_INCREMENT PRIMARY KEY,
FirstName VARCHAR (15),
Minit CHAR (4),
LastName VARCHAR (20),
DateOfBirth DATE,
Gender CHAR (1),
CPF CHAR (11),
Address VARCHAR (100),
Phone CHAR (11),
Email VARCHAR (45),
CONSTRAINT unique_cpf_client UNIQUE (CPF)
);

-- Criar tabela Veículo
CREATE TABLE Vehicle (
idVehicle INT AUTO_INCREMENT PRIMARY KEY,
Plate VARCHAR (45) NOT NULL,
Brand VARCHAR (45),
Model VARCHAR (45),
Year YEAR,
Client_idClient INT NOT NULL,
FOREIGN KEY (Client_idClient) REFERENCES CLient (idClient)
);

-- Criar tabela Equipe
CREATE TABLE Team (
idTeam INT AUTO_INCREMENT PRIMARY KEY,
TeamName VARCHAR (45) NOT NULL
);

-- Criar tabela Mecânico
CREATE TABLE Mechanic (
idMechanic INT AUTO_INCREMENT PRIMARY KEY,
FirstName VARCHAR (15),
Minit CHAR (4),
LastName VARCHAR (20),
Phone CHAR (11),
Address VARCHAR (100),
Specialty VARCHAR (45),
Team_idTeam INT NOT NULL,
FOREIGN KEY (Team_idTeam) REFERENCES Team (idTeam)
);

-- Criar tabela Ordem de Serviço
CREATE TABLE WorkOrder (
idWorkOrder INT AUTO_INCREMENT PRIMARY KEY,
IssueDate DATE NOT NULL,
CompletionDate DATE,
TotalPrice FLOAT,
Status ENUM ('Open', 'In Progress', 'Completed', 'Canceled') DEFAULT 'Open',
Vehicle_idVehicle INT NOT NULL,
Team_idTeam INT NOT NULL,
Notes VARCHAR (255),
FOREIGN KEY (Vehicle_idVehicle) REFERENCES Vehicle (idVehicle),
FOREIGN KEY (Team_idTeam) REFERENCES Team (idTeam)
);

-- Criar tabela Pagamento
CREATE TABLE Payment (
idPayment INT AUTO_INCREMENT PRIMARY KEY,
WorkOrder_idWorkOrder INT NOT NULL,
Amount FLOAT NOT NULL,
Method ENUM ('Boleto', 'Cartão', 'Pix'),
PaymentDate DATE NOT NULL,
PaymentStatus ENUM ('Pending','Paid','Partial') DEFAULT 'Pending',
FOREIGN KEY (WorkOrder_idWorkOrder) REFERENCES WorkOrder (idWorkOrder)
);

-- Criar tabela Serviço
CREATE TABLE Service (
idService INT AUTO_INCREMENT PRIMARY KEY,
Description VARCHAR (45) NOT NULL,
Category VARCHAR (45),
EstimatedTime INT,
LaborPrice FLOAT NOT NULL
);

-- Criar tabela Ordem de Serviço/Serviço
CREATE TABLE WOIncludesService (
WorkOrder_idWorkOrder INT NOT NULL,
Service_idService INT NOT NULL,
Quantity INT NOT NULL,
PRIMARY KEY (WorkOrder_idWorkOrder, Service_idService),
FOREIGN KEY (WorkOrder_idWorkOrder) REFERENCES WorkOrder (idWorkOrder),
FOREIGN KEY (Service_idService) REFERENCES Service (idService)
);

-- Criar tabela Peça
CREATE TABLE Part (
idPart INT AUTO_INCREMENT PRIMARY KEY,
Description VARCHAR (45) NOT NULL,
UnitPrice FLOAT NOT NULL
);

-- Criar tabela Ordem  de Serviço/Peça
CREATE TABLE WOUsesPart (
WorkOrder_idWorkOrder INT NOT NULL,
Part_idPart INT NOT NULL,
Quantity INT NOT NULL,
PRIMARY KEY (WorkOrder_idWorkOrder, Part_idPart),
FOREIGN KEY (WorkOrder_idWorkOrder) REFERENCES WorkOrder (idWorkOrder),
FOREIGN KEY (Part_idPart) REFERENCES Part (idPart)
);

-- Criar tabela Fornecedor
CREATE TABLE Supplier (
idSupplier INT AUTO_INCREMENT PRIMARY KEY,
CompanyName VARCHAR (45) NOT NULL,
Address VARCHAR (100),
Phone VARCHAR (45),
Email VARCHAR (45)
);

-- Criar tabela Fornecedor/Peça
CREATE TABLE SupplierProvidesPart (
Supplier_idSupplier INT NOT NULL,
Part_idPart INT NOT NULL,
PRIMARY KEY (Supplier_idSupplier, Part_idPart),
FOREIGN KEY (Supplier_idSupplier) REFERENCES Supplier (idSupplier),
FOREIGN KEY (Part_idPart) REFERENCES Part (idPart)
);

-- Criar tabela Estoque
CREATE TABLE Stock (
idStock INT AUTO_INCREMENT PRIMARY KEY,
Quantity INT NOT NULL,
Location VARCHAR (45)
);

-- Criar tabela Peça/Estoque
CREATE TABLE PartInStock (
Part_idPart INT NOT NULL,
Stock_idStock INT NOT NULL,
PRIMARY KEY (Part_idPart, Stock_idStock),
FOREIGN KEY (Part_idPart) REFERENCES Part (idPart),
FOREIGN KEY (Stock_idStock) REFERENCES Stock (idStock)
);