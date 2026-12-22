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
package org::allbinary::business::user::commerce::inventory::item::OrderItemInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::user::commerce::inventory::item::ItemInterface';



sub setGroup {
    my ($self, $value) = @_;
    return $self->SUPER::setGroup(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setGroup');
    die "abstract method setGroup";
}


sub setTax {
    my ($self, $value) = @_;
    return $self->SUPER::setTax(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTax');
    die "abstract method setTax";
}


sub setShippingType {
    my ($self, $value) = @_;
    return $self->SUPER::setShippingType(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setShippingType');
    die "abstract method setShippingType";
}


sub setShippingCost {
    my ($self, $value) = @_;
    return $self->SUPER::setShippingCost(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setShippingCost');
    die "abstract method setShippingCost";
}


sub setShippingAddress {
    my ($self, $value) = @_;
    return $self->SUPER::setShippingAddress(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::address::StreetAddress'))) && __PACKAGE__->can('SUPER::setShippingAddress');
    die "abstract method setShippingAddress";
}


sub setSpecial {
    my ($self, $value) = @_;
    return $self->SUPER::setSpecial(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSpecial');
    die "abstract method setSpecial";
}


sub getGroup {
    my ($self) = @_;
    return $self->SUPER::getGroup(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGroup');
    die "abstract method getGroup";
}


sub getTax {
    my ($self) = @_;
    return $self->SUPER::getTax(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTax');
    die "abstract method getTax";
}


sub getShippingType {
    my ($self) = @_;
    return $self->SUPER::getShippingType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getShippingType');
    die "abstract method getShippingType";
}


sub getShippingCost {
    my ($self) = @_;
    return $self->SUPER::getShippingCost(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getShippingCost');
    die "abstract method getShippingCost";
}


sub getShippingAddress {
    my ($self) = @_;
    return $self->SUPER::getShippingAddress(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getShippingAddress');
    die "abstract method getShippingAddress";
}


sub getSpecial {
    my ($self) = @_;
    return $self->SUPER::getSpecial(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecial');
    die "abstract method getSpecial";
}

# lazy: use org::allbinary::business::user::address::StreetAddress ();
use org::allbinary::business::user::commerce::inventory::item::ItemInterface ();

1;

