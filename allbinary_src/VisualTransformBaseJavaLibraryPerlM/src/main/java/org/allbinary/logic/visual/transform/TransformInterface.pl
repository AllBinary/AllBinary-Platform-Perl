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
package org::allbinary::logic::visual::transform::TransformInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface','org::allbinary::logic::visual::transform::info::CompositeTransformInfoInterface';



sub getTypeId {
    my ($self) = @_;
    return $self->SUPER::getTypeId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTypeId');
    die "abstract method getTypeId";
}


sub setTransformDocumentInterface {
    my ($self, $viewDocumentInterface) = @_;
    return $self->SUPER::setTransformDocumentInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::visual::transform::data::TransformDocumentInterface'))) && __PACKAGE__->can('SUPER::setTransformDocumentInterface');
    die "abstract method setTransformDocumentInterface";
}


sub getTransformDocumentInterface {
    my ($self) = @_;
    return $self->SUPER::getTransformDocumentInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransformDocumentInterface');
    die "abstract method getTransformDocumentInterface";
}


# throws Exception
sub view {
    my ($self) = @_;
    return $self->SUPER::view(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::view');
    die "abstract method view";
}

use org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface ();
# lazy: use org::allbinary::logic::visual::transform::data::TransformDocumentInterface ();
use org::allbinary::logic::visual::transform::info::CompositeTransformInfoInterface ();

1;

