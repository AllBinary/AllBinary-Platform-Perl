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
    $self->{WATER_FRICTION_NOMINATOR} = 0 unless exists $self->{WATER_FRICTION_NOMINATOR};
    $self->{AIR_FRICTION_NOMINATOR} = 0 unless exists $self->{AIR_FRICTION_NOMINATOR};
    $self->{COLLISION_FRICTION_NOMINATOR} = 0 unless exists $self->{COLLISION_FRICTION_NOMINATOR};
}


sub new {
    my ($class, $airFriction, $waterFriction, $collisionFriction) = @_;
    @{$java::lang::Object::jpre{$class}}{'WATER_FRICTION_NOMINATOR', 'AIR_FRICTION_NOMINATOR', 'COLLISION_FRICTION_NOMINATOR'} = (0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{AIR_FRICTION_NOMINATOR} = ((((($java::lang::Object::jloaded{'org::allbinary::game::physics::friction::FrictionData'} // java::lang::Object::jload('org::allbinary::game::physics::friction::FrictionData'))->getFrictionDenominator() - $airFriction) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{COLLISION_FRICTION_NOMINATOR} = ((((($java::lang::Object::jloaded{'org::allbinary::game::physics::friction::FrictionData'} // java::lang::Object::jload('org::allbinary::game::physics::friction::FrictionData'))->getFrictionDenominator() - $collisionFriction) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{WATER_FRICTION_NOMINATOR} = ((((($java::lang::Object::jloaded{'org::allbinary::game::physics::friction::FrictionData'} // java::lang::Object::jload('org::allbinary::game::physics::friction::FrictionData'))->getFrictionDenominator() - $waterFriction) & 4294967295) ^ 2147483648) - 2147483648);
    return $self;
}


sub getWATER_FRICTION_NOMINATOR {
    my ($self) = @_;
    return $self->SUPER::getWATER_FRICTION_NOMINATOR(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWATER_FRICTION_NOMINATOR');
        return $self->{WATER_FRICTION_NOMINATOR};
}


sub getAIR_FRICTION_NOMINATOR {
    my ($self) = @_;
    return $self->SUPER::getAIR_FRICTION_NOMINATOR(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAIR_FRICTION_NOMINATOR');
        return $self->{AIR_FRICTION_NOMINATOR};
}


sub getCOLLISION_FRICTION_NOMINATOR {
    my ($self) = @_;
    return $self->SUPER::getCOLLISION_FRICTION_NOMINATOR(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCOLLISION_FRICTION_NOMINATOR');
        return $self->{COLLISION_FRICTION_NOMINATOR};
}

use java::lang::Object ();
use org::allbinary::game::physics::FrictionProperties ();
# lazy: use org::allbinary::game::physics::friction::FrictionData ();

1;

