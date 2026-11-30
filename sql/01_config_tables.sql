CREATE SCHEMA config;
GO

CREATE TABLE config.country (
    country_code  CHAR(2)       NOT NULL PRIMARY KEY,
    country_name  NVARCHAR(50)  NOT NULL,
    entsoe_zone   VARCHAR(20)   NOT NULL,
    latitude      DECIMAL(7,4)  NOT NULL,
    longitude     DECIMAL(7,4)  NOT NULL,
    is_enabled    BIT           NOT NULL DEFAULT 1
);

CREATE TABLE config.entsoe_dataset (
    dataset_name  VARCHAR(20)   NOT NULL PRIMARY KEY,
    url_template  VARCHAR(300)  NOT NULL,   -- {zone} se înlocuiește în ADF
    is_enabled    BIT           NOT NULL DEFAULT 1
);

INSERT INTO config.country VALUES
('RO', N'Romania',  '10YRO-TEL------P', 44.43, 26.10, 1),
('HU', N'Hungary',  '10YHU-MAVIR----U', 47.50, 19.04, 0),
('BG', N'Bulgaria', '10YCA-BULGARIA-R', 42.70, 23.32, 0);

INSERT INTO config.entsoe_dataset VALUES
('load',       'documentType=A65&processType=A16&outBiddingZone_Domain={zone}', 1),
('generation', 'documentType=A75&processType=A16&in_Domain={zone}', 1),
('prices',     'documentType=A44&contract_MarketAgreement.type=A01&in_Domain={zone}&out_Domain={zone}', 1);