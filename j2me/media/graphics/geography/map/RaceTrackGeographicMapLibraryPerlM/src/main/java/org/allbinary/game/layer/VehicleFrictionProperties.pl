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

package org::allbinary::game::layer::VehicleFrictionProperties;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::physics::FrictionProperties';


sub _init_fields {
    my ($self) = @_;
    $self->{TIRE_FRICTION_NOMINATOR} = 0 unless exists $self->{TIRE_FRICTION_NOMINATOR};
    $self->{BRAKE_FRICTION_NOMINATOR} = 0 unless exists $self->{BRAKE_FRICTION_NOMINATOR};
    $self->{AIR_FRICTION_NOMINATOR} = 0 unless exists $self->{AIR_FRICTION_NOMINATOR};
    $self->{CRASH_FRICTION_NOMINATOR} = 0 unless exists $self->{CRASH_FRICTION_NOMINATOR};
}


sub new {
    my ($class, $tireFriction, $brakeFriction, $airFriction, $crashFriction) = @_;
    @{$java::lang::Object::jpre{$class}}{'TIRE_FRICTION_NOMINATOR', 'BRAKE_FRICTION_NOMINATOR', 'AIR_FRICTION_NOMINATOR', 'CRASH_FRICTION_NOMINATOR'} = (0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{TIRE_FRICTION_NOMINATOR} = ((((($java::lang::Object::jloaded{'org::allbinary::game::physics::friction::FrictionData'} // java::lang::Object::jload('org::allbinary::game::physics::friction::FrictionData'))->getFrictionDenominator() - $tireFriction) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{BRAKE_FRICTION_NOMINATOR} = ((((($java::lang::Object::jloaded{'org::allbinary::game::physics::friction::FrictionData'} // java::lang::Object::jload('org::allbinary::game::physics::friction::FrictionData'))->getFrictionDenominator() - $brakeFriction) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{AIR_FRICTION_NOMINATOR} = ((((($java::lang::Object::jloaded{'org::allbinary::game::physics::friction::FrictionData'} // java::lang::Object::jload('org::allbinary::game::physics::friction::FrictionData'))->getFrictionDenominator() - $airFriction) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{CRASH_FRICTION_NOMINATOR} = ((((($java::lang::Object::jloaded{'org::allbinary::game::physics::friction::FrictionData'} // java::lang::Object::jload('org::allbinary::game::physics::friction::FrictionData'))->getFrictionDenominator() - $crashFriction) & 4294967295) ^ 2147483648) - 2147483648);
    return $self;
}


sub getTireFrictionNominator {
    my ($self) = @_;
    return $self->SUPER::getTireFrictionNominator(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTireFrictionNominator');
        return $self->{TIRE_FRICTION_NOMINATOR};
}


sub getBrakeFrictionNominator {
    my ($self) = @_;
    return $self->SUPER::getBrakeFrictionNominator(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBrakeFrictionNominator');
        return $self->{BRAKE_FRICTION_NOMINATOR};
}


sub getAirFrictionNominator {
    my ($self) = @_;
    return $self->SUPER::getAirFrictionNominator(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAirFrictionNominator');
        return $self->{AIR_FRICTION_NOMINATOR};
}


sub getCrashFrictionNominator {
    my ($self) = @_;
    return $self->SUPER::getCrashFrictionNominator(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCrashFrictionNominator');
        return $self->{CRASH_FRICTION_NOMINATOR};
}

use java::lang::Object ();
use org::allbinary::game::physics::FrictionProperties ();
# lazy: use org::allbinary::game::physics::friction::FrictionData ();

1;

