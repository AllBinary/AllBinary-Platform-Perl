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

package org::allbinary::input::gyro::GyroSensorFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $allBinaryGyroSensor, 'java::lang::LazyStatic', sub { ($org::allbinary::input::gyro::AllBinaryOrientationSensor::NULL_ALLBINARY_ORIENTATION_SENSOR // java::lang::Object::jstatic('org::allbinary::input::gyro::AllBinaryOrientationSensor', 'NULL_ALLBINARY_ORIENTATION_SENSOR')) };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub init {
    my ($class) = @_;
        $org::allbinary::input::gyro::GyroSensorFactory::allBinaryGyroSensor = ($java::lang::Object::jloaded{'org::allbinary::input::gyro::NoGyroSensor'} // java::lang::Object::jload('org::allbinary::input::gyro::NoGyroSensor'))->new();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::input::gyro::GyroSensorFactory::allBinaryGyroSensor;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::input::gyro::AllBinaryOrientationSensor ();
# lazy: use org::allbinary::input::gyro::NoGyroSensor ();

1;

