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

package org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ai::BasicAI','org::allbinary::game::tracking::TrackingEventListenerInterface','org::allbinary::game::combat::destroy::event::DestroyedEventListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{mathUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::MathUtil'} // java::lang::Object::jload('org::allbinary::logic::math::MathUtil'))->getInstance();
    $self->{directionFactory} = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance();
    $self->{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance();
    $self->{timeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(500);
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{directionalInterface} = undef unless exists $self->{directionalInterface};
    $self->{velocityInterface} = undef unless exists $self->{velocityInterface};
    $self->{directionToKeyMap} = [($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')), ($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN')), ($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP')), ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'))];
    $self->{initialDropped} = 0 unless exists $self->{initialDropped};
    $self->{diveP} = 0 unless exists $self->{diveP};
    $self->{directionOfTarget} = ($java::lang::Object::jloaded{'org::allbinary::direction::Direction'} // java::lang::Object::jload('org::allbinary::direction::Direction'))->getInstance(0);
    $self->{MIN_DISTANCE} = 40;
    $self->{lastTrackingLayerInterface} = ($org::allbinary::layer::AllBinaryLayer::NULL_ALLBINARY_LAYER // java::lang::Object::jstatic('org::allbinary::layer::AllBinaryLayer', 'NULL_ALLBINARY_LAYER'));
    $self->{artificialIntelligenceInterface} = undef unless exists $self->{artificialIntelligenceInterface};
    $self->{aiVistor} = undef unless exists $self->{aiVistor};
    $self->{lastDirection} = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{NO_DIRECTION};
}


sub new {
    my ($class, $ownerLayerInterface, $artificialIntelligenceInterface, $gameInput, $visitor) = @_;
    @{$java::lang::Object::jpre{$class}}{'initialDropped', 'diveP', 'MIN_DISTANCE'} = (0, 0, 0); my $self = $class->SUPER::new($ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        $self->{aiVistor} = $visitor;
        $self->{artificialIntelligenceInterface} = $artificialIntelligenceInterface;
        my $directionalCompositeInterface = $self->getOwnerLayerInterface();
        $self->{directionalInterface} = $directionalCompositeInterface->getDirectionalInterface();
        my $velocityInterfaceCompositeInterface = $self->getOwnerLayerInterface();
        $self->{velocityInterface} = $velocityInterfaceCompositeInterface->getVelocityProperties();
        ($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::event::DestroyedEventHandler'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::event::DestroyedEventHandler'))->getInstance()->addListenerInterface($self);
        $self->init();
    return $self;
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        if ($self->isBeyondTarget()) {
            $self->init();
            $self->{velocityInterface}->zero();
        }
        if (!($self->{diveP})) {
            $self->target($allBinaryLayerManager);
        } else {
            $self->dive();
            $self->attack();
        }
        $self->{list}->clear();
}


sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        $self->{diveP} = 0;
        $self->{directionOfTarget} = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{NOT_BORDERED_WITH};
        ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEventHandler'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEventHandler'))->getInstance()->addListenerInterface($self);
}


# throws Exception
sub target {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::target(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::target');
        if ($self->{list}->size() == 0) {
            return;
        }
        my $lastTrackingEvent = $self->{list}->removeAt(0);
        $self->{lastTrackingLayerInterface} = $lastTrackingEvent->getLayerInterface();
        my $layerInterface = $self->{lastTrackingLayerInterface};
        my $ownerLayerInterface = $self->getOwnerLayerInterface();
        my $groupArray = $layerInterface->getGroupInterface();
        my $ownerGroupArray = $ownerLayerInterface->getGroupInterface();
        if (java::lang::Object::jsame($groupArray, $ownerGroupArray)
            ) {
            return;
        }
        my $x = $self->{lastTrackingLayerInterface}->getXP();
        my $y = $self->{lastTrackingLayerInterface}->getYP();
        my $yDistance = (((($ownerLayerInterface->getYP() - $y - $ownerLayerInterface->getHeight()) & 4294967295) ^ 2147483648) - 2147483648);
        my $xDistance = (((($ownerLayerInterface->getXP() - $x - $ownerLayerInterface->getWidth()) & 4294967295) ^ 2147483648) - 2147483648);
        my $directionFactory = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance();
        if ($self->{mathUtil}->abs($yDistance) > $self->{mathUtil}->abs($xDistance)) {
            if ($yDistance > $self->{MIN_DISTANCE}) {
                $self->{directionOfTarget} = $directionFactory->{UP};
            } elsif ($yDistance < ((((-($self->{MIN_DISTANCE})) & 4294967295) ^ 2147483648) - 2147483648)) {
                $self->{directionOfTarget} = $directionFactory->{DOWN};
            }
        } else {
            if ($xDistance > $self->{MIN_DISTANCE}) {
                $self->{directionOfTarget} = $directionFactory->{LEFT};
            } elsif ($xDistance < ((((-($self->{MIN_DISTANCE})) & 4294967295) ^ 2147483648) - 2147483648)) {
                $self->{directionOfTarget} = $directionFactory->{RIGHT};
            }
        }
        if (!($self->{initialDropped}) && !java::lang::Object::jsame($self->{directionOfTarget}, $directionFactory->{NOT_BORDERED_WITH})
            ) {
            $self->drop();
        }
        if ($self->{initialDropped}) {
            if (java::lang::Object::jsame($self->{directionOfTarget}, $directionFactory->{UP})
             || java::lang::Object::jsame($self->{directionOfTarget}, $directionFactory->{DOWN})
            ) {
                $self->verticalTargeting($x);
            } elsif (java::lang::Object::jsame($self->{directionOfTarget}, $directionFactory->{LEFT})
             || java::lang::Object::jsame($self->{directionOfTarget}, $directionFactory->{RIGHT})
            ) {
                $self->horizontalTargeting($y);
            } else {
                $self->{artificialIntelligenceInterface}->processAI($allBinaryLayerManager);
            }
        }
}


# throws Exception
sub verticalTargeting {
    my ($self, $x) = @_;
    return $self->SUPER::verticalTargeting(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::verticalTargeting');
        my $ownerLayerInterface = $self->getOwnerLayerInterface();
        if ($ownerLayerInterface->getXP() < $x) {
            $self->moveRight();
        }
        if ($ownerLayerInterface->getXP() > $x) {
            $self->moveLeft();
        }
        if ($ownerLayerInterface->getXP() > (((($x - 3) & 4294967295) ^ 2147483648) - 2147483648) && $ownerLayerInterface->getXP() < (((($x + 3) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->setDive();
        }
}


# throws Exception
sub horizontalTargeting {
    my ($self, $y) = @_;
    return $self->SUPER::horizontalTargeting(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::horizontalTargeting');
        my $ownerLayerInterface = $self->getOwnerLayerInterface();
        if ($ownerLayerInterface->getYP() < $y) {
            $self->moveDown();
        }
        if ($ownerLayerInterface->getYP() > $y) {
            $self->moveUp();
        }
        if ($ownerLayerInterface->getYP() > (((($y - 3) & 4294967295) ^ 2147483648) - 2147483648) && $ownerLayerInterface->getYP() < (((($y + 3) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->setDive();
        }
}


sub setDive {
    my ($self) = @_;
    return $self->SUPER::setDive(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setDive');
        $self->{diveP} = 1;
        $self->{velocityInterface}->zero();
        ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEventHandler'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEventHandler'))->getInstance()->removeListener($self);
}


# throws Exception
sub moveRight {
    my ($self) = @_;
    return $self->SUPER::moveRight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::moveRight');
        $self->setLastDirection($self->{directionFactory}->{RIGHT});
        $self->{directionalInterface}->setFrameByDirection($self->{lastDirection});
        $self->{aiVistor}->visit($self);
}


# throws Exception
sub moveLeft {
    my ($self) = @_;
    return $self->SUPER::moveLeft(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::moveLeft');
        $self->setLastDirection($self->{directionFactory}->{LEFT});
        $self->{directionalInterface}->setFrameByDirection($self->{lastDirection});
        $self->{aiVistor}->visit($self);
}


# throws Exception
sub moveDown {
    my ($self) = @_;
    return $self->SUPER::moveDown(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::moveDown');
        $self->setLastDirection($self->{directionFactory}->{DOWN});
        $self->{directionalInterface}->setFrameByDirection($self->{lastDirection});
        $self->{aiVistor}->visit($self);
}


# throws Exception
sub moveUp {
    my ($self) = @_;
    return $self->SUPER::moveUp(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::moveUp');
        $self->setLastDirection($self->{directionFactory}->{UP});
        $self->{directionalInterface}->setFrameByDirection($self->{lastDirection});
        $self->{aiVistor}->visit($self);
}


# throws Exception
sub dive {
    my ($self) = @_;
    return $self->SUPER::dive(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::dive');
        $self->{directionalInterface}->setFrameByDirection($self->{directionOfTarget});
        $self->{aiVistor}->visit($self);
}


# throws Exception
sub attack {
    my ($self) = @_;
    return $self->SUPER::attack(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::attack');
        $self->SUPER::processKeyAI(($javax::microedition::lcdui::Canvas::KEY_NUM1 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM1')));
}


# throws Exception
sub drop {
    my ($self) = @_;
    return $self->SUPER::drop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::drop');
        if ($self->{timeDelayHelper}->isTime($self->{gameTickTimeDelayHelper}->{startTime})) {
            $self->{initialDropped} = 1;
            $self->{aiVistor}->visit($self);
        }
}


sub isBeyondTarget {
    my ($self) = @_;
    return $self->SUPER::isBeyondTarget(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isBeyondTarget');
        if (java::lang::Object::jsame($self->{directionOfTarget}, $self->{directionFactory}->{DOWN})
            ) {
            if ($self->getOwnerLayerInterface()->getYP() > (((($self->{lastTrackingLayerInterface}->getYP() + $self->{MIN_DISTANCE}) & 4294967295) ^ 2147483648) - 2147483648)) {
                return 1;
            } else {
                return 0;
            }
        } elsif (java::lang::Object::jsame($self->{directionOfTarget}, $self->{directionFactory}->{UP})
            ) {
            if ($self->getOwnerLayerInterface()->getYP() < (((($self->{lastTrackingLayerInterface}->getYP() + $self->{MIN_DISTANCE}) & 4294967295) ^ 2147483648) - 2147483648)) {
                return 1;
            } else {
                return 0;
            }
        } elsif (java::lang::Object::jsame($self->{directionOfTarget}, $self->{directionFactory}->{RIGHT})
            ) {
            if ($self->getOwnerLayerInterface()->getXP() > (((($self->{lastTrackingLayerInterface}->getXP() + $self->{MIN_DISTANCE}) & 4294967295) ^ 2147483648) - 2147483648)) {
                return 1;
            } else {
                return 0;
            }
        } elsif (java::lang::Object::jsame($self->{directionOfTarget}, $self->{directionFactory}->{LEFT})
            ) {
            if ($self->getOwnerLayerInterface()->getXP() < (((($self->{lastTrackingLayerInterface}->getXP() + $self->{MIN_DISTANCE}) & 4294967295) ^ 2147483648) - 2147483648)) {
                return 1;
            } else {
                return 0;
            }
        } else {
            return 0;
        }
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


sub onMovement {
    my ($self, $trackingEvent) = @_;
    return $self->SUPER::onMovement(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::tracking::TrackingEvent'))) && __PACKAGE__->can('SUPER::onMovement');
        $self->{list}->add($trackingEvent);
}


sub onDestroyed {
    my ($self, $destroyedEvent) = @_;
    return $self->SUPER::onDestroyed(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::combat::destroy::event::DestroyedEvent'))) && __PACKAGE__->can('SUPER::onDestroyed');
        if (java::lang::Object::jsame($self->getOwnerLayerInterface(), $destroyedEvent->getLayerInterface())
            ) {
            ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEventHandler'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEventHandler'))->getInstance()->removeListener($self);
            ($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::event::DestroyedEventHandler'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::event::DestroyedEventHandler'))->getInstance()->removeListener($self);
            $self->{list}->clear();
        }
}


sub setLastDirection {
    my ($self, $lastDirection) = @_;
    return $self->SUPER::setLastDirection(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::direction::Direction'))) && __PACKAGE__->can('SUPER::setLastDirection');
        $self->{lastDirection} = $lastDirection;
        my $value = $self->getLastDirection()->getValue();
        if ($value < 4) {
            $self->SUPER::setLastKey($self->{directionToKeyMap}->[$value]);
        }
}


sub setLastKey {
    my ($self, $lastKey) = @_;
    return $self->SUPER::setLastKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLastKey');
        $self->SUPER::setLastKey($lastKey);
        if ($self->getLastKey() == ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'))) {
            $self->{lastDirection} = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{LEFT};
        } elsif ($self->getLastKey() == ($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN'))) {
            $self->{lastDirection} = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{DOWN};
        } elsif ($self->getLastKey() == ($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP'))) {
            $self->{lastDirection} = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{UP};
        } elsif ($self->getLastKey() == ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'))) {
            $self->{lastDirection} = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{RIGHT};
        }
}


sub getLastDirection {
    my ($self) = @_;
    return $self->SUPER::getLastDirection(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLastDirection');
        return $self->{lastDirection};
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->SUPER::toString());
        $stringBuffer->append(" LastDirection: ");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($self->getLastDirection()));
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::ai::ArtificialIntelligenceInterface ();
# lazy: use org::allbinary::direction::Direction ();
# lazy: use org::allbinary::direction::DirectionFactory ();
# lazy: use org::allbinary::direction::DirectionalCompositeInterface ();
# lazy: use org::allbinary::direction::DirectionalInterface ();
use org::allbinary::game::ai::BasicAI ();
# lazy: use org::allbinary::game::combat::destroy::event::DestroyedEvent ();
# lazy: use org::allbinary::game::combat::destroy::event::DestroyedEventHandler ();
use org::allbinary::game::combat::destroy::event::DestroyedEventListenerInterface ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::game::physics::velocity::BasicVelocityProperties ();
# lazy: use org::allbinary::game::physics::velocity::VelocityInterfaceCompositeInterface ();
# lazy: use org::allbinary::game::tracking::TrackingEvent ();
# lazy: use org::allbinary::game::tracking::TrackingEventHandler ();
use org::allbinary::game::tracking::TrackingEventListenerInterface ();
use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::math::MathUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::logic::util::visitor::Visitor ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

