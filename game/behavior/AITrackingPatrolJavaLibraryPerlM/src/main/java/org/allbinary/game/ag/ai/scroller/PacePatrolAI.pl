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

package org::allbinary::game::ag::ai::scroller::PacePatrolAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'org::allbinary::game::ag::ai::scroller::BasePatrolAI','org::allbinary::game::tracking::TrackingEventListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{trackingList} = undef unless exists $self->{trackingList};
    $self->{firingDistance} = 0 unless exists $self->{firingDistance};
    $self->{isFollowLimitedByTerrain} = 0;
}


sub new {
    my ($class, $hashtable, $ownerLayerInterface, $gameInput) = @_;
    my $self = $class->SUPER::new($hashtable, $ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        'org::allbinary::game::tracking::TrackingEventHandler'->getInstance()->addListenerInterface($self);
        $self->{trackingList} = 'org::allbinary::util::BasicArrayListD'->new();
    return $self;
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        $self->update();
        my $direction = $self->setFiringDirectionForTargetIfInRange();
        my $directionFactory = 'org::allbinary::direction::DirectionFactory'->getInstance();
        if (java::lang::Object::jsame($direction, $directionFactory->{LEFT})
            ) {
            if (!java::lang::Object::jsame($self->{lastKeyDirection}, $self->{keyDirection})
             || !($self->{isFollowLimitedByTerrain})) {
                $self->SUPER::processKeyAI(($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')));
            }
            $self->{keyDirection} = ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'));
            $self->{lastKeyDirection} = $self->{keyDirection};
            $self->{xTotalDistance} = 0;
            $self->SUPER::processKeyAI(($javax::microedition::lcdui::Canvas::KEY_NUM1 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM1')));
        } elsif (java::lang::Object::jsame($direction, $directionFactory->{RIGHT})
            ) {
            if (!java::lang::Object::jsame($self->{lastKeyDirection}, $self->{keyDirection})
             || !($self->{isFollowLimitedByTerrain})) {
                $self->SUPER::processKeyAI(($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT')));
            }
            $self->{keyDirection} = ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'));
            $self->{lastKeyDirection} = $self->{keyDirection};
            $self->{xTotalDistance} = 0;
            $self->SUPER::processKeyAI(($javax::microedition::lcdui::Canvas::KEY_NUM1 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM1')));
        } else {
            $self->SUPER::processKeyAI($self->{keyDirection});
        }
}


sub setFiringDirectionForTargetIfInRange {
    my ($self) = @_;
    return $self->SUPER::setFiringDirectionForTargetIfInRange(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setFiringDirectionForTargetIfInRange');
        my $directionFactory = 'org::allbinary::direction::DirectionFactory'->getInstance();
        my $ownerLayerInterface = $self->getOwnerLayerInterface();
        my $direction = $directionFactory->{NOT_BORDERED_WITH};
        my $lastTrackingEvent = undef;
        my $lastTrackingLayerInterface = undef;
        my $directionCompositeInterface = undef;
        my $size = $self->{trackingList}->size();
        for (my $index = 0; $index < $size; $index++) {
            $lastTrackingEvent = $self->{trackingList}->get(0);
            $lastTrackingLayerInterface = $lastTrackingEvent->getLayerInterface();
            my $x = $lastTrackingLayerInterface->getXP();
            my $y = $lastTrackingLayerInterface->getYP();
            my $yDistance = $ownerLayerInterface->getYP() - $y - $ownerLayerInterface->getHeight();
            my $xDistance = $ownerLayerInterface->getXP() - $x - $ownerLayerInterface->getWidth();
            my $absXDistance = abs($xDistance);
            my $absYDistance = abs($yDistance);
            if ($absYDistance <= 100) {
                if ($absXDistance < int($self->getFiringDistance() / 2)) {
                    $directionCompositeInterface = $self->getOwnerLayerInterface();
                    if ($xDistance < 0 && java::lang::Object::jsame($directionCompositeInterface->getDirection(), $directionFactory->{RIGHT})
            ) {
                        $direction = $directionFactory->{RIGHT};
                    } elsif ($xDistance > 0 && java::lang::Object::jsame($directionCompositeInterface->getDirection(), $directionFactory->{LEFT})
            ) {
                        $direction = $directionFactory->{LEFT};
                    }
                }
            }
        }
        return $direction;
}


sub disable {
    my ($self) = @_;
    return $self->SUPER::disable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::disable');
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        'org::allbinary::logic::communication::log::ForcedLogUtil'->log('org::allbinary::logic::util::event::EventStrings'->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


sub onMovement {
    my ($self, $trackingEvent) = @_;
    return $self->SUPER::onMovement(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::tracking::TrackingEvent'))) && __PACKAGE__->can('SUPER::onMovement');
        $self->{trackingList}->clear();
        $self->{trackingList}->add($trackingEvent);
}


sub getFiringDistance {
    my ($self) = @_;
    return $self->SUPER::getFiringDistance(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFiringDistance');
        return unpack('l', pack('L', ($self->{firingDistance}) & 0xffffffff));
}


sub setFiringDistance {
    my ($self, $firingDistance) = @_;
    return $self->SUPER::setFiringDistance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFiringDistance');
        $self->{firingDistance} = $firingDistance;
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
use org::allbinary::direction::Direction ();
use org::allbinary::direction::DirectionCompositeInterface ();
use org::allbinary::direction::DirectionFactory ();
use org::allbinary::game::input::GameInput ();
use org::allbinary::game::tracking::TrackingEvent ();
use org::allbinary::game::tracking::TrackingEventHandler ();
use org::allbinary::game::tracking::TrackingEventListenerInterface ();
use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::layer::LayerInterface ();
use org::allbinary::logic::communication::log::ForcedLogUtil ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::logic::util::event::EventStrings ();
use org::allbinary::util::ABHashtable ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::game::ag::ai::scroller::BasePatrolAI ();

1;

