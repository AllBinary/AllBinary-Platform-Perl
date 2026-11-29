# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::behavior::topview::CharacterFrictionProperties;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::physics::FrictionProperties';


sub _init_fields {
    my ($self) = @_;
    $self->{WATER_FRICTION_NOMINATOR} = undef unless exists $self->{WATER_FRICTION_NOMINATOR};
    $self->{AIR_FRICTION_NOMINATOR} = undef unless exists $self->{AIR_FRICTION_NOMINATOR};
    $self->{COLLISION_FRICTION_NOMINATOR} = undef unless exists $self->{COLLISION_FRICTION_NOMINATOR};
}


sub new {
    my ($class, $airFriction, $waterFriction, $collisionFriction) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{AIR_FRICTION_NOMINATOR} = 'org::allbinary::game::physics::friction::FrictionData'->getFrictionDenominator() - $airFriction;
        $self->{COLLISION_FRICTION_NOMINATOR} = 'org::allbinary::game::physics::friction::FrictionData'->getFrictionDenominator() - $collisionFriction;
        $self->{WATER_FRICTION_NOMINATOR} = 'org::allbinary::game::physics::friction::FrictionData'->getFrictionDenominator() - $waterFriction;
    return $self;
}


sub getWATER_FRICTION_NOMINATOR {
    my ($self) = @_;
    return $self->SUPER::getWATER_FRICTION_NOMINATOR(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWATER_FRICTION_NOMINATOR');
        return unpack('l', pack('L', ($self->{WATER_FRICTION_NOMINATOR}) & 0xffffffff));
}


sub getAIR_FRICTION_NOMINATOR {
    my ($self) = @_;
    return $self->SUPER::getAIR_FRICTION_NOMINATOR(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAIR_FRICTION_NOMINATOR');
        return unpack('l', pack('L', ($self->{AIR_FRICTION_NOMINATOR}) & 0xffffffff));
}


sub getCOLLISION_FRICTION_NOMINATOR {
    my ($self) = @_;
    return $self->SUPER::getCOLLISION_FRICTION_NOMINATOR(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCOLLISION_FRICTION_NOMINATOR');
        return unpack('l', pack('L', ($self->{COLLISION_FRICTION_NOMINATOR}) & 0xffffffff));
}

use java::lang::Object ();
use org::allbinary::game::physics::FrictionProperties ();
use org::allbinary::game::physics::friction::FrictionData ();

1;

