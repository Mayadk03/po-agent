using { pometadata as external } from './external/pometadata';

service PoService {
  @readonly entity PurchaseOrder       as projection on external.PurchaseOrder;
  @readonly entity PurchaseOrderItem   as projection on external.PurchaseOrderItem;
  @readonly entity PurchaseOrderVendor as projection on external.PurchaseOrderVendor;
}