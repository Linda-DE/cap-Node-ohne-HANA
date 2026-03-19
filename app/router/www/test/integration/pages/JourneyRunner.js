sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"meterings/test/integration/pages/MeteringsList",
	"meterings/test/integration/pages/MeteringsObjectPage"
], function (JourneyRunner, MeteringsList, MeteringsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('meterings') + '/test/flp.html#app-preview',
        pages: {
			onTheMeteringsList: MeteringsList,
			onTheMeteringsObjectPage: MeteringsObjectPage
        },
        async: true
    });

    return runner;
});

