USE AirCargoAnalytics;
GO

SELECT COUNT(*) AS Imported_Shipment_Count
FROM CargoShipmentQuality_Import;
USE AirCargoAnalytics;
GO
USE AirCargoAnalytics;
GO

SELECT
    COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'CargoShipmentQuality_Import'
ORDER BY ORDINAL_POSITION;
SELECT TOP 5 *
FROM CargoShipmentQuality_Import;
USE AirCargoAnalytics;
GO

TRUNCATE TABLE CargoShipmentQuality;
GO

INSERT INTO CargoShipmentQuality
(
    Shipment_Process_ID,
    Incoming_Leg_Count,
    Missing_Process_ID_Flag,
    Duplicate_Process_ID_Flag,
    Invalid_Leg_Count_Flag,
    Missing_Outgoing_Leg_Flag,
    Invalid_Hop_Count_Flag,
    Invalid_Airport_ID_Flag,
    Negative_Duration_Flag,
    Missing_Expected_Incoming_Leg_Flag,
    Unexpected_Extra_Leg_Flag,
    Data_Quality_Issue_Flag,
    Shipment_Data_Quality_Status
)
SELECT
    TRY_CAST(
        TRY_CAST(Shipment_Process_ID AS DECIMAL(18,1))
        AS INT
    ),

    TRY_CAST(
        TRY_CAST(Incoming_Leg_Count AS DECIMAL(18,1))
        AS INT
    ),

    TRY_CAST(
        TRY_CAST(Missing_Process_ID_Flag AS DECIMAL(18,1))
        AS BIT
    ),

    TRY_CAST(
        TRY_CAST(Duplicate_Process_ID_Flag AS DECIMAL(18,1))
        AS BIT
    ),

    TRY_CAST(
        TRY_CAST(Invalid_Leg_Count_Flag AS DECIMAL(18,1))
        AS BIT
    ),

    TRY_CAST(
        TRY_CAST(Missing_Outgoing_Leg_Flag AS DECIMAL(18,1))
        AS BIT
    ),

    TRY_CAST(
        TRY_CAST(Invalid_Hop_Count_Flag AS DECIMAL(18,1))
        AS BIT
    ),

    TRY_CAST(
        TRY_CAST(Invalid_Airport_ID_Flag AS DECIMAL(18,1))
        AS BIT
    ),

    TRY_CAST(
        TRY_CAST(Negative_Duration_Flag AS DECIMAL(18,1))
        AS BIT
    ),

    TRY_CAST(
        TRY_CAST(Missing_Expected_Incoming_Leg_Flag AS DECIMAL(18,1))
        AS BIT
    ),

    0 AS Unexpected_Extra_Leg_Flag,

    TRY_CAST(
        TRY_CAST(Data_Quality_Issue_Flag AS DECIMAL(18,1))
        AS BIT
    ),

    CASE
        WHEN TRY_CAST(
            TRY_CAST(Data_Quality_Issue_Flag AS DECIMAL(18,1))
            AS INT
        ) = 0
        THEN 'Valid'
        ELSE 'Issue Identified'
    END AS Shipment_Data_Quality_Status

FROM CargoShipmentQuality_Import;
GO
SELECT COUNT(*) AS Final_Shipment_Count
FROM CargoShipmentQuality;
SELECT TOP 10 *
FROM CargoShipmentQuality
ORDER BY Shipment_Process_ID;
