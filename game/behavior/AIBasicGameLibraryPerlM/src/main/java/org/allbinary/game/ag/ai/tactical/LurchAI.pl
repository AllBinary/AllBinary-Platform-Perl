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

package org::allbinary::game::ag::ai::tactical::LurchAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ai::BasicAI';


sub _init_fields {
    my ($self) = @_;
    $self->{currentRelativeAngle} = 0;
    $self->{currentSpeed} = 0 unless exists $self->{currentSpeed};
}


sub new {
    my ($class, $ownerLayerInterface, $gameInput) = @_;
    @{$java::lang::Object::jpre{$class}}{'currentRelativeAngle', 'currentSpeed'} = (0, 0); my $self = $class->SUPER::new($ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        if ($self->{currentSpeed} == -1) {
            $self->{currentSpeed} = 5;
        } else {
            $self->{currentSpeed} = -1;
        }
        my $ownerLayerInterface = $self->getOwnerLayerInterface();
        my $x = $ownerLayerInterface->getXP();
        if ((((($ownerLayerInterface->getXP() - $self->{currentSpeed}) & 4294967295) ^ 2147483648) - 2147483648) <= 0) {
            $self->reverse();
            $self->drop();
        }
        if ((((($ownerLayerInterface->getX2() + $self->{currentSpeed}) & 4294967295) ^ 2147483648) - 2147483648) > ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance()->getLastWidth()) {
            $self->reverse();
            $self->accelerate();
            $self->drop();
        }
        if ($self->{currentRelativeAngle} == 0) {
            $x = (((($x + ($self->{currentSpeed})) & 4294967295) ^ 2147483648) - 2147483648);
        } elsif ($self->{currentRelativeAngle} == 180) {
            $x = (((($x - ($self->{currentSpeed})) & 4294967295) ^ 2147483648) - 2147483648);
        }
        $ownerLayerInterface->setPosition($x, $ownerLayerInterface->getYP(), $ownerLayerInterface->getZP());
        if ($self->{currentRelativeAngle} == 0) {
            $self->SUPER::processKeyAI(($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0')));
        } elsif ($self->{currentRelativeAngle} == 180) {
            $self->SUPER::processKeyAI(($javax::microedition::lcdui::Canvas::KEY_POUND // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_POUND')));
        }
}


sub reverse {
    my ($self) = @_;
    return $self->SUPER::reverse(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reverse');
        if ($self->{currentRelativeAngle} == 180) {
            $self->{currentRelativeAngle} = 0;
        } elsif ($self->{currentRelativeAngle} == 0) {
            $self->{currentRelativeAngle} = 180;
        }
}


sub accelerate {
    my ($self) = @_;
    return $self->SUPER::accelerate(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::accelerate');
        if ($self->{currentSpeed} < 20) {
            (++$self->{currentSpeed} > 2147483647 && ($self->{currentSpeed} = -2147483648));
        }
}


sub drop {
    my ($self) = @_;
    return $self->SUPER::drop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::drop');
        my $ownerLayerInterface = $self->getOwnerLayerInterface();
        my $y = $ownerLayerInterface->getYP();
        if ((((($ownerLayerInterface->getY2() + $ownerLayerInterface->getHeight()) & 4294967295) ^ 2147483648) - 2147483648) > ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance()->getLastHeight()) {
            $y = 0;
        } else {
            $y = (((($y + ((((($ownerLayerInterface->getHeight() + 1) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        }
        $ownerLayerInterface->setPosition($ownerLayerInterface->getXP(), $y, $ownerLayerInterface->getZP());
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
use org::allbinary::game::ai::BasicAI ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();

1;

