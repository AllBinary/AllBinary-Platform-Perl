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

package org::allbinary::game::ag::ai::HorizontaRotationManeuverAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ai::BasicAI','org::allbinary::ai::ArtificialIntelligenceTransitionInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstanceAt(10, 2147483647);
    $self->{currentSpeedDivisor} = 5;
    $self->{rotationAnimationInterface} = undef unless exists $self->{rotationAnimationInterface};
    $self->{baseVelocityInterface} = undef unless exists $self->{baseVelocityInterface};
    $self->{velocityInterface} = undef unless exists $self->{velocityInterface};
}


sub new {
    my ($class, $ownerLayerInterface, $gameInput) = @_;
    @{$java::lang::Object::jpre{$class}}{'currentSpeedDivisor'} = (0); my $self = $class->SUPER::new($ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        my $rotationAnimationInterfaceCompositeInterface = $self->getOwnerLayerInterface();
        $self->{rotationAnimationInterface} = $rotationAnimationInterfaceCompositeInterface->getRotationAnimationInterface();
        my $velocityInterfaceCompositeInterface = $self->getOwnerLayerInterface();
        $self->{baseVelocityInterface} = $velocityInterfaceCompositeInterface->getVelocityProperties();
        $self->{velocityInterface} = $self->{baseVelocityInterface};
        my $rotationAnimationInterface = $self->{rotationAnimationInterface};
        my $angleIncrementInfo = $rotationAnimationInterface->getAngleInfoP()->getAngleIncrementInfo();
        $rotationAnimationInterfaceCompositeInterface->setFrame(int($angleIncrementInfo->{RIGHT_FRAME} // java::lang::Object::jnpe()));
    return $self;
}


sub transition {
    my ($self) = @_;
    return $self->SUPER::transition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::transition');
        my $rotationAnimationInterface = $self->{rotationAnimationInterface};
        my $angleIncrementInfo = $rotationAnimationInterface->getAngleInfoP()->getAngleIncrementInfo();
        my $rotationAnimationInterfaceCompositeInterface = $self->getOwnerLayerInterface();
        $rotationAnimationInterfaceCompositeInterface->setFrame(int($angleIncrementInfo->{RIGHT_FRAME} // java::lang::Object::jnpe()));
        my $allbinaryLayer = $self->getOwnerLayerInterface();
        $allbinaryLayer->setPosition($allbinaryLayer->getXP(), 1, $allbinaryLayer->getZP());
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        my $rotationAnimationInterface = ($self->{rotationAnimationInterface});
        my $angleIncrementInfo = $rotationAnimationInterface->getAngleInfoP()->getAngleIncrementInfo();
        my $frame = $self->{rotationAnimationInterface}->getFrame();
        my $ownerLayerInterface = $self->getOwnerLayerInterface();
        if ((((($ownerLayerInterface->getXP() - $ownerLayerInterface->getWidth()) & 4294967295) ^ 2147483648) - 2147483648) <= 0 && $frame == int($angleIncrementInfo->{LEFT_FRAME} // java::lang::Object::jnpe())) {
            $self->reverse();
            $self->drop();
        }
        my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        if ((((($ownerLayerInterface->getX2() + $ownerLayerInterface->getWidth()) & 4294967295) ^ 2147483648) - 2147483648) > $displayInfo->getLastWidth() && $frame == int($angleIncrementInfo->{RIGHT_FRAME} // java::lang::Object::jnpe())) {
            $self->reverse();
            $self->accelerate();
            $self->drop();
        }
        my $index = $self->{circularIndexUtil}->getIndex();
        if (do { use integer; $index % $self->{currentSpeedDivisor} } == 0 && do { use integer; $index % 2 } == 0) {
            $self->SUPER::processKeyAI(($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP')));
            $self->{velocityInterface}->limitMaxXYVelocity(((((int($self->{velocityInterface}->getMaxForwardVelocity() / $self->{currentSpeedDivisor})) & 4294967295) ^ 2147483648) - 2147483648));
        }
        $self->{circularIndexUtil}->next();
        if ($frame == int($angleIncrementInfo->{LEFT_FRAME} // java::lang::Object::jnpe())) {
            $self->SUPER::processKeyAI(($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0')));
        } elsif ($frame == int($angleIncrementInfo->{RIGHT_FRAME} // java::lang::Object::jnpe())) {
            $self->SUPER::processKeyAI(($javax::microedition::lcdui::Canvas::KEY_POUND // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_POUND')));
        }
}


sub reverse {
    my ($self) = @_;
    return $self->SUPER::reverse(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reverse');
        my $rotationAnimationInterface = $self->{rotationAnimationInterface};
        my $angleIncrementInfo = $rotationAnimationInterface->getAngleInfoP()->getAngleIncrementInfo();
        my $frame = $self->{rotationAnimationInterface}->getFrame();
        if ($frame == int($angleIncrementInfo->{LEFT_FRAME} // java::lang::Object::jnpe())) {
            my $rotationAnimationInterfaceCompositeInterface = $self->getOwnerLayerInterface();
            $rotationAnimationInterfaceCompositeInterface->setFrame(int($angleIncrementInfo->{RIGHT_FRAME} // java::lang::Object::jnpe()));
            $self->{baseVelocityInterface}->zero();
        } elsif ($frame == int($angleIncrementInfo->{RIGHT_FRAME} // java::lang::Object::jnpe())) {
            my $rotationAnimationInterfaceCompositeInterface = $self->getOwnerLayerInterface();
            $rotationAnimationInterfaceCompositeInterface->setFrame(int($angleIncrementInfo->{LEFT_FRAME} // java::lang::Object::jnpe()));
            $self->{baseVelocityInterface}->zero();
        }
}


sub accelerate {
    my ($self) = @_;
    return $self->SUPER::accelerate(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::accelerate');
        if ($self->{currentSpeedDivisor} > 1) {
            (--$self->{currentSpeedDivisor} < -2147483648 && ($self->{currentSpeedDivisor} = 2147483647));
        }
}


sub drop {
    my ($self) = @_;
    return $self->SUPER::drop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::drop');
        my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        my $ownerLayerInterface = $self->getOwnerLayerInterface();
        my $y = $ownerLayerInterface->getYP();
        if ((((($ownerLayerInterface->getY2() + $ownerLayerInterface->getHeight()) & 4294967295) ^ 2147483648) - 2147483648) > $displayInfo->getLastHeight()) {
            $y = 0;
        } else {
            $y = (((($y + ((((($ownerLayerInterface->getHeight() + 1) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        }
        $ownerLayerInterface->setPosition($ownerLayerInterface->getXP(), $y, $ownerLayerInterface->getZP());
}


sub getId {
    my ($self) = @_;
    return $self->SUPER::getId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getId');
        return ($org::allbinary::ai::ArtificialIntelligence::AI_ID // java::lang::Object::jstatic('org::allbinary::ai::ArtificialIntelligence', 'AI_ID'));
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
use org::allbinary::ai::ArtificialIntelligence ();
use org::allbinary::ai::ArtificialIntelligenceTransitionInterface ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::animation::RotationAnimationInterface ();
# lazy: use org::allbinary::animation::RotationAnimationInterfaceCompositeInterface ();
use org::allbinary::game::ai::BasicAI ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::game::physics::velocity::BasicVelocityProperties ();
# lazy: use org::allbinary::game::physics::velocity::VelocityInterface ();
# lazy: use org::allbinary::game::physics::velocity::VelocityInterfaceCompositeInterface ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::math::AngleIncrementInfo ();
# lazy: use org::allbinary::util::CircularIndexUtil ();

1;

