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

package org::allbinary::game::configuration::feature::SensorFeatureFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::configuration::feature::SensorFeatureFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NO_ORIENTATION} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeature'))->new("No Orientation");
    $self->{ORIENTATION_SENSORS} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeature'))->new("Orientation Sensors");
    $self->{SIMULATED_ORIENTATION_SENSORS} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeature'))->new("Simulated Orientation Sensors");
    $self->{YAW} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeature'))->new("Yaw");
    $self->{YAW_MINUS_RIGHT_PLUS_LEFT} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeature'))->new("Yaw -Right +Left");
    $self->{YAW_MINUS_LEFT_PLUS_RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeature'))->new("Yaw -Left +Right ");
    $self->{PITCH} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeature'))->new("Pitch");
    $self->{ROLL} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeature'))->new("Roll");
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::configuration::feature::SensorFeatureFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::feature::SensorFeature ();

1;

