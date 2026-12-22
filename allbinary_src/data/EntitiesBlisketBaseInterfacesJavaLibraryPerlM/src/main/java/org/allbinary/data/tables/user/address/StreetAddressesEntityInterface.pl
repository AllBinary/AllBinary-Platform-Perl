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
package org::allbinary::data::tables::user::address::StreetAddressesEntityInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::BasicDataTableInterface';



sub remove {
    my ($self, $index) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::remove');
    die "abstract method remove";
}


sub add {
    my ($self, $address) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::address::StreetAddress'))) && __PACKAGE__->can('SUPER::add');
    die "abstract method add";
}


sub update {
    my ($self, $address) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::address::StreetAddress'))) && __PACKAGE__->can('SUPER::update');
    die "abstract method update";
}


sub getLastId {
    my ($self) = @_;
    return $self->SUPER::getLastId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLastId');
    die "abstract method getLastId";
}


sub getDefault {
    my ($self) = @_;
    return $self->SUPER::getDefault(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDefault');
    die "abstract method getDefault";
}


sub setDefault {
    my ($self, $value) = @_;
    return $self->SUPER::setDefault(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDefault');
    die "abstract method setDefault";
}

# lazy: use org::allbinary::business::user::address::StreetAddress ();
use org::allbinary::data::tables::BasicDataTableInterface ();

1;

