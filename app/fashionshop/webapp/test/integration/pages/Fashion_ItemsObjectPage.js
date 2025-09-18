sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'fashionshop.fashionshop',
            componentId: 'Fashion_ItemsObjectPage',
            contextPath: '/Fashion_Items'
        },
        CustomPageDefinitions
    );
});