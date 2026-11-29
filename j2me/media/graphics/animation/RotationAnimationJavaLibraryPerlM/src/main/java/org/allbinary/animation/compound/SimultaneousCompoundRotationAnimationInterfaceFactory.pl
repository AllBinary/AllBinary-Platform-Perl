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

package org::allbinary::animation::compound::SimultaneousCompoundRotationAnimationInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::compound::CompoundAnimationInterfaceFactory';



sub new {
    my ($class, $basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory) = @_;
    my $self = $class->SUPER::new($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory);
        # super(...) made $self above
        if (java::lang::Object::jsame($animationBehaviorFactory, 'org::allbinary::animation::AnimationBehaviorFactory'->getInstance())
            ) {
            'org::allbinary::logic::communication::log::ForcedLogUtil'->log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", $self);
        }
    return $self;
}


sub createArray {
    my ($self, $size) = @_;
    return $self->SUPER::createArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::createArray');
        return [(undef) x ($size)];
}


sub createAnimation {
    my ($self, $animationInterfaceArray) = @_;
    return $self->SUPER::createAnimation(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::createAnimation');
        return 'org::allbinary::animation::compound::SimultaneousCompoundRotationAnimation'->new($animationInterfaceArray, $self->{animationBehaviorFactory}->getOrCreateInstance());
}

use java::lang::Object ();
use org::allbinary::animation::Animation ();
use org::allbinary::animation::AnimationBehaviorFactory ();
use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
use org::allbinary::animation::RotationAnimation ();
use org::allbinary::logic::communication::log::ForcedLogUtil ();
use org::allbinary::animation::compound::CompoundAnimationInterfaceFactory ();
use org::allbinary::animation::compound::SimultaneousCompoundRotationAnimation ();

1;

