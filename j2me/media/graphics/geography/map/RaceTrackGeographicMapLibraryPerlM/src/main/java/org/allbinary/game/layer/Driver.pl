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

package org::allbinary::game::layer::Driver;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NULL_DRIVER, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::Driver'->new(($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(0), ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(0), ($java::lang::Object::jloaded{'org::allbinary::game::layer::Aggression'} // java::lang::Object::jload('org::allbinary::game::layer::Aggression'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(0), ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(0), ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(0))) };

sub _init_fields {
    my ($self) = @_;
    $self->{turnSpeed} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(0);
    $self->{trackPathSelectionSkill} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(0);
    $self->{aggression} = undef unless exists $self->{aggression};
}


sub new {
    my ($class, $turnSpeed, $trackPathSelectionSkill, $aggression) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setTurnSpeed($turnSpeed);
        $self->setTrackPathSelectionSkill($trackPathSelectionSkill);
        $self->{aggression} = $aggression;
    return $self;
}


sub getTurnSpeed {
    my ($self) = @_;
        return $self->{turnSpeed};
}


sub setTurnSpeed {
    my ($self, $turnSpeed) = @_;
        $self->{turnSpeed} = $turnSpeed;
}


sub getTrackPathSelectionSkill {
    my ($self) = @_;
        return $self->{trackPathSelectionSkill};
}


sub setTrackPathSelectionSkill {
    my ($self, $trackPathSelectionSkill) = @_;
        $self->{trackPathSelectionSkill} = $trackPathSelectionSkill;
}


sub getAggression {
    my ($self) = @_;
        return $self->{aggression};
}


sub setAggression {
    my ($self, $aggression) = @_;
        $self->{aggression} = $aggression;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::game::layer::Aggression ();

1;

