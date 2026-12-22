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
package org::allbinary::data::tables::transform::info::TransformInfoEntityInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::BasicDataTableInterface';



# throws Exception
sub get {
    my ($self, $name, $propertiesHashMap, $pageContext) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::get');
    die "abstract method get";
}


# throws Exception
sub getObjectConfigs {
    my ($self, $storeName) = @_;
    return $self->SUPER::getObjectConfigs(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getObjectConfigs');
    die "abstract method getObjectConfigs";
}


# throws Exception
sub getNames {
    my ($self, $storeName) = @_;
    return $self->SUPER::getNames(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getNames');
    die "abstract method getNames";
}


sub delete {
    my ($self, $name) = @_;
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
# use javax::servlet::jsp::PageContext ();
use org::allbinary::data::tables::BasicDataTableInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();

1;

