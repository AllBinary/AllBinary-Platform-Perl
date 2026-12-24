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

package org::allbinary::animation::IndependentVectorExplosionRotationAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{framePoints} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_INT_ARRAY_ARRAY_ARRAY};
    $self->{vectorInfo} = undef unless exists $self->{vectorInfo};
    $self->{basicColor} = undef unless exists $self->{basicColor};
    $self->{vectorAnimationFactoryInterface} = undef unless exists $self->{vectorAnimationFactoryInterface};
    $self->{vectorExplosionGenerator} = ($java::lang::Object::jloaded{'org::allbinary::animation::VectorExplosionGenerator'} // java::lang::Object::jload('org::allbinary::animation::VectorExplosionGenerator'))->getInstance();
}


sub new {
    my ($class, $vectorInfo, $basicColor, $vectorAnimationFactoryInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{vectorInfo} = $vectorInfo;
        $self->{basicColor} = $basicColor;
        $self->{vectorAnimationFactoryInterface} = $vectorAnimationFactoryInterface;
        $self->init();
    return $self;
}


# throws Exception
sub init {
    my ($self) = @_;
        $self->{framePoints} = ($java::lang::Object::jloaded{'org::allbinary::animation::VectorRotationGenerator'} // java::lang::Object::jload('org::allbinary::animation::VectorRotationGenerator'))->getInstance()->getInstance($self->{vectorInfo});
}


# throws Exception
sub getInstanceAnimation {
    my ($self, $animationInterface) = @_;
        my $frame = 0;
        if (defined($animationInterface)) {
            my $rotationAnimationInterface = $animationInterface;
            $frame = $rotationAnimationInterface->getFrame();
        }
        my $points = $self->{vectorExplosionGenerator}->getInstance($self->{framePoints}->[$frame], 6, $self->{vectorExplosionGenerator}->{ROTATION});
        return $self->{vectorAnimationFactoryInterface}->getInstance($points, $self->{basicColor});
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::vector::VectorInfo ();
use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::VectorRotationGenerator ();
# lazy: use org::allbinary::animation::VectorExplosionGenerator ();

1;

