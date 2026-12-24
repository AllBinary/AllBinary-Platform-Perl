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

package org::allbinary::input::gyro::SensorGameUpdateProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{inputSensor} = undef unless exists $self->{inputSensor};
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub setInputSensor {
    my ($self, $inputSensor) = @_;
        $self->{inputSensor} = $inputSensor;
}


sub getInputSensor {
    my ($self) = @_;
        return $self->{inputSensor};
}


# throws Exception
sub process {
    my ($self, $anyType) = @_;
}


# throws Exception
sub sendNotifications {
    my ($self, $anyType) = @_;
}


sub isAnySensor {
    my ($self) = @_;
        if (java::lang::Object::jsame(do { my $jc = $self->{inputSensor}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::input::NoAllBinarySensor'} // java::lang::Object::jload('org::allbinary::input::NoAllBinarySensor'))->getInstance())
            ) {
            return 0;
        } else {
            return 1;
        }
}


sub setNoSensors {
    my ($self) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::input::gyro::GyroSensorFactory'} // java::lang::Object::jload('org::allbinary::input::gyro::GyroSensorFactory'))->getInstance()->setCompleteMotionGestureInputEventListener(($java::lang::Object::jloaded{'org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener'} // java::lang::Object::jload('org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener'))->getInstance());
        ($java::lang::Object::jloaded{'org::allbinary::input::accelerometer::AccelerometerSensorFactory'} // java::lang::Object::jload('org::allbinary::input::accelerometer::AccelerometerSensorFactory'))->getInstance()->setCompleteMotionGestureInputEventListener(($java::lang::Object::jloaded{'org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener'} // java::lang::Object::jload('org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener'))->getInstance());
        $self->setInputSensor(($java::lang::Object::jloaded{'org::allbinary::input::NoAllBinarySensor'} // java::lang::Object::jload('org::allbinary::input::NoAllBinarySensor'))->getInstance());
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener ();
# lazy: use org::allbinary::input::AllBinarySensor ();
# lazy: use org::allbinary::input::NoAllBinarySensor ();
# lazy: use org::allbinary::input::accelerometer::AccelerometerSensorFactory ();
# lazy: use org::allbinary::input::gyro::GyroSensorFactory ();

1;

