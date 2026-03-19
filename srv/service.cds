using { metering } from '../db/schema';
 
service MeteringService {
  entity Meterings as projection on metering.Meterings;
  
  annotate Meterings with @odata.draft.enabled;

  function WhoAreYou() returns String;
}
