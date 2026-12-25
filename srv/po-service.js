import cds from '@sap/cds'

export default cds.service.impl(async function () {
  const s4 = await cds.connect.to('pometadata')

  this.on('READ', ['PurchaseOrder', 'PurchaseOrderItem', 'PurchaseOrderVendor'],
    req => s4.run(req.query))
})