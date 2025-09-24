-- Testes extras para explorar o modelo

-- Recuperações simples com SELECT Statement
-- Filtros com WHERE Statement
-- Expressões para gerar atributos derivados
-- Ordenações dos dados com ORDER BY
-- Condições de filtros aos grupos – HAVING Statement
-- Junções entre tabelas para fornecer uma perspectiva mais complexa dos dados

-- Listar todos os clientes
SELECT *
FROM Client;

-- Buscar clientes do sexo masculino
SELECT 
CONCAT (FirstName, ' ', LastName) AS Name,
Gender 
FROM Client
WHERE Gender = 'M';

-- Ordens de serviço que ainda estão abertas
SELECT idWorkOrder,
Status 
FROM WorkOrder
WHERE Status NOT LIKE 'Completed' OR 'Canceled';

-- Somar custos de mão de obra e peças de um pedido
SELECT
wo.idWorkOrder,
SUM(wos.Quantity * s.LaborPrice) AS TotalServiço,
SUM(wop.Quantity * p.UnitPrice) AS TotalPecas,
SUM(wos.Quantity * s.LaborPrice) + SUM(wop.Quantity * p.UnitPrice) AS TotalGeral
FROM WorkOrder AS wo
JOIN WOincludesService AS wos
ON wo.idWorkOrder = wos.WorkOrder_idWorkOrder
JOIN Service AS s
ON wos.Service_idService = s.idService
JOIN wousespart AS wop
ON wo.idWorkOrder = wop.WorkOrder_idWorkOrder
JOIN part as p
ON p.idPart = wop.Part_idPart
GROUP BY wo.idWorkOrder
ORDER BY TotalGeral DESC;

-- Clientes com mais de 1 veículo
SELECT
c.idClient, 
CONCAT('c.FirstName', ' ', 'c.LastName') AS Name,
COUNT(v.idVehicle) AS QteVeiculos
FROM Client c
JOIN Vehicle v ON c.idClient = v.Client_idClient
GROUP BY c.idClient, c.FirstName, c.LastName
HAVING COUNT(v.idVehicle) > 1;