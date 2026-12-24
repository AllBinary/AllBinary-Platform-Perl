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

package org::allbinary::business::category::CategoryComponent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::category::CategoryView','org::allbinary::logic::visual::transform::TransformInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{NO_TYPE} = 0;
}


sub new {
    my ($class, $categoryInterface) = @_;
    @{$java::lang::Object::jpre{$class}}{'NO_TYPE'} = (0); my $self = $class->SUPER::new($categoryInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getTypeId {
    my ($self) = @_;
    return $self->SUPER::getTypeId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTypeId');
        return $self->{NO_TYPE};
}


sub getTransformDocumentInterface {
    my ($self) = @_;
    return $self->SUPER::getTransformDocumentInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransformDocumentInterface');
        return undef;
}


# throws Exception
sub getTransformInfoInterface {
    my ($self) = @_;
    return $self->SUPER::getTransformInfoInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransformInfoInterface');
        return undef;
}


sub setTransformDocumentInterface {
    my ($self, $viewDocumentInterface) = @_;
    return $self->SUPER::setTransformDocumentInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::visual::transform::data::TransformDocumentInterface'))) && __PACKAGE__->can('SUPER::setTransformDocumentInterface');
}


# throws Exception
sub toXmlDoc {
    my ($self) = @_;
    return $self->SUPER::toXmlDoc(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toXmlDoc');
        my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create();
        $document->appendChild('org::allbinary::business::category::CategoryView'->new($self->getCategoryInterface())->toXmlNode($document));
        return $document;
}


# throws Exception
sub view {
    my ($self) = @_;
    return $self->SUPER::view(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::view');
        return undef;
}

use java::lang::Object ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
use org::allbinary::logic::visual::transform::TransformInterface ();
# lazy: use org::allbinary::logic::visual::transform::data::TransformDocumentInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::w3c::dom::Document ();
use org::allbinary::business::category::CategoryView ();

1;

