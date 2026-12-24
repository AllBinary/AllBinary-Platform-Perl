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

package org::allbinary::business::user::commerce::inventory::order::OrderProcessorUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::user::commerce::inventory::order::OrderProcessorUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{ORDER_PROCESSED} = "Order Processed";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::business::user::commerce::inventory::order::OrderProcessorUtil::instance;
}


# throws Exception
sub process {
    my ($self, $userName, $order) = @_;
        my $orderItems = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity'))->new();
        my $orderHistory = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity'))->new();
        $order->setId(($java::lang::Object::jloaded{'org::allbinary::data::generator::OrderIdGenerator'} // java::lang::Object::jload('org::allbinary::data::generator::OrderIdGenerator'))->new()->getNext());
        $orderItems->insert($userName, $order);
        $orderHistory->insert($userName, $order);
        return $self->{ORDER_PROCESSED};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::data::generator::OrderIdGenerator ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity ();

1;

