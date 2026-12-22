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

# Java interface
package org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::BasicDataTableInterface';



sub insert {
    my ($self, $userName, $order) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::business::user::commerce::inventory::order::Order'))) && __PACKAGE__->can('SUPER::insert');
    die "abstract method insert";
}


sub setStatus {
    my ($self, $orderId, $status) = @_;
    return $self->SUPER::setStatus(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setStatus');
    die "abstract method setStatus";
}


sub setPaymentMethod {
    my ($self, $orderId, $status) = @_;
    return $self->SUPER::setPaymentMethod(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setPaymentMethod');
    die "abstract method setPaymentMethod";
}


# throws Exception
sub getStoreOrders {
    my ($self, $storeFrontInterface) = @_;
    return $self->SUPER::getStoreOrders(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::context::modules::storefront::StoreFrontInterface'))) && __PACKAGE__->can('SUPER::getStoreOrders');
    die "abstract method getStoreOrders";
}


# throws Exception
sub getOrders_j1 {
    my ($self, $userName) = @_;
    die "abstract method getOrders";
}


# throws Exception
sub getOrders_j3 {
    my ($self, $status, $fromDate, $toDate) = @_;
    die "abstract method getOrders";
}

sub getOrders {
    my ($invocant, @arguments) = @_;
    return getOrders_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return getOrders_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::getOrders(@arguments) if __PACKAGE__->can('SUPER::getOrders');
    die "No method getOrders takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub getOrder {
    my ($self, $id) = @_;
    return $self->SUPER::getOrder(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getOrder');
    die "abstract method getOrder";
}


# throws Exception
sub update {
    my ($self, $whereHashMap, $orderHashMap) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::update');
    die "abstract method update";
}

use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::Order ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderHistory ();
use org::allbinary::data::tables::BasicDataTableInterface ();

1;

