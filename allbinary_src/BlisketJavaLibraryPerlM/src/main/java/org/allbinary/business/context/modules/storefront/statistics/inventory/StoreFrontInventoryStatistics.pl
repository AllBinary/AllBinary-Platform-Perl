#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify

package org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatistics;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{totalNumberOfItems} = 0 unless exists $self->{totalNumberOfItems};
    $self->{totalInventorySaleValueMoney} = undef unless exists $self->{totalInventorySaleValueMoney};
}


sub new {
    my ($class, $storeFrontInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{totalInventorySaleValueMoney} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new();
        my $inventoryEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'))->getInstance()->getInventoryEntityInstance();
        my $itemVector = $inventoryEntityInterface->getItems($storeFrontInterface);
        my $size = $itemVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $itemInterface = $itemVector->get($index);
            my $numberInStock = int(("" . ($itemInterface->getNumber())) // java::lang::Object::jnpe());
            $self->{totalNumberOfItems} = do { use integer; $self->{totalNumberOfItems} + $numberInStock };
            my $itemPriceMoney = $itemInterface->getPrice();
            $itemPriceMoney->multiply($numberInStock);
            $self->{totalInventorySaleValueMoney}->add(java::lang::Object::jstring($itemPriceMoney));
        }
    return $self;
}


sub getNumber {
    my ($self) = @_;
        return $self->{totalNumberOfItems};
}


sub getTotal {
    my ($self) = @_;
        return $self->{totalInventorySaleValueMoney};
}


sub toHashMap {
    my ($self) = @_;
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData'))->getInstance()->{NUMBEROFITEMS}, ("" . ($self->getNumber())));
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData'))->getInstance()->{TOTALVALUE}, java::lang::Object::jstring($self->getTotal()));
        return $hashMap;
}


sub toVector {
    my ($self) = @_;
        return undef;
}


sub getKey {
    my ($self) = @_;
        return undef;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::ItemInterface ();
# lazy: use org::allbinary::business::user::commerce::money::Money ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityInterface ();
# lazy: use org::allbinary::logic::StdUtil ();
use org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsInterface ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData ();

1;

