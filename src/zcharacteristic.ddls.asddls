@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Characteristic CDS'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZCharacteristic as select from 
    I_BatchDistinct    as a
    inner join      I_ClfnObjectCharcValForKeyDate( P_KeyDate:$session.system_date  ) as b on(
      b.ClfnObjectInternalID = a.ClfnObjectInternalID
    )
    inner join      I_ClfnCharacteristic                                              as c on(
      c.CharcInternalID = b.CharcInternalID
    )
    inner join      I_ClfnCharcDesc                                                   as d on(
      d.CharcInternalID = b.CharcInternalID
      and d.Language    = 'E'
    )
    left outer join I_ClfnCharcValue                                                  as e on(
      e.CharcInternalID = b.CharcInternalID
      and e.CharcValue  = b.CharcValue
    )
    left outer join I_ClfnCharcValueDesc                                              as f on(
      f.TimeIntervalNumber           = e.TimeIntervalNumber
      and f.CharcValuePositionNumber = e.CharcValuePositionNumber
      and f.CharcInternalID          = e.CharcInternalID
      and f.Language                 = 'E'
    )
{
  key a.Batch,
  key a.Material,
  key a.ClfnObjectInternalID,
  key b.CharcInternalID,
      b.CharcValue,
      b.CharcFromNumericValue,
      b.CharcFromDecimalValue,
      c.Characteristic,
      d.CharcDescription
     

}
group by
  a.Batch,
  a.Material,
  a.ClfnObjectInternalID,
  b.CharcInternalID,
  d.CharcDescription,
  b.CharcValue,
  b.CharcFromNumericValue,
  b.CharcFromDecimalValue,
  c.Characteristic

