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
    my $self = bless({}, $class);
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
        if (java::lang::Object::jsame($self->{inputSensor}, 'org::allbinary::input::NoAllBinarySensor'->getInstance())
            ) {
            return 0;
        } else {
            return 1;
        }
}


sub setNoSensors {
    my ($self) = @_;
        'org::allbinary::input::gyro::GyroSensorFactory'->getInstance()->setCompleteMotionGestureInputEventListener('org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener'->getInstance());
        'org::allbinary::input::accelerometer::AccelerometerSensorFactory'->getInstance()->setCompleteMotionGestureInputEventListener('org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener'->getInstance());
        $self->setInputSensor('org::allbinary::input::NoAllBinarySensor'->getInstance());
}

use java::lang::Object ();
use org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener ();
use org::allbinary::input::AllBinarySensor ();
use org::allbinary::input::NoAllBinarySensor ();
use org::allbinary::input::accelerometer::AccelerometerSensorFactory ();
use org::allbinary::input::gyro::GyroSensorFactory ();

1;

