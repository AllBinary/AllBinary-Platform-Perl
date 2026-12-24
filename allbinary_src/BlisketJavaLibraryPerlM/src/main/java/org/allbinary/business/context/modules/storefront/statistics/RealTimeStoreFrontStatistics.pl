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

package org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatistics;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{storeFrontAdvertisementsStatisticsInterface} = undef unless exists $self->{storeFrontAdvertisementsStatisticsInterface};
    $self->{storeFrontUsersStatisticsInterface} = undef unless exists $self->{storeFrontUsersStatisticsInterface};
    $self->{storeFrontInventoryStatisticsInterface} = undef unless exists $self->{storeFrontInventoryStatisticsInterface};
    $self->{storeFrontOrderHistoryStatisticsInterface} = undef unless exists $self->{storeFrontOrderHistoryStatisticsInterface};
}


sub new {
    my ($class, $storeFrontInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{storeFrontAdvertisementsStatisticsInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatistics'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatistics'))->new($storeFrontInterface);
        $self->{storeFrontUsersStatisticsInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatistics'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatistics'))->new($storeFrontInterface);
        $self->{storeFrontInventoryStatisticsInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatistics'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatistics'))->new($storeFrontInterface);
        $self->{storeFrontOrderHistoryStatisticsInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatistics'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatistics'))->new($storeFrontInterface);
    return $self;
}


sub getAdvertisements {
    my ($self) = @_;
        return $self->{storeFrontAdvertisementsStatisticsInterface};
}


sub getUsers {
    my ($self) = @_;
        return $self->{storeFrontUsersStatisticsInterface};
}


sub getInventory {
    my ($self) = @_;
        return $self->{storeFrontInventoryStatisticsInterface};
}


sub getOrders {
    my ($self) = @_;
        return $self->{storeFrontOrderHistoryStatisticsInterface};
}

use java::lang::Object ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatistics ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsInterface ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatistics ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsInterface ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatistics ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsInterface ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatistics ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsInterface ();
use org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsInterface ();

1;

