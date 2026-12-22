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
package org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::BasicDataTableInterface';



# throws Exception
sub getStoreFrontInterface {
    my ($self, $name) = @_;
    return $self->SUPER::getStoreFrontInterface(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getStoreFrontInterface');
    die "abstract method getStoreFrontInterface";
}


sub getStoreFrontNames {
    my ($self) = @_;
    return $self->SUPER::getStoreFrontNames(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStoreFrontNames');
    die "abstract method getStoreFrontNames";
}


sub delete {
    my ($self, $value) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::delete');
    die "abstract method delete";
}


sub insert {
    my ($self, $values) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::insert');
    die "abstract method insert";
}


sub update {
    my ($self, $updatedValues) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::update');
    die "abstract method update";
}

use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
use org::allbinary::data::tables::BasicDataTableInterface ();

1;

