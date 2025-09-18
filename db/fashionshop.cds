namespace app.fashionshop;

using {Currency} from '@sap/cds/common';

type Flag : String(1);

entity Sections {
    key id          : UUID @(title : 'Section ID');
        name        : String(16) @(title : 'Section Name');
        description : String(64) @(title : 'Section Description');
}

entity Fashion_Types {
    key id          : UUID @(title : 'Fashion Type ID');
        section     : Association to Sections;
        typename    : String(16) @(title : 'Fashion Type');
        description : String(64) @(title : 'Fashion Type Desc');
}

entity Fashion_Items {
    key id          : UUID @(title : 'Fashion Item ID');
        fashionType : Association to Fashion_Types @(title : 'Fashion Type ID');
        itemname    : String(16) @(title : 'Fashion Item');
        brand       : String(16) @(title : 'Brand');
        size        : String(8) @(title : 'Size');
        material    : String(16) @(title : 'Material');
        price       : String(10) @(title : 'Price');
        Currency    : Currency @(title : 'Currency');
        isAvailable : Flag @(title : 'Is Available');
}

//view Creation for Fashion Shop

view YC_Fashionshop as
    select from Fashion_Items as fItem {
        fItem.fashionType.section.id as sectionId,
        fItem.fashionType.section.name as sectionName,
        fItem.fashionType.section.description as sectionDesc,
        fItem.fashionType.id as fashionTypeId,
        fItem.fashionType.typename as fashionTypeName,
        fItem.fashionType.description as fashionTypeDesc,
        fItem.id as fashionItemId,
        fItem.itemname as Fashion_ItemName,
        fItem.brand as brand,
        fItem.size as size,
        fItem.material as material,
        fItem.price as price,
        fItem.Currency as Currency,
        //fItem.isAvailable as isAvailable,
        concat( fItem.brand, concat( ' ',fItem.itemname) ) as itemDetails : String,
        case 
          when fItem.price >= 500 then 'Premium'
          when fItem.price >= 100 and fItem.price <=500 then 'Mid-Range'
          else 'Low-Range'
        end as priceRange : String(10)
    }where fItem.isAvailable = 'X';
    
view YC_FashionType as select from Fashion_Types as fType 
{
   fType.id as fashionTypeId,
   fType.typename as fashionTypeName,
   fType.section.name as sectionName
}