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

package org::allbinary::animation::VectorExplosionAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{vectorExplosionGenerator} = ($java::lang::Object::jloaded{'org::allbinary::animation::VectorExplosionGenerator'} // java::lang::Object::jload('org::allbinary::animation::VectorExplosionGenerator'))->getInstance();
    $self->{basicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE};
    $self->{animationBehaviorFactory} = undef unless exists $self->{animationBehaviorFactory};
}


sub new {
    my ($class, $basicColor, $animationBehaviorFactory) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{animationBehaviorFactory} = $animationBehaviorFactory;
        $self->setBasicColorP($basicColor);
    return $self;
}


# throws Exception
sub getInstanceAnimation {
    my ($self, $animationInterface) = @_;
        my $vectorRotationAnimationInterface = $animationInterface;
        my $frame = $vectorRotationAnimationInterface->getFrame();
        my $framePoints = $vectorRotationAnimationInterface->getPoints($frame);
        my $points = $self->{vectorExplosionGenerator}->getInstance($framePoints, 6, $self->{vectorExplosionGenerator}->{ROTATION});
        return ($java::lang::Object::jloaded{'org::allbinary::animation::VectorRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::VectorRotationAnimation'))->new($points, $self->getBasicColorP(), $self->{animationBehaviorFactory}->getOrCreateInstance());
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
        $self->{basicColor} = $basicColor;
}


sub getBasicColorP {
    my ($self) = @_;
        return $self->{basicColor};
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::VectorExplosionGenerator ();
# lazy: use org::allbinary::animation::VectorRotationAnimation ();

1;

