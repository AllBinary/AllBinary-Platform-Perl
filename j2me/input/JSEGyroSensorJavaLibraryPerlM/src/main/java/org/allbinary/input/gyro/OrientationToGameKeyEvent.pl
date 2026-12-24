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

package org::allbinary::input::gyro::OrientationToGameKeyEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{allBinaryGyroSensor} = undef unless exists $self->{allBinaryGyroSensor};
    $self->{MIN} = 15;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeatureFactory'))->getInstance()->{NO_ORIENTATION})) {
            $self->{allBinaryGyroSensor} = ($java::lang::Object::jloaded{'org::allbinary::input::gyro::NoGyroSensor'} // java::lang::Object::jload('org::allbinary::input::gyro::NoGyroSensor'))->new();
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Not Such Feature");
        }
    return $self;
}


sub setAllBinaryGyroSensor {
    my ($self, $allBinaryGyroSensor) = @_;
        $self->{allBinaryGyroSensor} = $allBinaryGyroSensor;
}


sub getAllBinaryGyroSensor {
    my ($self) = @_;
        return $self->{allBinaryGyroSensor};
}


# throws Exception
sub process {
    my ($self) = @_;
}


# throws Exception
sub updateGameKeyEvents {
    my ($self, $orientation, $yaw, $pitch, $roll) = @_;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::SensorFeatureFactory ();
# lazy: use org::allbinary::logic::math::Orientation ();
# lazy: use org::allbinary::input::gyro::NoGyroSensor ();

1;

