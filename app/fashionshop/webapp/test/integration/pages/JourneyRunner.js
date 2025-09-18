sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"fashionshop/fashionshop/test/integration/pages/Fashion_ItemsList",
	"fashionshop/fashionshop/test/integration/pages/Fashion_ItemsObjectPage"
], function (JourneyRunner, Fashion_ItemsList, Fashion_ItemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('fashionshop/fashionshop') + '/test/flp.html#app-preview',
        pages: {
			onTheFashion_ItemsList: Fashion_ItemsList,
			onTheFashion_ItemsObjectPage: Fashion_ItemsObjectPage
        },
        async: true
    });

    return runner;
});

