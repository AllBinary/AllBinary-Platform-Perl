# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::animation::image::LazyImageRotationAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::animation::AnimationInterfaceFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{layoutIndex} = 0 unless exists $self->{layoutIndex};
    $self->{animationInterfaceFactoryInterface} = undef unless exists $self->{animationInterfaceFactoryInterface};
    $self->{scaleProperties} = ($org::allbinary::media::ScaleProperties::instance // java::lang::Object::jstatic('org::allbinary::media::ScaleProperties', 'instance'));
}


sub new {
    my ($class, $layoutIndex, $associatedLazyAnimationId, $animationInterfaceFactoryInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{layoutIndex} = $layoutIndex;
        $self->{animationInterfaceFactoryInterface} = $animationInterfaceFactoryInterface;
        ($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance()->{hasAnyLazyAnimationFactories} = 1;
        if (java::lang::Object::jsame(do { my $jc = $self->{animationInterfaceFactoryInterface}->{animationBehaviorFactory}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance())
            ) {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", $self);
        }
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
        if ($self->{animationInterfaceFactoryInterface}->getImage()->isReady()) {
            $self->{animationInterfaceFactoryInterface}->setInitialScale($self->{scaleProperties});
            return $self->{animationInterfaceFactoryInterface}->getInstance($instanceId);
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::LazyImageRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::LazyImageRotationAnimation'))->new($self->{layoutIndex}, $instanceId, $self->{scaleProperties}, $self->{animationInterfaceFactoryInterface}, $self->{animationInterfaceFactoryInterface}->{animationBehaviorFactory}->getOrCreateInstance());
        }
}


sub setInitialScale {
    my ($self, $scaleProperties) = @_;
        $self->{scaleProperties} = $scaleProperties;
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::animation::image::LazyImageRotationAnimation ();

1;

