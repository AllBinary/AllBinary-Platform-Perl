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
package org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::BasicDataTableInterface';



sub setStatus {
    my ($self, $orderId, $groupId, $status) = @_;
    return $self->SUPER::setStatus(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::setStatus');
    die "abstract method setStatus";
}


sub isEverythingShipped {
    my ($self, $orderId) = @_;
    return $self->SUPER::isEverythingShipped(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isEverythingShipped');
    die "abstract method isEverythingShipped";
}


sub getBasketReview {
    my ($self, $orderId) = @_;
    return $self->SUPER::getBasketReview(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getBasketReview');
    die "abstract method getBasketReview";
}


sub insert_j2 {
    my ($self, $userName, $order) = @_;
    die "abstract method insert";
}


sub insert_j1 {
    my ($self, $values) = @_;
    die "abstract method insert";
}

sub insert {
    my ($invocant, @arguments) = @_;
    return insert_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return insert_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::insert(@arguments) if __PACKAGE__->can('SUPER::insert');
    die "No method insert takes " . scalar(@arguments) . " arguments";
}

# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::user::commerce::inventory::basket::BasketReview ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderInterface ();
use org::allbinary::data::tables::BasicDataTableInterface ();

1;

