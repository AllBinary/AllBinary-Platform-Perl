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

package org::allbinary::game::ag::ai::ReverseVelocityBoundsVisitor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::bounds::BoundsVisitorInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{velocityInterface} = undef unless exists $self->{velocityInterface};
    $self->{layerInterface} = undef unless exists $self->{layerInterface};
}


sub new {
    my ($class, $layerInterface) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{layerInterface} = $layerInterface;
        my $velocityInterfaceCompositeInterface = $layerInterface;
        $self->{velocityInterface} = $velocityInterfaceCompositeInterface->getVelocityProperties();
    return $self;
}


sub getX {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{layerInterface}->getXP()) & 0xffffffff));
}


sub getY {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{layerInterface}->getYP()) & 0xffffffff));
}


sub minX {
    my ($self) = @_;
        if ($self->{velocityInterface}->getVelocityXBasicDecimalP()->getUnscaled() < 0) {
            $self->{velocityInterface}->getVelocityXBasicDecimalP()->multiplyint(-1);
        }
}


sub maxX {
    my ($self) = @_;
        if ($self->{velocityInterface}->getVelocityXBasicDecimalP()->getUnscaled() > 0) {
            $self->{velocityInterface}->getVelocityXBasicDecimalP()->multiplyint(-1);
        }
}


sub minY {
    my ($self) = @_;
        if ($self->{velocityInterface}->getVelocityYBasicDecimalP()->getUnscaled() < 0) {
            $self->{velocityInterface}->getVelocityYBasicDecimalP()->multiplyint(-1);
        }
}


sub maxY {
    my ($self) = @_;
        if ($self->{velocityInterface}->getVelocityYBasicDecimalP()->getUnscaled() > 0) {
            $self->{velocityInterface}->getVelocityYBasicDecimalP()->multiplyint(-1);
        }
}

use java::lang::Object ();
use org::allbinary::bounds::BoundsVisitorInterface ();
# lazy: use org::allbinary::game::physics::velocity::VelocityInterface ();
# lazy: use org::allbinary::game::physics::velocity::VelocityInterfaceCompositeInterface ();
# lazy: use org::allbinary::layer::LayerInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();

1;

