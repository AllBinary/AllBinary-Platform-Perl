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

package org::allbinary::media::graphics::geography::map::racetrack::RaceTrackFrictionProperties;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{ROAD_FRICTION_NOMINATOR} = 0 unless exists $self->{ROAD_FRICTION_NOMINATOR};
    $self->{GROUND_FRICTION_NOMINATOR} = 0 unless exists $self->{GROUND_FRICTION_NOMINATOR};
}


sub new {
    my ($class, $roadFriction, $groundFriction) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{ROAD_FRICTION_NOMINATOR} = ((((($java::lang::Object::jloaded{'org::allbinary::game::physics::friction::FrictionData'} // java::lang::Object::jload('org::allbinary::game::physics::friction::FrictionData'))->getFrictionDenominator() - $roadFriction) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{GROUND_FRICTION_NOMINATOR} = ((((($java::lang::Object::jloaded{'org::allbinary::game::physics::friction::FrictionData'} // java::lang::Object::jload('org::allbinary::game::physics::friction::FrictionData'))->getFrictionDenominator() - $groundFriction) & 4294967295) ^ 2147483648) - 2147483648);
    return $self;
}


sub getRoadFrictionNominator {
    my ($self) = @_;
        return $self->{ROAD_FRICTION_NOMINATOR};
}


sub getGroundFrictionNominator {
    my ($self) = @_;
        return $self->{GROUND_FRICTION_NOMINATOR};
}

use java::lang::Object ();
# lazy: use org::allbinary::game::physics::friction::FrictionData ();

1;

