USE AirCargoAnalytics;
GO

SELECT COUNT(*) AS TotalShipments
FROM CargoShipmentQuality;
SELECT COUNT(*) AS TotalCargoEvents
FROM CargoEvents_Import
SELECT
    COUNT(*) AS ShipmentsWithIssues
FROM CargoShipmentQuality
WHERE Data_Quality_Issue_Flag = 1;
SELECT
    Shipment_Data_Quality_Status,
    COUNT(*) AS TotalShipments
FROM CargoShipmentQuality
GROUP BY Shipment_Data_Quality_Status;
SELECT
    Delay_Status,
    COUNT(*) AS TotalEvents
FROM CargoEvents_Import
GROUP BY Delay_Status
ORDER BY TotalEvents DESC;
SELECT TOP 10
    Cargo_Event_ID,
    Event_Name,
    Delay_Minutes
FROM CargoEvents_Import
ORDER BY Delay_Minutes DESC;
SELECT
    Event_Name,
    AVG(Delay_Minutes) AS AverageDelay
FROM CargoEvents_Import
GROUP BY Event_Name
ORDER BY AverageDelay DESC;
SELECT
    On_Time_Flag,
    COUNT(*) AS TotalEvents
FROM CargoEvents_Import
GROUP BY On_Time_Flag;