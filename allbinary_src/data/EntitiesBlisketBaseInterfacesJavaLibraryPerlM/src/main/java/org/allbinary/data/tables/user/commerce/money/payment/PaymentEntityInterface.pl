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
package org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::BasicDataTableInterface';



sub getLastId {
    my ($self, $userName) = @_;
    return $self->SUPER::getLastId(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getLastId');
    die "abstract method getLastId";
}


sub setDefault {
    my ($self, $userName, $index) = @_;
    return $self->SUPER::setDefault(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setDefault');
    die "abstract method setDefault";
}


sub getDefault {
    my ($self, $userName) = @_;
    return $self->SUPER::getDefault(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getDefault');
    die "abstract method getDefault";
}


sub get {
    my ($self, $userName) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::get');
    die "abstract method get";
}


sub add {
    my ($self, $userName, $paymentInterface) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::business::user::commerce::money::payment::PaymentInterface'))) && __PACKAGE__->can('SUPER::add');
    die "abstract method add";
}


sub remove {
    my ($self, $userName, $index) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::remove');
    die "abstract method remove";
}


sub insert {
    my ($self, $values) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::insert');
    die "abstract method insert";
}

# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::user::commerce::money::payment::PaymentInterface ();
use org::allbinary::data::tables::BasicDataTableInterface ();

1;

