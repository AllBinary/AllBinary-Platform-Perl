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
package org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface';



sub containsView {
    my ($self, $transformInfoInterface) = @_;
    return $self->SUPER::containsView(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::visual::transform::info::TransformInfoInterface'))) && __PACKAGE__->can('SUPER::containsView');
    die "abstract method containsView";
}


# throws Exception
sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
    die "abstract method getName";
}


# throws Exception
sub getTransformsGroup {
    my ($self, $group) = @_;
    return $self->SUPER::getTransformsGroup(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getTransformsGroup');
    die "abstract method getTransformsGroup";
}


# throws Exception
sub getTransforms {
    my ($self) = @_;
    return $self->SUPER::getTransforms(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransforms');
    die "abstract method getTransforms";
}


# throws Exception
sub getParentTransforms {
    my ($self) = @_;
    return $self->SUPER::getParentTransforms(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getParentTransforms');
    die "abstract method getParentTransforms";
}


# throws Exception
sub getGroupTransforms {
    my ($self) = @_;
    return $self->SUPER::getGroupTransforms(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGroupTransforms');
    die "abstract method getGroupTransforms";
}


# throws Exception
sub getOutputTypeName {
    my ($self) = @_;
    return $self->SUPER::getOutputTypeName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getOutputTypeName');
    die "abstract method getOutputTypeName";
}


sub setOutputTypeName {
    my ($self, $value) = @_;
    return $self->SUPER::setOutputTypeName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setOutputTypeName');
    die "abstract method setOutputTypeName";
}


# throws Exception
sub getInputOutputTypeName {
    my ($self) = @_;
    return $self->SUPER::getInputOutputTypeName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInputOutputTypeName');
    die "abstract method getInputOutputTypeName";
}


# throws Exception
sub getInputOutputTypeFile {
    my ($self) = @_;
    return $self->SUPER::getInputOutputTypeFile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInputOutputTypeFile');
    die "abstract method getInputOutputTypeFile";
}


# throws Exception
sub getImportUriPath {
    my ($self) = @_;
    return $self->SUPER::getImportUriPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getImportUriPath');
    die "abstract method getImportUriPath";
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
    die "abstract method toString";
}

# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();

1;

