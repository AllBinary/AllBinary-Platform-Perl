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

package org::allbinary::input::accelerometer::AccelerometerSensorFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $allBinaryAccelerometerSensor, 'java::lang::LazyStatic', sub { ($org::allbinary::input::gyro::AllBinaryOrientationSensor::NULL_ALLBINARY_ORIENTATION_SENSOR // java::lang::Object::jstatic('org::allbinary::input::gyro::AllBinaryOrientationSensor', 'NULL_ALLBINARY_ORIENTATION_SENSOR')) };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub init {
    my ($class) = @_;
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $sensorFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeatureFactory'))->getInstance();
        if ($features->isFeature($sensorFeatureFactory->{ORIENTATION_SENSORS})) {
            die java::lang::Throwable::jnew('java::lang::Exception', "No Orientation Sensors");
        } elsif ($features->isFeature($sensorFeatureFactory->{SIMULATED_ORIENTATION_SENSORS})) {
            die java::lang::Throwable::jnew('java::lang::Exception', "No Simulation Sensors");
        } elsif ($features->isFeature($sensorFeatureFactory->{NO_ORIENTATION})) {
            $org::allbinary::input::accelerometer::AccelerometerSensorFactory::allBinaryAccelerometerSensor = ($java::lang::Object::jloaded{'org::allbinary::input::accelerometer::NoAccelerometerSensor'} // java::lang::Object::jload('org::allbinary::input::accelerometer::NoAccelerometerSensor'))->new();
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Not Such SensorFeature");
        }
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::input::accelerometer::AccelerometerSensorFactory::allBinaryAccelerometerSensor;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::SensorFeatureFactory ();
use org::allbinary::input::gyro::AllBinaryOrientationSensor ();
# lazy: use org::allbinary::input::accelerometer::NoAccelerometerSensor ();

1;

