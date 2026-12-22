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
package org::allbinary::data::tree::category::CategoryLoaderInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tree::category::CategoryModifierTreeInterface';



sub getDoc {
    my ($self, $categoryInterface) = @_;
    return $self->SUPER::getDoc(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::category::CategoryInterface'))) && __PACKAGE__->can('SUPER::getDoc');
    die "abstract method getDoc";
}


sub get {
    my ($self, $categoryInterface) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::category::CategoryInterface'))) && __PACKAGE__->can('SUPER::get');
    die "abstract method get";
}


sub getAll {
    my ($self, $categoryInterface) = @_;
    return $self->SUPER::getAll(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::category::CategoryInterface'))) && __PACKAGE__->can('SUPER::getAll');
    die "abstract method getAll";
}

# lazy: use org::allbinary::business::category::CategoryInterface ();
# lazy: use org::w3c::dom::Document ();
use org::allbinary::data::tree::category::CategoryModifierTreeInterface ();

1;

