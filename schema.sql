
CREATE TABLE metering_Meterings (
  MeteringID NVARCHAR(36) NOT NULL,
  MeteringValue DECIMAL(15, 2),
  MeteringDate DATE_TEXT,
  Unit NVARCHAR(255) DEFAULT 'KWH',
  PRIMARY KEY(MeteringID)
);

CREATE TABLE DRAFT_DraftAdministrativeData (
  DraftUUID NVARCHAR(36) NOT NULL,
  CreationDateTime TIMESTAMP_TEXT,
  CreatedByUser NVARCHAR(256),
  CreatedByUserDescription NVARCHAR(256),
  DraftIsCreatedByMe BOOLEAN,
  LastChangeDateTime TIMESTAMP_TEXT,
  LastChangedByUser NVARCHAR(256),
  LastChangedByUserDescription NVARCHAR(256),
  InProcessByUser NVARCHAR(256),
  InProcessByUserDescription NVARCHAR(256),
  DraftIsProcessedByMe BOOLEAN,
  DraftMessages NCLOB,
  PRIMARY KEY(DraftUUID)
);

CREATE TABLE MeteringService_Meterings_drafts (
  MeteringID NVARCHAR(36) NOT NULL,
  MeteringValue DECIMAL(15, 2) NULL,
  MeteringDate DATE_TEXT NULL,
  Unit NVARCHAR(255) NULL DEFAULT 'KWH',
  IsActiveEntity BOOLEAN,
  HasActiveEntity BOOLEAN,
  HasDraftEntity BOOLEAN,
  DraftAdministrativeData_DraftUUID NVARCHAR(36) NOT NULL,
  PRIMARY KEY(MeteringID)
);

CREATE VIEW MeteringService_Meterings AS SELECT
  Meterings_0.MeteringID,
  Meterings_0.MeteringValue,
  Meterings_0.MeteringDate,
  Meterings_0.Unit
FROM metering_Meterings AS Meterings_0;

CREATE VIEW MeteringService_DraftAdministrativeData AS SELECT
  DraftAdministrativeData.DraftUUID,
  DraftAdministrativeData.CreationDateTime,
  DraftAdministrativeData.CreatedByUser,
  DraftAdministrativeData.CreatedByUserDescription,
  DraftAdministrativeData.DraftIsCreatedByMe,
  DraftAdministrativeData.LastChangeDateTime,
  DraftAdministrativeData.LastChangedByUser,
  DraftAdministrativeData.LastChangedByUserDescription,
  DraftAdministrativeData.InProcessByUser,
  DraftAdministrativeData.InProcessByUserDescription,
  DraftAdministrativeData.DraftIsProcessedByMe,
  DraftAdministrativeData.DraftMessages
FROM DRAFT_DraftAdministrativeData AS DraftAdministrativeData;

