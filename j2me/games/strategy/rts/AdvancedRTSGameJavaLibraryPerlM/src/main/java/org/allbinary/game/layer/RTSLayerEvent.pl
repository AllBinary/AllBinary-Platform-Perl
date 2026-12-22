# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify

package org::allbinary::game::layer::RTSLayerEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';


sub _init_fields {
    my ($self) = @_;
    $self->{rtsLayer} = ($org::allbinary::game::layer::NullPathFindingLayer::NULL_PATH_FINDING_LAYER // java::lang::Object::jstatic('org::allbinary::game::layer::NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'));
}


sub new {
    my ($class, $rtsLayer) = @_;
    my $self = $class->SUPER::new($rtsLayer);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("RTSLayerEvent: \n");
        $stringBuffer->append("RTSLayer: ");
        $stringBuffer->append(java::lang::Object::jstring($self->getRtsLayer()));
        return java::lang::Object::jstring($stringBuffer);
}


sub getRtsLayer {
    my ($self) = @_;
    return $self->SUPER::getRtsLayer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRtsLayer');
        return $self->{rtsLayer};
}


sub setRtsLayer {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::setRtsLayer(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRtsLayer');
        $self->{rtsLayer} = $rtsLayer;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::game::layer::NullPathFindingLayer ();

1;

