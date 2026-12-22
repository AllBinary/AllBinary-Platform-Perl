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
package org::allbinary::business::category::properties::CategoryPropertiesInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::TableMappingInterface','org::allbinary::logic::control::validate::ValidationInterface';



sub setValue {
    my ($self, $value) = @_;
    return $self->SUPER::setValue(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setValue');
    die "abstract method setValue";
}


sub getValue {
    my ($self) = @_;
    return $self->SUPER::getValue(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getValue');
    die "abstract method getValue";
}


# throws Exception
sub getWebAppPath {
    my ($self) = @_;
    return $self->SUPER::getWebAppPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWebAppPath');
    die "abstract method getWebAppPath";
}


# throws Exception
sub getPath {
    my ($self, $categoryHierarchyInterface) = @_;
    return $self->SUPER::getPath(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::category::hierarchy::CategoryHierarchyInterface'))) && __PACKAGE__->can('SUPER::getPath');
    die "abstract method getPath";
}


# throws Exception
sub getFileName {
    my ($self) = @_;
    return $self->SUPER::getFileName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFileName');
    die "abstract method getFileName";
}


# throws Exception
sub isRoot {
    my ($self) = @_;
    return $self->SUPER::isRoot(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRoot');
    die "abstract method isRoot";
}


# throws Exception
sub isRealRoot {
    my ($self) = @_;
    return $self->SUPER::isRealRoot(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRealRoot');
    die "abstract method isRealRoot";
}

# lazy: use org::allbinary::business::category::hierarchy::CategoryHierarchyInterface ();
use org::allbinary::data::tables::TableMappingInterface ();
use org::allbinary::logic::control::validate::ValidationInterface ();
# lazy: use org::allbinary::logic::io::path::AbPath ();

1;

