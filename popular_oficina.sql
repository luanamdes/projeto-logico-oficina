-- Popular tabela Client
INSERT INTO Client (FirstName, Minit, LastName, DateOfBirth, Gender, CPF, Address, Phone, Email) VALUES
('João', 'A', 'Silva', '1985-03-15', 'M', '12345678901', 'Rua A, 100', '11999990001', 'joao.silva@email.com'),
('Maria', 'B', 'Oliveira', '1990-07-22', 'F', '12345678902', 'Rua B, 200', '11999990002', 'maria.oliveira@email.com'),
('Carlos', 'C', 'Souza', '1978-11-10', 'M', '12345678903', 'Rua C, 300', '11999990003', 'carlos.souza@email.com'),
('Ana', 'D', 'Lima', '1995-01-05', 'F', '12345678904', 'Rua D, 400', '11999990004', 'ana.lima@email.com'),
('Pedro', 'E', 'Santos', '1982-09-09', 'M', '12345678905', 'Rua E, 500', '11999990005', 'pedro.santos@email.com'),
('Fernanda', 'F', 'Costa', '1988-04-18', 'F', '12345678906', 'Rua F, 600', '11999990006', 'fernanda.costa@email.com');

-- Popular tabela Vehicle
INSERT INTO Vehicle (Plate, Brand, Model, Year, Client_idClient) VALUES
('ABC1234', 'Toyota', 'Corolla', 2018, 1),
('XYZ5678', 'Honda', 'Civic', 2020, 2),
('DEF3456', 'Ford', 'Focus', 2016, 3),
('GHI7890', 'Chevrolet', 'Onix', 2019, 4),
('JKL2345', 'Volkswagen', 'Golf', 2017, 5),
('MNO6789', 'Hyundai', 'HB20', 2021, 6);

-- Popular tabela Team
INSERT INTO Team (TeamName) VALUES
('Equipe A'),
('Equipe B'),
('Equipe C'),
('Equipe D'),
('Equipe E'),
('Equipe F');

-- Popular tabela Mechanic
INSERT INTO Mechanic (FirstName, Minit, LastName, Phone, Address, Specialty, Team_idTeam) VALUES
('Rafael', 'G', 'Pereira', '11988880001', 'Rua Mecânica, 1', 'Motor', 1),
('Lucas', 'H', 'Almeida', '11988880002', 'Rua Mecânica, 2', 'Transmissão', 2),
('Juliana', 'I', 'Fernandes', '11988880003', 'Rua Mecânica, 3', 'Freios', 3),
('Marcos', 'J', 'Gonçalves', '11988880004', 'Rua Mecânica, 4', 'Suspensão', 4),
('Patrícia', 'K', 'Ramos', '11988880005', 'Rua Mecânica, 5', 'Elétrica', 5),
('Thiago', 'L', 'Martins', '11988880006', 'Rua Mecânica, 6', 'Diagnóstico', 6);

-- Popular tabela WorkOrder
INSERT INTO WorkOrder (IssueDate, CompletionDate, TotalPrice, Status, Vehicle_idVehicle, Team_idTeam, Notes) VALUES
('2025-01-10', '2025-01-15', 1200.00, 'Completed', 1, 1, 'Troca de embreagem'),
('2025-01-20', '2025-01-25', 800.00, 'Completed', 2, 2, 'Troca de freios'),
('2025-02-01', NULL, 0, 'In Progress', 3, 3, 'Revisão geral'),
('2025-02-05', '2025-02-08', 1500.00, 'Completed', 4, 4, 'Troca de suspensão'),
('2025-02-10', NULL, 0, 'Open', 5, 5, 'Problema elétrico'),
('2025-02-12', '2025-02-14', 600.00, 'Completed', 6, 6, 'Troca de óleo e filtros');

-- Popular tabela Payment
INSERT INTO Payment (WorkOrder_idWorkOrder, Amount, Method, PaymentDate, PaymentStatus) VALUES
(1, 1200.00, 'Pix', '2025-01-15', 'Paid'),
(2, 800.00, 'Cartão', '2025-01-25', 'Paid'),
(3, 300.00, 'Boleto', '2025-02-02', 'Partial'),
(4, 1500.00, 'Pix', '2025-02-08', 'Paid'),
(5, 0.00, 'Boleto', '2025-02-10', 'Pending'),
(6, 600.00, 'Cartão', '2025-02-14', 'Paid');

-- Popular tabela Service
INSERT INTO Service (Description, Category, EstimatedTime, LaborPrice) VALUES
('Troca de óleo', 'Manutenção', 2, 150.00),
('Revisão completa', 'Manutenção', 8, 800.00),
('Troca de freios', 'Segurança', 3, 400.00),
('Troca de suspensão', 'Suspensão', 6, 700.00),
('Troca de embreagem', 'Transmissão', 7, 1000.00),
('Diagnóstico elétrico', 'Elétrica', 4, 500.00);

-- Popular tabela WOIncludesService
INSERT INTO WOIncludesService (WorkOrder_idWorkOrder, Service_idService, Quantity) VALUES
(1, 5, 1),
(2, 3, 1),
(3, 2, 1),
(4, 4, 1),
(5, 6, 1),
(6, 1, 1);

-- Popular tabela Part
INSERT INTO Part (Description, UnitPrice) VALUES
('Filtro de óleo', 50.00),
('Pastilha de freio', 200.00),
('Amortecedor', 350.00),
('Embreagem', 800.00),
('Bateria', 600.00),
('Filtro de ar', 70.00);

-- Popular tabela WOUsesPart
INSERT INTO WOUsesPart (WorkOrder_idWorkOrder, Part_idPart, Quantity) VALUES
(1, 4, 1),
(2, 2, 1),
(3, 1, 1),
(4, 3, 2),
(5, 5, 1),
(6, 6, 1);

-- Popular tabela Supplier
INSERT INTO Supplier (CompanyName, Address, Phone, Email) VALUES
('Auto Peças Ltda', 'Av. Central, 1000', '11333330001', 'contato@autopecas.com'),
('MecParts', 'Rua das Indústrias, 200', '11333330002', 'vendas@mecparts.com'),
('TopCar Peças', 'Rua do Comércio, 300', '11333330003', 'suporte@topcar.com'),
('OficinaSupplies', 'Av. Brasil, 400', '11333330004', 'contato@oficinasupplies.com'),
('MotorParts', 'Rua Mecânica, 500', '11333330005', 'vendas@motorparts.com'),
('Peças Rápidas', 'Rua Acelera, 600', '11333330006', 'contato@pecasrapidas.com');

-- Popular tabela SupplierProvidesPart
INSERT INTO SupplierProvidesPart (Supplier_idSupplier, Part_idPart) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6);

-- Popular tabela Stock
INSERT INTO Stock (Quantity, Location) VALUES
(50, 'Depósito A'),
(30, 'Depósito B'),
(20, 'Depósito C'),
(40, 'Depósito D'),
(25, 'Depósito E'),
(15, 'Depósito F');

-- Popular tabela PartInStock
INSERT INTO PartInStock (Part_idPart, Stock_idStock) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6);
