using MeteringService as service from '../../srv/service';
annotate service.Meterings with @(
    UI.SelectionPresentationVariant : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : @UI.PresentationVariant,
        SelectionVariant : @UI.SelectionVariant,
    },
    UI.PresentationVariant : {
        $Type : 'UI.PresentationVariantType',
        SortOrder : [
            {
                $Type : 'Common.SortOrderType',
                Property : MeteringDate,
                Descending : true,
            },
        ],
        Visualizations : ['@UI.LineItem'],
    },
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : MeteringID,
            Label : 'Meterging ID',
        },
        {
            $Type : 'UI.DataField',
            Value : MeteringDate,
            Label : 'Metering Date',
        },
        {
            $Type : 'UI.DataField',
            Value : MeteringValue,
            Label : 'Metering Value',
        },
        {
            $Type : 'UI.DataField',
            Value : Unit,
            Label : 'Unit',
        },
    ],
    UI.HeaderInfo : {
        TypeName : 'Metering',
        TypeNamePlural : 'Meterings',
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Metering Value',
            ID : 'Metering',
            Target : '@UI.FieldGroup#Metering',
        },
    ],
    UI.FieldGroup #Metering : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : MeteringDate,
                Label : 'MeteringDate',
            },
            {
                $Type : 'UI.DataField',
                Value : MeteringID,
                Label : 'MeteringID',
            },
            {
                $Type : 'UI.DataField',
                Value : MeteringValue,
                Label : 'MeteringValue',
            },
            {
                $Type : 'UI.DataField',
                Value : Unit,
                Label : 'Unit',
            },
        ],
    },
);

annotate service.Meterings with {
    Unit @(
        Common.FieldControl : #ReadOnly,
        Common.Label : 'Unit (Read-Only)'
    );
};

