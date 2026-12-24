# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::game::layer::AdvancedRTSProperties;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{shakeListener} = undef unless exists $self->{shakeListener};
    $self->{vibration} = undef unless exists $self->{vibration};
    $self->{duration} = 0 unless exists $self->{duration};
    $self->{waypointBehaviorBase} = undef unless exists $self->{waypointBehaviorBase};
}


sub createPropertiesSimulated {
    my ($class) = @_;
        return 'org::allbinary::game::layer::AdvancedRTSProperties'->new(($org::allbinary::animation::transition::shake::NoShakeAnimationListener::NO_SHAKE_ANIMATION_LISTENER // java::lang::Object::jstatic('org::allbinary::animation::transition::shake::NoShakeAnimationListener', 'NO_SHAKE_ANIMATION_LISTENER')), ($org::allbinary::media::AllBinaryNoVibration::NO_VIBRATION // java::lang::Object::jstatic('org::allbinary::media::AllBinaryNoVibration', 'NO_VIBRATION')), 0, ($java::lang::Object::jloaded{'org::allbinary::game::layer::WaypointBehaviorBase'} // java::lang::Object::jload('org::allbinary::game::layer::WaypointBehaviorBase'))->new());
}


sub createProperties {
    my ($class) = @_;
        return 'org::allbinary::game::layer::AdvancedRTSProperties'->new(($java::lang::Object::jloaded{'org::allbinary::animation::transition::shake::ShakeAnimationListenerFactory'} // java::lang::Object::jload('org::allbinary::animation::transition::shake::ShakeAnimationListenerFactory'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::media::AllBinaryVibration'} // java::lang::Object::jload('org::allbinary::media::AllBinaryVibration'))->getInstance(), ((((int(($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()->{VIBRATION}->getValue() // java::lang::Object::jnpe()) * 100) & 4294967295) ^ 2147483648) - 2147483648), ($java::lang::Object::jloaded{'org::allbinary::game::layer::WaypointBehaviorBase'} // java::lang::Object::jload('org::allbinary::game::layer::WaypointBehaviorBase'))->new());
}


sub new {
    my ($class, $shakeListener, $vibration, $duration, $waypointBehaviorBase) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{shakeListener} = $shakeListener;
        $self->{vibration} = $vibration;
        $self->{duration} = $duration;
        $self->{waypointBehaviorBase} = $waypointBehaviorBase;
    return $self;
}

use java::lang::Object ();
use org::allbinary::animation::transition::shake::NoShakeAnimationListener ();
# lazy: use org::allbinary::animation::transition::shake::ShakeAnimationListener ();
# lazy: use org::allbinary::animation::transition::shake::ShakeAnimationListenerFactory ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();
# lazy: use org::allbinary::game::tick::TickableInterface ();
use org::allbinary::media::AllBinaryNoVibration ();
# lazy: use org::allbinary::media::AllBinaryVibration ();
# lazy: use org::allbinary::media::AllBinaryVibrationME ();
# lazy: use org::allbinary::game::layer::WaypointBehaviorBase ();

1;

