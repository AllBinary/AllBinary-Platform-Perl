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

package org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatistics;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{numberOfOrdersLong} = undef unless exists $self->{numberOfOrdersLong};
    $self->{subTotalMoney} = undef unless exists $self->{subTotalMoney};
    $self->{shippingCostMoney} = undef unless exists $self->{shippingCostMoney};
    $self->{taxesMoney} = undef unless exists $self->{taxesMoney};
    $self->{totalMoney} = undef unless exists $self->{totalMoney};
}


sub new {
    my ($class, $storeFrontInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{subTotalMoney} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new();
        $self->{shippingCostMoney} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new();
        $self->{taxesMoney} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new();
        $self->{totalMoney} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new();
        my $orderHistoryEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'))->getInstance();
        my $orderHistoryInterfaceVector = $orderHistoryEntityInterface->getStoreOrders($storeFrontInterface);
        my $numberOfOrders = 0;
        my $orderHistoryInterface = undef;
        my $size = $orderHistoryInterfaceVector->size();
        for (my $index = 0; $index < $size; $index++) {
            $orderHistoryInterface = $orderHistoryInterfaceVector->get($index);
            $numberOfOrders = do { use integer; $numberOfOrders + 1 };
            $self->{subTotalMoney}->add($orderHistoryInterface->getSubTotal());
            $self->{shippingCostMoney}->add($orderHistoryInterface->getShippingCost());
            $self->{taxesMoney}->add($orderHistoryInterface->getTaxes());
            $self->{totalMoney}->add($orderHistoryInterface->getTotal());
        }
        $self->{numberOfOrdersLong} = $numberOfOrders;
    return $self;
}


sub getNumberOfOrders {
    my ($self) = @_;
        return $self->{numberOfOrdersLong};
}


sub getSubTotal {
    my ($self) = @_;
        return $self->{subTotalMoney};
}


sub getShippingCost {
    my ($self) = @_;
        return $self->{shippingCostMoney};
}


sub getTaxes {
    my ($self) = @_;
        return $self->{taxesMoney};
}


sub getTotal {
    my ($self) = @_;
        return $self->{totalMoney};
}


sub toHashMap {
    my ($self) = @_;
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $storeFrontOrdersHistoryStatisticsData = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsData'))->getInstance();
        $hashMap->put($storeFrontOrdersHistoryStatisticsData->{NUMBEROFORDERS}, ("" . ($self->getNumberOfOrders())));
        $hashMap->put($storeFrontOrdersHistoryStatisticsData->{SUBTOTAL}, java::lang::Object::jstring($self->getSubTotal()));
        $hashMap->put($storeFrontOrdersHistoryStatisticsData->{SHIPPINGCOST}, java::lang::Object::jstring($self->getShippingCost()));
        $hashMap->put($storeFrontOrdersHistoryStatisticsData->{TAXES}, java::lang::Object::jstring($self->getTaxes()));
        $hashMap->put($storeFrontOrdersHistoryStatisticsData->{TOTAL}, java::lang::Object::jstring($self->getTotal()));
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
# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderHistoryInterface ();
# lazy: use org::allbinary::business::user::commerce::money::Money ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityInterface ();
# lazy: use org::allbinary::logic::StdUtil ();
use org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsInterface ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsData ();

1;

