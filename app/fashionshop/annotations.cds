using FashionShop_Service as service from '../../srv/fashionshop_srv';
annotate service.Fashion_Items with {
    fashionType @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Fashion_Types',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : fashionType_id,
                ValueListProperty : 'id',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'typename',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'description',
            },
        ],
    }
};

