sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"poapp/test/integration/pages/PurchaseOrderList.gen",
	"poapp/test/integration/pages/PurchaseOrderObjectPage.gen",
	"poapp/test/integration/pages/PurchaseOrderItemObjectPage.gen"
], function (JourneyRunner, PurchaseOrderListGenerated, PurchaseOrderObjectPageGenerated, PurchaseOrderItemObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('poapp') + '/test/flp.html#app-preview',
        pages: {
			onThePurchaseOrderListGenerated: PurchaseOrderListGenerated,
			onThePurchaseOrderObjectPageGenerated: PurchaseOrderObjectPageGenerated,
			onThePurchaseOrderItemObjectPageGenerated: PurchaseOrderItemObjectPageGenerated
        },
        async: true
    });

    return runner;
});

