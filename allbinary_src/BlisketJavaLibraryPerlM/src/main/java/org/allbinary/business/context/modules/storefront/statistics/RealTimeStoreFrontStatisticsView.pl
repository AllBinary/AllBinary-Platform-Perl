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

package org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatisticsView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{storeFrontStatisticsInterface} = undef unless exists $self->{storeFrontStatisticsInterface};
    $self->{userRole} = undef unless exists $self->{userRole};
}


sub new {
    my ($class, $storeFrontStatisticsInterface, $userRole) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{storeFrontStatisticsInterface} = $storeFrontStatisticsInterface;
        $self->{userRole} = $userRole;
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $node = $document->createElement(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsData'))->getInstance()->{NAME});
        my $storeFrontAdvertisementsStatisticsInterface = $self->{storeFrontStatisticsInterface}->getAdvertisements();
        my $storeFrontAdvertisementsStatisticsDomNodeInterface = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsView'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsView'))->new($storeFrontAdvertisementsStatisticsInterface);
        $node->appendChild($storeFrontAdvertisementsStatisticsDomNodeInterface->toXmlNode($document));
        my $storeFrontInventoryStatisticsInterface = $self->{storeFrontStatisticsInterface}->getInventory();
        my $storeFrontInventoryStatisticsDomNodeInterface = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsView'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsView'))->new($storeFrontInventoryStatisticsInterface);
        $node->appendChild($storeFrontInventoryStatisticsDomNodeInterface->toXmlNode($document));
        my $storeFrontOrdersHistoryStatisticsInterface = $self->{storeFrontStatisticsInterface}->getOrders();
        my $storeFrontOrdersHistoryStatisticsDomNodeInterface = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsView'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsView'))->new($storeFrontOrdersHistoryStatisticsInterface);
        $node->appendChild($storeFrontOrdersHistoryStatisticsDomNodeInterface->toXmlNode($document));
        if (java::lang::Object::jsame(do { my $jc = $self->{userRole}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleFactory'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleFactory'))->getInstance()->{ADMINISTRATOR})
            ) {
            my $storeFrontUsersStatisticsInterface = $self->{storeFrontStatisticsInterface}->getUsers();
            my $storeFrontUsersStatisticsDomNodeInterface = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsView'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsView'))->new($storeFrontUsersStatisticsInterface);
            $node->appendChild($storeFrontUsersStatisticsDomNodeInterface->toXmlNode($document));
        }
        return $node;
}

use java::lang::Object ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsInterface ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::advertisements::StoreFrontAdvertisementsStatisticsView ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsInterface ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsView ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsInterface ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::orders::history::StoreFrontOrdersHistoryStatisticsView ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsInterface ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsView ();
# lazy: use org::allbinary::business::user::role::UserRole ();
# lazy: use org::allbinary::business::user::role::UserRoleFactory ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::StoreFrontStatisticsData ();

1;

