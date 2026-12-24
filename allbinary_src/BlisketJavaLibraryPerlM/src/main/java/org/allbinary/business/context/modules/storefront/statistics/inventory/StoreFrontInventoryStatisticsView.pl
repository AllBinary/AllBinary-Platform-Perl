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

package org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{storeFrontInventoryStatisticsInterface} = undef unless exists $self->{storeFrontInventoryStatisticsInterface};
}


sub new {
    my ($class, $storeFrontInventoryStatisticsInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{storeFrontInventoryStatisticsInterface} = $storeFrontInventoryStatisticsInterface;
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $hashMap = $self->{storeFrontInventoryStatisticsInterface}->toHashMap();
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData'))->getInstance()->{NAME}, $hashMap);
        return $node;
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsData ();

1;

