namespace metering;
 
entity Meterings {
  key MeteringID : UUID;
  //DeviceID        : Association to Devices;   //FK
  MeteringValue : Decimal(15, 2) @mandatory;
  MeteringDate : Date @mandatory;
  Unit  : String default 'KWH';
}