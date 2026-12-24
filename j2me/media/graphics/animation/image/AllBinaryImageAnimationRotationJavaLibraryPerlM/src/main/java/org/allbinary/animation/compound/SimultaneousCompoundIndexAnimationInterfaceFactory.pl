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

package org::allbinary::animation::compound::SimultaneousCompoundIndexAnimationInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::animation::AnimationInterfaceFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{basicAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self->{basicAnimationInterfaceFactoryInterfaceArray};
    $self->{animationBehaviorFactory} = undef unless exists $self->{animationBehaviorFactory};
}


sub new {
    my ($class, $basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{basicAnimationInterfaceFactoryInterfaceArray} = $basicAnimationInterfaceFactoryInterfaceArray;
        $self->{animationBehaviorFactory} = $animationBehaviorFactory;
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
        my $size = scalar(@{$self->{basicAnimationInterfaceFactoryInterfaceArray}});
        my $animationInterfaceArray = [(undef) x ($size)];
        for (my $index = 0; $index < $size; $index++) {
            $animationInterfaceArray->[$index] = $self->{basicAnimationInterfaceFactoryInterfaceArray}->[$index]->getInstance($instanceId);
        }
        return $self->getOrCreate($animationInterfaceArray);
}


sub getOrCreate {
    my ($self, $animationInterfaceArray) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::animation::compound::SimultaneousCompoundIndexAnimation'} // java::lang::Object::jload('org::allbinary::animation::compound::SimultaneousCompoundIndexAnimation'))->new($animationInterfaceArray, $self->{animationBehaviorFactory}->getOrCreateInstance());
}


sub getBasicAnimationInterfaceFactoryInterfaceArray {
    my ($self) = @_;
        return $self->{basicAnimationInterfaceFactoryInterfaceArray};
}


sub setInitialScale {
    my ($self, $scaleProperties) = @_;
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::animation::compound::SimultaneousCompoundIndexAnimation ();

1;

