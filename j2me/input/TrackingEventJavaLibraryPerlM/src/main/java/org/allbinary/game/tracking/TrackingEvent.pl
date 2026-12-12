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

package org::allbinary::game::tracking::TrackingEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';


sub _init_fields {
    my ($self) = @_;
    $self->{layerInterface} = ($org::allbinary::layer::AllBinaryLayer::NULL_ALLBINARY_LAYER // java::lang::Object::jstatic('org::allbinary::layer::AllBinaryLayer', 'NULL_ALLBINARY_LAYER'));
}


sub new {
    my ($class, $allBinaryLayerInterface) = @_;
    my $self = $class->SUPER::new($allBinaryLayerInterface);
    _init_fields($self);
        # super(...) made $self above
        if (!java::lang::Object::jsame($allBinaryLayerInterface, ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEventHandler'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEventHandler'))->getInstance())
            ) {
            $self->setLayerInterface($allBinaryLayerInterface);
        }
    return $self;
}


sub init {
    my ($self, $anyType) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::init');
        $self->setSource($anyType);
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


sub setLayerInterfaceForCircularStaticPool {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::setLayerInterfaceForCircularStaticPool(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::setLayerInterfaceForCircularStaticPool');
        $self->{layerInterface} = $layerInterface;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("TrackingEvent: \n");
        $stringBuffer->append("LayerInterface: ");
        $stringBuffer->append(java::lang::Object::jstring($self->{layerInterface}));
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::game::tracking::TrackingEventHandler ();

1;

