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

package org::allbinary::game::ag::ai::scroller::BasePatrolAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ai::BasicAI';

tie our $MAX_DISTANCE, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(2) };
tie our $DIRECTION_ARRAY, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(3) };
tie our $FIRING_DISTANCE, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(4) };
tie our $SPEED, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(5) };

sub _init_fields {
    my ($self) = @_;
    $self->{maxDistance} = undef unless exists $self->{maxDistance};
    $self->{currentDistance} = 0 unless exists $self->{currentDistance};
    $self->{xTotalDistance} = 0 unless exists $self->{xTotalDistance};
    $self->{lastKeyDirection} = ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'));
    $self->{keyDirection} = ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'));
}


sub new {
    my ($class, $hashtable, $ownerLayerInterface, $gameInput) = @_;
    @{$java::lang::Object::jpre{$class}}{'currentDistance', 'xTotalDistance', 'lastKeyDirection', 'keyDirection'} = (0, 0, 0, 0); my $self = $class->SUPER::new($ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        $self->{maxDistance} = $hashtable->get($org::allbinary::game::ag::ai::scroller::BasePatrolAI::MAX_DISTANCE);
        $self->{currentDistance} = int($self->{maxDistance} // java::lang::Object::jnpe());
    return $self;
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        $self->updateTotalDistance();
        $self->changeDirectionIfReachedPacingAreaMax();
}


sub updateTotalDistance {
    my ($self) = @_;
    return $self->SUPER::updateTotalDistance(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateTotalDistance');
        my $velocityInterfaceCompositeInterface = $self->getOwnerLayerInterface();
        my $velocityProperties = $velocityInterfaceCompositeInterface->getVelocityProperties();
        $self->{xTotalDistance} = (((((0 + $self->{xTotalDistance}) + ($velocityProperties->getVelocityXBasicDecimalP()->getScaled())) & 4294967295) ^ 2147483648) - 2147483648);
}


sub changeDirectionIfReachedPacingAreaMax {
    my ($self) = @_;
    return $self->SUPER::changeDirectionIfReachedPacingAreaMax(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::changeDirectionIfReachedPacingAreaMax');
        my $mathUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::math::MathUtil'} // java::lang::Object::jload('org::allbinary::logic::math::MathUtil'))->getInstance();
        my $totalDistance = $mathUtil->abs($self->{xTotalDistance});
        if ($totalDistance > $self->{currentDistance}) {
            $self->nextDirection();
        }
}


sub nextDirection {
    my ($self) = @_;
    return $self->SUPER::nextDirection(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextDirection');
        if ($self->{lastKeyDirection} == ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'))) {
            $self->{keyDirection} = ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'));
            $self->{lastKeyDirection} = $self->{keyDirection};
            $self->{xTotalDistance} = 0;
        } elsif ($self->{lastKeyDirection} == ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'))) {
            $self->{keyDirection} = ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'));
            $self->{lastKeyDirection} = $self->{keyDirection};
            $self->{xTotalDistance} = 0;
        }
}


sub disable {
    my ($self) = @_;
    return $self->SUPER::disable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::disable');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Canvas ();
use org::allbinary::game::ai::BasicAI ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::game::physics::velocity::BasicVelocityProperties ();
# lazy: use org::allbinary::game::physics::velocity::VelocityInterfaceCompositeInterface ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::math::MathUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::util::ABHashtable ();

1;

