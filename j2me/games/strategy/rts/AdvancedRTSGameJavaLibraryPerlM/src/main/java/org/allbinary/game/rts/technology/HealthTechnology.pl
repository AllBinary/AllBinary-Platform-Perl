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

package org::allbinary::game::rts::technology::HealthTechnology;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::layer::RTSInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{level} = 0 unless exists $self->{level};
    $self->{maxLevel} = 0 unless exists $self->{maxLevel};
}


sub new {
    my ($class, $maxLevel) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{maxLevel} = $maxLevel;
    return $self;
}


sub isCompleted {
    my ($self) = @_;
        return 0;
}


sub getPercentComplete {
    my ($self) = @_;
        return 0;
}


sub getLevel {
    my ($self) = @_;
        return $self->{level};
}


sub getMaxLevel {
    my ($self) = @_;
        return $self->{maxLevel};
}


sub getCost {
    my ($self) = @_;
        return 0;
}


sub downgrade {
    my ($self) = @_;
}


sub getDowngradeCost {
    my ($self) = @_;
        return 0;
}


sub isDowngradeable {
    my ($self) = @_;
        return 0;
}


sub getUpgradeCost {
    my ($self) = @_;
        return ((((((((($self->getLevel() * $self->getLevel()) & 4294967295) ^ 2147483648) - 2147483648)) * 1000) & 4294967295) ^ 2147483648) - 2147483648);
}


sub isUpgradeable {
    my ($self) = @_;
        if ($self->getLevel() < $self->getMaxLevel()) {
            return 1;
        } else {
            return 0;
        }
}


sub upgrade {
    my ($self) = @_;
        (++$self->{level} > 2147483647 && ($self->{level} = -2147483648));
        my $unitTechnologySingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::game::rts::technology::UnitTechnologySingletonFactory'} // java::lang::Object::jload('org::allbinary::game::rts::technology::UnitTechnologySingletonFactory'))->getInstance();
        $unitTechnologySingletonFactory->setHealth((((($unitTechnologySingletonFactory->getHealth() + ((((($self->getLevel() * 100) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648));
}


sub isSelfUpgradeable {
    my ($self) = @_;
        return 0;
}

use java::lang::Object ();
use org::allbinary::game::layer::RTSInterface ();
# lazy: use org::allbinary::game::rts::technology::UnitTechnologySingletonFactory ();

1;

