USE AirCargoAnalytics;
GO
USE AirCargoAnalytics;
GO

CREATE TABLE CargoShipmentQuality
(
    Shipment_Process_ID INT PRIMARY KEY,
    Incoming_Leg_Count INT,
    Missing_Process_ID_Flag BIT,
    Duplicate_Process_ID_Flag BIT,
    Invalid_Leg_Count_Flag BIT,
    Missing_Outgoing_Leg_Flag BIT,
    Invalid_Hop_Count_Flag BIT,
    Invalid_Airport_ID_Flag BIT,
    Negative_Duration_Flag BIT,
    Missing_Expected_Incoming_Leg_Flag BIT,
    Unexpected_Extra_Leg_Flag BIT,
    Data_Quality_Issue_Flag BIT,
    Shipment_Data_Quality_Status VARCHAR(30)
);
GO

  