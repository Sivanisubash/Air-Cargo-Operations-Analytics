USE AirCargoAnalytics;
GO

SELECT COUNT(*) AS Imported_Event_Count
FROM CargoEvents_Import;
SELECT TOP 10 *
FROM CargoEvents_Import;