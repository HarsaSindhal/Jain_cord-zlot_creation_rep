@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZBEAM_REPORT_FINAL_RAP'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@UI: { headerInfo: { typeName: 'Report', typeNamePlural: 'Lot Creation Report' },
    presentationVariant: [{ sortOrder: [{ by: 'Beamno', direction: #DESC
        }],
        visualizations: [{ type: #AS_LINEITEM }]
       }]
      }


define root view entity ZBEAM_REPORT_FINAL_RAP
  as select from    ZBEAM_REPORT         as a
    left outer join I_ManufacturingOrder as b on  b.ProductionPlant = a.Plant
                                              and b.Batch           = a.Beamno
    left outer join I_SalesDocumentItem  as e on  e.SalesDocument     = a.Salesdoc
                                              and e.SalesDocumentItem = a.Soitem
{


      @UI.facet  : [//{ purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE , position: 10 ,label: 'Spine' },
                      { purpose  : #STANDARD, type: #LINEITEM_REFERENCE , position: 20 ,label: 'EWAY DATA' }]

      @UI:{ lineItem: [ { position: 1 , label: 'Lot No.' } ,
      //      { type: #FOR_ACTION , dataAction: 'Create_Eway' , label: 'Create Eway 🏦' , invocationGrouping: #CHANGE_SET  },
      { type: #FOR_ACTION , dataAction: 'DeleteLot' , label: 'Delete Lot 🗑️' , invocationGrouping: #CHANGE_SET  }
       ] }

      // 6. Lot No.
      @UI.selectionField: [{ position: 1 }]
  key a.Beamno,

  @UI.lineItem: [{ position: 5 }]
      @UI.selectionField: [{ position: 5 }]
      @EndUserText.label: 'lotcardtype'
  key a.lotcardtype,

      // 1. Plant
      @UI.lineItem: [{ position: 10 }]
      @UI.selectionField: [{ position: 10 }]
      @EndUserText.label: 'Plant'
  key a.Plant,

      // 2. Sr. No.
      @UI.lineItem: [{ position: 20 }]
      @EndUserText.label: 'Sr. No.'
  key a.Sno,

      // 3. Issue Batch
      @UI.lineItem: [{ position: 30 }]
      @UI.selectionField: [{ position: 30 }]
      @EndUserText.label: 'Issue Batch'
  key a.Issubatch,

      // 4. Taka Quantity
      @UI.lineItem: [{ position: 40 }]
      @EndUserText.label: 'Taka Qty.'
  key a.Quantity,

      // 5. UOM
      @UI.lineItem: [{ position: 50 }]
      @EndUserText.label: 'UOM'
  key a.Uom,

      // 7. No. of Piece
      @UI.lineItem: [{ position: 70 }]
      @EndUserText.label: 'No. of Piece'
  key a.Noofpcs,

      // 8. Lot Length
      @UI.lineItem: [{ position: 80 }]
      @EndUserText.label: 'Lot Length'
  key a.Beamlength,

      // 9. Posting Date
      @UI.lineItem: [{ position: 90 }]
      @UI.selectionField: [{ position: 90 }]
      @EndUserText.label: 'Posting Date'
  key a.PostingDate,

      // 10. Production Order
      @UI.lineItem: [{ position: 100 }]
      @EndUserText.label: 'Production Order'
  key b.ManufacturingOrder,

      // 11. Sales Order
      @UI.lineItem: [{ position: 110 }]
      @UI.selectionField: [{ position: 110 }]
      @EndUserText.label: 'Sales Order'
  key a.Salesdoc,

      // 12. SO Item
      @UI.lineItem: [{ position: 120 }]
      @UI.selectionField: [{ position: 120 }]
      @EndUserText.label: 'SO Item'
  key a.Soitem,

      // 13. Customer Name
      @UI.lineItem: [{ position: 130 }]
      @UI.selectionField: [{ position: 130 }]
      @EndUserText.label: 'Customer Name'
  key a.Partyname,

      // 14. Total Quantity
      @UI.lineItem: [{ position: 140 }]
      @EndUserText.label: 'Total Quantity'
  key a.Totalqty,

      // 15. Grey Width
      @UI.lineItem: [{ position: 150 }]
      @EndUserText.label: 'Grey Width'
  key a.YY1_GreigeWidth1_PRD,

      // 16. Wt./Mtr
      //      @UI.lineItem: [{ position: 160 }]
      //      @EndUserText.label: 'Wt./Mtr'
      //  key a.Wtmtr,

      // 17. Wt UOM
      //      @UI.lineItem: [{ position: 170 }]
      //      @EndUserText.label: 'Wt UOM'
      //  key a.Wtunit,

      // 18. Lot Weight
      //      @UI.lineItem: [{ position: 180 }]
      //      @EndUserText.label: 'Lot Weight'
      //  key a.Beamweight,

      // 19. Storage Location
      @UI.lineItem: [{ position: 190 }]
      @EndUserText.label: 'Storage Location'
  key a.Storageloc,

      // 20. Receiving Location
      @UI.lineItem: [{ position: 200 }]
      @EndUserText.label: 'Receiving Location'
  key a.RecLoc,

      // 21. Material Document
      @UI.lineItem: [{ position: 210 }]
      @EndUserText.label: 'Material Document'
  key a.Materialdocument,

      // 22. Material
      @UI.lineItem: [{ position: 220 }]
      @UI.selectionField: [{ position: 220 }]
      @EndUserText.label: 'Material'
  key a.Material,

      // 23. Material Description
      @UI.lineItem: [{ position: 230 }]
      @EndUserText.label: 'Material Description'
  key a.MatDes,

      // Other hidden or non-priority fields
      @UI.hidden: true
  key a.Routeno,

      @UI.hidden: true
  key b.ProductionUnit,

      @UI.lineItem: [{ position: 240 }]
      @EndUserText.label: 'GR Quantity'
      @Semantics.quantity.unitOfMeasure: 'ProductionUnit'
  key b.ActualDeliveredQuantity,

      @UI.lineItem: [{ position: 250 }]
      @EndUserText.label: 'Target Quantity'
      @Semantics.quantity.unitOfMeasure: 'ProductionUnit'
  key b.MfgOrderPlannedTotalQty,

      @UI.lineItem: [{ position: 260 }]
      @EndUserText.label: 'Material Document 311'
  key a.mat_doc311,


      //      @UI.lineItem: [{ position: 270 }]
      //      @EndUserText.label: 'Receiving Batch'
      //  key a.RecBatch,

      //      @UI.lineItem: [{ position: 280 }]
      //      @EndUserText.label: 'Party Old Material'
      //  key a.Partyoldmatname,

      //      @UI.lineItem: [{ position: 290 }]
      //      @EndUserText.label: 'Shade'
      //  key a.Shadenum,

      @UI.lineItem: [{ position: 300 }]
      @EndUserText.label: 'Color'
      e.YY1_Color_SDI,
      @UI.lineItem: [{ position: 310 }]
      @EndUserText.label: 'Width'
      e.YY1_Width_SDI,
      @UI.lineItem: [{ position: 320 }]
      @EndUserText.label: 'Dye Print'
      e.YY1_DyePrint_SDI,
      @UI.lineItem: [{ position: 330 }]
      @EndUserText.label: 'GSM'
      e.YY1_GSM_SDI,
      @UI.lineItem: [{ position: 340 }]
      @EndUserText.label: 'Light Source'
      e.YY1_LightSource_SDI,
      @UI.lineItem: [{ position: 350 }]
      @EndUserText.label: 'Shrinkage Loss'
      e.YY1_ShrinkageLoss_SDI,
      @UI.lineItem: [{ position: 360 }]
      @EndUserText.label: 'Style No'
      e.YY1_StyleNo_SDI,

      @UI.lineItem: [{ position: 370 }]
      @EndUserText.label: 'Total Req Quantity'
      a.TotalreqQuantity

}













//@AbapCatalog.viewEnhancementCategory: [#NONE]
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'ZBEAM_REPORT_FINAL_RAP'
//@Metadata.ignorePropagatedAnnotations: true
//@ObjectModel.usageType:{
//    serviceQuality: #X,
//    sizeCategory: #S,
//    dataClass: #MIXED
//}
//@UI: { headerInfo: { typeName: 'Report', typeNamePlural: 'Lot Creation Report' },
//    presentationVariant: [{ sortOrder: [{ by: 'Beamno', direction: #DESC
//        }],
//        visualizations: [{ type: #AS_LINEITEM }]
//       }]
//      }
//
//
//define root view entity ZBEAM_REPORT_FINAL_RAP
//  as select from    ZBEAM_REPORT         as a
//    left outer join I_ManufacturingOrder as b on  b.ProductionPlant = a.Plant
//                                              and b.Batch           = a.Beamno
//    left outer join I_SalesDocumentItem  as e on  e.SalesDocument     = a.Salesdoc
//                                              and e.SalesDocumentItem = a.Soitem
//{
//
//
////      @UI.facet  : [  { purpose  : #STANDARD, type: #LINEITEM_REFERENCE , position: 20 ,label: 'EWAY DATA' }]
////
////      @UI:{ lineItem: [ { position: 1 , label: 'Lot No.'  } ,
////      { type: #FOR_ACTION , dataAction: 'DeleteLot' , label: 'DeleteLot 🏦' , invocationGrouping: #CHANGE_SET  }
//////      { type: #FOR_ACTION , dataAction: 'Create_IRN' , label: 'Create IRN 🏦' , invocationGrouping: #CHANGE_SET  }
////       ] }
//
//      @UI.selectionField: [{ position: 1 }]
//  key a.Beamno,
//
//      // 1. Plant
//      @UI.lineItem: [{ position: 10 }]
//      @UI.selectionField: [{ position: 10 }]
//      @EndUserText.label: 'Plant'
//  key a.Plant,
//
//      // 2. Sr. No.
//      @UI.lineItem: [{ position: 20 }]
//      @EndUserText.label: 'Sr. No.'
//  key a.Sno,
//
//      // 3. Issue Batch
//      @UI.lineItem: [{ position: 30 }]
//      @UI.selectionField: [{ position: 30 }]
//      @EndUserText.label: 'Issue Batch'
//  key a.Issubatch,
//
//      // 4. Taka Quantity
//      @UI.lineItem: [{ position: 40 }]
//      @EndUserText.label: 'Taka Qty.'
//  key a.Quantity,
//
//      // 5. UOM
//      @UI.lineItem: [{ position: 50 }]
//      @EndUserText.label: 'UOM'
//  key a.Uom,
//
//
//
//      // 7. No. of Piece
//      @UI.lineItem: [{ position: 70 }]
//      @EndUserText.label: 'No. of Piece'
//  key a.Noofpcs,
//
//      // 8. Lot Length
//      @UI.lineItem: [{ position: 80 }]
//      @EndUserText.label: 'Lot Length'
//  key a.Beamlength,
//
//      // 9. Posting Date
//      @UI.lineItem: [{ position: 90 }]
//      @UI.selectionField: [{ position: 90 }]
//      @EndUserText.label: 'Posting Date'
//  key a.PostingDate,
//
//      // 10. Production Order
//      @UI.lineItem: [{ position: 100 }]
//      @EndUserText.label: 'Production Order'
//  key b.ManufacturingOrder,
//
//      // 11. Sales Order
//      @UI.lineItem: [{ position: 110 }]
//      @UI.selectionField: [{ position: 110 }]
//      @EndUserText.label: 'Sales Order'
//  key a.Salesdoc,
//
//      // 12. SO Item
//      @UI.lineItem: [{ position: 120 }]
//      @UI.selectionField: [{ position: 120 }]
//      @EndUserText.label: 'SO Item'
//  key a.Soitem,
//
//      // 13. Customer Name
//      @UI.lineItem: [{ position: 130 }]
//      @UI.selectionField: [{ position: 130 }]
//      @EndUserText.label: 'Customer Name'
//  key a.Partyname,
//
//      // 14. Total Quantity
//      @UI.lineItem: [{ position: 140 }]
//      @EndUserText.label: 'Total Quantity'
//  key a.Totalqty,
//
//      // 15. Grey Width
//      @UI.lineItem: [{ position: 150 }]
//      @EndUserText.label: 'Grey Width'
//  key a.YY1_GreigeWidth1_PRD,
//
//      // 16. Wt./Mtr
//      //      @UI.lineItem: [{ position: 160 }]
//      //      @EndUserText.label: 'Wt./Mtr'
//      //  key a.Wtmtr,
//
//      // 17. Wt UOM
//      //      @UI.lineItem: [{ position: 170 }]
//      //      @EndUserText.label: 'Wt UOM'
//      //  key a.Wtunit,
//
//      // 18. Lot Weight
//      //      @UI.lineItem: [{ position: 180 }]
//      //      @EndUserText.label: 'Lot Weight'
//      //  key a.Beamweight,
//
//      // 19. Storage Location
//      @UI.lineItem: [{ position: 190 }]
//      @EndUserText.label: 'Storage Location'
//  key a.Storageloc,
//
//      // 20. Receiving Location
//      @UI.lineItem: [{ position: 200 }]
//      @EndUserText.label: 'Receiving Location'
//  key a.RecLoc,
//
//      // 21. Material Document
//      @UI.lineItem: [{ position: 210 }]
//      @EndUserText.label: 'Material Document'
//  key a.Materialdocument,
//
//      // 22. Material
//      @UI.lineItem: [{ position: 220 }]
//      @UI.selectionField: [{ position: 220 }]
//      @EndUserText.label: 'Material'
//  key a.Material,
//
//      // 23. Material Description
//      @UI.lineItem: [{ position: 230 }]
//      @EndUserText.label: 'Material Description'
//  key a.MatDes,
//
//      // Other hidden or non-priority fields
//      @UI.hidden: true
//  key a.Routeno,
//
//      @UI.hidden: true
//  key b.ProductionUnit,
//
//      @UI.lineItem: [{ position: 240 }]
//      @EndUserText.label: 'GR Quantity'
//      @Semantics.quantity.unitOfMeasure: 'ProductionUnit'
//  key b.ActualDeliveredQuantity,
//
//      @UI.lineItem: [{ position: 250 }]
//      @EndUserText.label: 'Target Quantity'
//      @Semantics.quantity.unitOfMeasure: 'ProductionUnit'
//  key b.MfgOrderPlannedTotalQty,
//
//      @UI.lineItem: [{ position: 260 }]
//      @EndUserText.label: 'Material Document 311'
//  key a.mat_doc311,
//
//      //      @UI.lineItem: [{ position: 270 }]
//      //      @EndUserText.label: 'Receiving Batch'
//      //  key a.RecBatch,
//
//      //      @UI.lineItem: [{ position: 280 }]
//      //      @EndUserText.label: 'Party Old Material'
//      //  key a.Partyoldmatname,
//
//      //      @UI.lineItem: [{ position: 290 }]
//      //      @EndUserText.label: 'Shade'
//      //  key a.Shadenum,
//
//      @UI.lineItem: [{ position: 300 }]
//      @EndUserText.label: 'Color'
//      e.YY1_Color_SDI,
//      @UI.lineItem: [{ position: 310 }]
//      @EndUserText.label: 'Width'
//      e.YY1_Width_SDI,
//      @UI.lineItem: [{ position: 320 }]
//      @EndUserText.label: 'Dye Print'
//      e.YY1_DyePrint_SDI,
//      @UI.lineItem: [{ position: 330 }]
//      @EndUserText.label: 'GSM'
//      e.YY1_GSM_SDI,
//      @UI.lineItem: [{ position: 340 }]
//      @EndUserText.label: 'Light Source'
//      e.YY1_LightSource_SDI,
//      @UI.lineItem: [{ position: 350 }]
//      @EndUserText.label: 'Shrinkage Loss'
//      e.YY1_ShrinkageLoss_SDI,
//      @UI.lineItem: [{ position: 360 }]
//      @EndUserText.label: 'Style No'
//      e.YY1_StyleNo_SDI
//
//}
