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
package org::allbinary::business::category::CategoryInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::TableMappingInterface','org::allbinary::logic::control::validate::ValidationInterface';



sub getChildNodes {
    my ($self) = @_;
    return $self->SUPER::getChildNodes(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getChildNodes');
    die "abstract method getChildNodes";
}


sub addChildProperty {
    my ($self, $categoryPropertiesInterface) = @_;
    return $self->SUPER::addChildProperty(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::category::properties::CategoryPropertiesInterface'))) && __PACKAGE__->can('SUPER::addChildProperty');
    die "abstract method addChildProperty";
}


sub addChild {
    my ($self, $categoryInterface) = @_;
    return $self->SUPER::addChild(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addChild');
    die "abstract method addChild";
}


sub removeChild {
    my ($self, $categoryInterface) = @_;
    return $self->SUPER::removeChild(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removeChild');
    die "abstract method removeChild";
}


# throws Exception
sub isLeaf {
    my ($self) = @_;
    return $self->SUPER::isLeaf(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isLeaf');
    die "abstract method isLeaf";
}


sub getProperties {
    my ($self) = @_;
    return $self->SUPER::getProperties(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getProperties');
    die "abstract method getProperties";
}


sub setProperties {
    my ($self, $categoryPropertiesInterface) = @_;
    return $self->SUPER::setProperties(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::category::properties::CategoryPropertiesInterface'))) && __PACKAGE__->can('SUPER::setProperties');
    die "abstract method setProperties";
}


sub getHierarchy {
    my ($self) = @_;
    return $self->SUPER::getHierarchy(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHierarchy');
    die "abstract method getHierarchy";
}


sub setHierarchy {
    my ($self, $categoryHierarchyInterface) = @_;
    return $self->SUPER::setHierarchy(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::category::hierarchy::CategoryHierarchyInterface'))) && __PACKAGE__->can('SUPER::setHierarchy');
    die "abstract method setHierarchy";
}


# throws Exception
sub getPath {
    my ($self) = @_;
    return $self->SUPER::getPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPath');
    die "abstract method getPath";
}


# throws Exception
sub getFilePath {
    my ($self) = @_;
    return $self->SUPER::getFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFilePath');
    die "abstract method getFilePath";
}


# throws Exception
sub getWebAppPath {
    my ($self) = @_;
    return $self->SUPER::getWebAppPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWebAppPath');
    die "abstract method getWebAppPath";
}


# throws Exception
sub getRootFilePath {
    my ($self) = @_;
    return $self->SUPER::getRootFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRootFilePath');
    die "abstract method getRootFilePath";
}


# throws Exception
sub log {
    my ($self) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::log');
    die "abstract method log";
}

# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::category::hierarchy::CategoryHierarchyInterface ();
# lazy: use org::allbinary::business::category::properties::CategoryPropertiesInterface ();
use org::allbinary::data::tables::TableMappingInterface ();
use org::allbinary::logic::control::validate::ValidationInterface ();
# lazy: use org::allbinary::logic::io::path::AbPath ();

1;

