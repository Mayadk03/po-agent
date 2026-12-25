using PoService from './po-service';

annotate PoService.PurchaseOrder with @(
  UI.LineItem: [
    { Value: PurchaseOrder },
    { Value: CompanyCode },
    { Value: Supplier },
    { Value: PurchaseOrderDate }
  ],
  UI.Facets: [
    { $Type: 'UI.ReferenceFacet', Label: 'Items',  Target: 'to_Item/@UI.LineItem' },
    { $Type: 'UI.ReferenceFacet', Label: 'Vendor', Target: 'to_Vendor/@UI.FieldGroup#Main' }
  ]
);

annotate PoService.PurchaseOrderItem with @(
  UI.LineItem: [
    { Value: PurchaseOrderItem },
    { Value: PurchaseOrderItemText },
    { Value: Material },
    { Value: OrderQuantity },
    { Value: NetPriceAmount }
  ]
);

annotate PoService.PurchaseOrderVendor with @(
  UI.FieldGroup #Main: { Data: [
    { Value: Supplier },
    { Value: SupplierName },
    { Value: Country }
  ] }
);