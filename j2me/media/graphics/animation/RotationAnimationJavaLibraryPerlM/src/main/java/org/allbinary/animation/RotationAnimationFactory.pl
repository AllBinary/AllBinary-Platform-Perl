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

package org::allbinary::animation::RotationAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::animation::AnimationInterfaceFactoryInterface','org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{totalAngle} = 0 unless exists $self->{totalAngle};
    $self->{angleIncrement} = 0 unless exists $self->{angleIncrement};
}


sub createFactory {
    my ($class) = @_;
        my $totalAngle = ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE};
        return 'org::allbinary::animation::RotationAnimationFactory'->new($totalAngle, ((int((((((int($totalAngle / ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()->getGameControlFidelity())) & 4294967295) ^ 2147483648) - 2147483648))) + 32768) % 65536 - 32768));
}


sub new {
    my ($class, $totalAngle, $angleIncrement) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{totalAngle} = $totalAngle;
        $self->{angleIncrement} = $angleIncrement;
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::animation::NullRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::NullRotationAnimation'))->createTotalAngle(($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance($self->{angleIncrement}), $self->{totalAngle}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))->getInstance());
}


# throws Exception
sub getInstanceAnimation {
    my ($self, $animationInterface) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::animation::NullRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::NullRotationAnimation'))->createTotalAngle(($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance($self->{angleIncrement}), $self->{totalAngle}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))->getInstance());
}


sub setInitialScale {
    my ($self, $scaleProperties) = @_;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::media::ScaleProperties ();
use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::NullRotationAnimation ();
# lazy: use org::allbinary::animation::AnimationBehavior ();

1;

