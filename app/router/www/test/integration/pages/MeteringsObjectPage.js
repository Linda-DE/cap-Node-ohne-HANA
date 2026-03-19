sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'meterings',
            componentId: 'MeteringsObjectPage',
            contextPath: '/Meterings'
        },
        CustomPageDefinitions
    );
});