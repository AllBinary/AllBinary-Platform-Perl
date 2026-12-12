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

package org::allbinary::layer::event::LayerManagerEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';


sub _init_fields {
    my ($self) = @_;
    $self->{layerInterface} = ($org::allbinary::layer::AllBinaryLayer::NULL_ALLBINARY_LAYER // java::lang::Object::jstatic('org::allbinary::layer::AllBinaryLayer', 'NULL_ALLBINARY_LAYER'));
    $self->{crud} = undef unless exists $self->{crud};
}


sub new {
    my ($class, $layerManager, $crud) = @_;
    my $self = $class->SUPER::new($layerManager);
    _init_fields($self);
        # super(...) made $self above
        $self->{crud} = $crud;
    return $self;
}


sub getLayerInterface {
    my ($self) = @_;
    return $self->SUPER::getLayerInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLayerInterface');
        return $self->{layerInterface};
}


sub setLayerInterface {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::setLayerInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::setLayerInterface');
        $self->{layerInterface} = $layerInterface;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("LayerManagerEvent: \n");
        $stringBuffer->append("LayerInterface: ");
        $stringBuffer->append(java::lang::Object::jstring($self->getLayerInterface()));
        $stringBuffer->append("\nCRUD: ");
        $stringBuffer->append($self->{crud});
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::LayerManager ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();

1;

