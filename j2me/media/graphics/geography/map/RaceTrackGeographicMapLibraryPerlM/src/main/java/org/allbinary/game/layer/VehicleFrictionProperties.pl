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
    $self->{TIRE_FRICTION_NOMINATOR} = undef unless exists $self->{TIRE_FRICTION_NOMINATOR};
    $self->{BRAKE_FRICTION_NOMINATOR} = undef unless exists $self->{BRAKE_FRICTION_NOMINATOR};
    $self->{AIR_FRICTION_NOMINATOR} = undef unless exists $self->{AIR_FRICTION_NOMINATOR};
    $self->{CRASH_FRICTION_NOMINATOR} = undef unless exists $self->{CRASH_FRICTION_NOMINATOR};
}


sub new {
    my ($class, $tireFriction, $brakeFriction, $airFriction, $crashFriction) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{TIRE_FRICTION_NOMINATOR} = 'org::allbinary::game::physics::friction::FrictionData'->getFrictionDenominator() - $tireFriction;
        $self->{BRAKE_FRICTION_NOMINATOR} = 'org::allbinary::game::physics::friction::FrictionData'->getFrictionDenominator() - $brakeFriction;
        $self->{AIR_FRICTION_NOMINATOR} = 'org::allbinary::game::physics::friction::FrictionData'->getFrictionDenominator() - $airFriction;
        $self->{CRASH_FRICTION_NOMINATOR} = 'org::allbinary::game::physics::friction::FrictionData'->getFrictionDenominator() - $crashFriction;
    return $self;
}


sub getTireFrictionNominator {
    my ($self) = @_;
    return $self->SUPER::getTireFrictionNominator(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTireFrictionNominator');
        return unpack('l', pack('L', ($self->{TIRE_FRICTION_NOMINATOR}) & 0xffffffff));
}


sub getBrakeFrictionNominator {
    my ($self) = @_;
    return $self->SUPER::getBrakeFrictionNominator(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBrakeFrictionNominator');
        return unpack('l', pack('L', ($self->{BRAKE_FRICTION_NOMINATOR}) & 0xffffffff));
}


sub getAirFrictionNominator {
    my ($self) = @_;
    return $self->SUPER::getAirFrictionNominator(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAirFrictionNominator');
        return unpack('l', pack('L', ($self->{AIR_FRICTION_NOMINATOR}) & 0xffffffff));
}


sub getCrashFrictionNominator {
    my ($self) = @_;
    return $self->SUPER::getCrashFrictionNominator(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCrashFrictionNominator');
        return unpack('l', pack('L', ($self->{CRASH_FRICTION_NOMINATOR}) & 0xffffffff));
}

use java::lang::Object ();
use org::allbinary::game::physics::FrictionProperties ();
use org::allbinary::game::physics::friction::FrictionData ();

1;

