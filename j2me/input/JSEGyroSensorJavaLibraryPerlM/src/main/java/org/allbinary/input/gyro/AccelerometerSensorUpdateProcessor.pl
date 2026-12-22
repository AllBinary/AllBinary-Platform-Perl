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

package org::allbinary::input::gyro::AccelerometerSensorUpdateProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::canvas::Processor';


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


# throws Exception
sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        my $sensorFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeatureFactory'))->getInstance();
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature($sensorFeatureFactory->{ORIENTATION_SENSORS})) {
            ($java::lang::Object::jloaded{'org::allbinary::input::accelerometer::AccelerometerSensorFactory'} // java::lang::Object::jload('org::allbinary::input::accelerometer::AccelerometerSensorFactory'))->getInstance()->setCompleteMotionGestureInputEventListener(($java::lang::Object::jloaded{'org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener'} // java::lang::Object::jload('org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener'))->new());
        } elsif (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature($sensorFeatureFactory->{SIMULATED_ORIENTATION_SENSORS})) {
            ($java::lang::Object::jloaded{'org::allbinary::input::accelerometer::AccelerometerSensorFactory'} // java::lang::Object::jload('org::allbinary::input::accelerometer::AccelerometerSensorFactory'))->getInstance()->setCompleteMotionGestureInputEventListener(($java::lang::Object::jloaded{'org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener'} // java::lang::Object::jload('org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener'))->new());
        } elsif (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature($sensorFeatureFactory->{NO_ORIENTATION})) {
            ($java::lang::Object::jloaded{'org::allbinary::input::accelerometer::AccelerometerSensorFactory'} // java::lang::Object::jload('org::allbinary::input::accelerometer::AccelerometerSensorFactory'))->getInstance()->setCompleteMotionGestureInputEventListener(($java::lang::Object::jloaded{'org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener'} // java::lang::Object::jload('org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener'))->getInstance());
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Sensor Feature Not Set");
        }
}

use java::lang::Object ();
use org::allbinary::canvas::Processor ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::SensorFeatureFactory ();
# lazy: use org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener ();
# lazy: use org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener ();
# lazy: use org::allbinary::input::accelerometer::AccelerometerSensorFactory ();

1;

