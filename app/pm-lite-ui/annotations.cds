using MaintenanceService as service from '../../srv/maintenance-service';
annotate service.NotificationsService with {
    equipment @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'EquipmentService',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : equipment_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'location_ID',
            },
        ],
    }
};
annotate service.EquipmentService with {
    location 
        @Common.Text: location.name
        @Common.TextArrangement: #TextOnly
        @Common.SemanticObject: 'Location' //potrzebne zeby zmapować link do Location
        @Common.ValueList: { //potrzebne zeby value help działał , np potdczas tworzenia rekorduś
            $Type: 'Common.ValueListType',
            CollectionPath: 'LocationService',
            Parameters: [
                {
                    $Type: 'Common.ValueListParameterInOut',
                    LocalDataProperty: location_ID,
                    ValueListProperty: 'ID',
                },
                {
                    $Type: 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'name',
                },
                {
                    $Type: 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'address',
                },
            ],
        }
};

annotate service.LocationService with @(
    UI: {
        HeaderInfo: {
            TypeName: 'Location',
            TypeNamePlural: 'Locations',
            Title: { Value: name }
        },
        FieldGroup #MojFormularzQuickViewAddress: {
            Data: [
                { Value: address, Label: 'Address' },
                { Value: city, Label: 'City' },
                { Value: country, Label: 'Country' }
            ]
        },
        QuickViewFacets: [{
            $Type: 'UI.ReferenceFacet',
            Label: 'Address',
            Target: '@UI.FieldGroup#MojFormularzQuickViewAddress'
        }]
    }
);