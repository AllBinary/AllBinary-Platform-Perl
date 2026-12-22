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

package org::allbinary::animation::VectorRotationAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::VectorBaseRotationAnimation';



sub new {
    my ($class, $currentPoints, $basicColor, $animationBehavior) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance(((int((((((int(($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE} / scalar(@{$currentPoints}))) & 4294967295) ^ 2147483648) - 2147483648))) + 32768) % 65536 - 32768)), $currentPoints, $basicColor, $animationBehavior);
        # super(...) made $self above
        $self->{angleInfo}->adjustAngle($self->getFrame());
    return $self;
}


sub setFrameByDirection {
    my ($self, $direction) = @_;
    return $self->SUPER::setFrameByDirection(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::direction::Direction'))) && __PACKAGE__->can('SUPER::setFrameByDirection');
        my $angle = $self->{directionUtil}->getFrameAngle($direction);
        $self->adjustFrameToAngle($angle);
}


sub setFrameToAngle {
    my ($self, $angle) = @_;
    return $self->SUPER::setFrameToAngle(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::math::Angle'))) && __PACKAGE__->can('SUPER::setFrameToAngle');
        $self->adjustFrameToAngle($angle);
}


sub setFrame {
    my ($self, $index) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        $self->SUPER::setFrame($index);
        $self->{angleInfo}->adjustAngle($self->getFrame());
}


sub adjustFrame {
    my ($self, $newAngle) = @_;
    return $self->SUPER::adjustFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::adjustFrame');
        $self->setFrame($self->{frameUtil}->getFrameForAngle($newAngle, $self->{angleInfo}->getAngleIncrementInfo()->getAngleIncrement()));
}


sub adjustFrameToAngle {
    my ($self, $newAngle) = @_;
    return $self->SUPER::adjustFrameToAngle(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::math::Angle'))) && __PACKAGE__->can('SUPER::adjustFrameToAngle');
        $self->adjustFrame($newAngle->getValue());
}

use java::lang::Object ();
# lazy: use org::allbinary::direction::Direction ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::math::Angle ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::math::AngleInfo ();
use org::allbinary::animation::VectorBaseRotationAnimation ();

1;

