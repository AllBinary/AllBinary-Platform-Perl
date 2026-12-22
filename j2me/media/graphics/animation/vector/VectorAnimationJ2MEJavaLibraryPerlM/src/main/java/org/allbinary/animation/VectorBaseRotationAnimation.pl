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

package org::allbinary::animation::VectorBaseRotationAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::RotationAnimation','org::allbinary::animation::VectorAnimationInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{currentPoints} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_INT_ARRAY_ARRAY_ARRAY};
}


sub new {
    my ($class, $angleInfo, $currentPoints, $basicColor, $animationBehavior) = @_;
    my $self = $class->SUPER::new($angleInfo, ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(((((int(360 / $angleInfo->getAngleIncrementInfo()->getAngleIncrement())) & 4294967295) ^ 2147483648) - 2147483648)), $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->setPoints($currentPoints);
        $self->setBasicColorP($basicColor);
    return $self;
}


# throws Exception
sub getAnimationSize {
    my ($self) = @_;
    return $self->SUPER::getAnimationSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationSize');
        return $self->getSize();
}


sub getFrame {
    my ($self) = @_;
    return $self->SUPER::getFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFrame');
        return $self->{circularIndexUtil}->getIndex();
}


sub setFrame {
    my ($self, $index) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        $self->{circularIndexUtil}->setIndex($index);
}


sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
        $self->{circularIndexUtil}->next();
}


sub previousFrame {
    my ($self) = @_;
    return $self->SUPER::previousFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousFrame');
        $self->{circularIndexUtil}->previous();
}


sub getSize {
    my ($self) = @_;
    return $self->SUPER::getSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSize');
        return scalar(@{$self->{currentPoints}});
}


sub setSequence {
    my ($self, $sequence) = @_;
    return $self->SUPER::setSequence(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSequence');
}


sub getSequence {
    my ($self) = @_;
    return $self->SUPER::getSequence(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSequence');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance();
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{basicSetColorUtil}->setBasicColorP($graphics, $self->{basicColor});
        try {
            my $nextPointX = 0;
            my $nextPointY = 0;
            my $nextPoint = undef;
            my $point = undef;
            my $currentPointsFrame = $self->{currentPoints}->[$self->{circularIndexUtil}->getIndex()];
            my $size = scalar(@{$currentPointsFrame});
            my $index = (((($size - 2) & 4294967295) ^ 2147483648) - 2147483648);
            while ((--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0) {
                $nextPoint = $currentPointsFrame->[$index];
                $point = $currentPointsFrame->[$index + 1];
                $nextPointX = $nextPoint->[0];
                $nextPointY = $nextPoint->[1];
                if ($nextPointX != 1000) {
                    $graphics->drawLine((((($point->[0] + $x) & 4294967295) ^ 2147483648) - 2147483648), (((($point->[1] + $y) & 4294967295) ^ 2147483648) - 2147483648), (((($nextPointX + $x) & 4294967295) ^ 2147483648) - 2147483648), (((($nextPointY + $y) & 4294967295) ^ 2147483648) - 2147483648));
                } else {
                    (--$index < -2147483648 && ($index = 2147483647));
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "paintVectors", $e);
            } else { die $jexception; }}
}


sub getPoints {
    my ($self, $frame) = @_;
    return $self->SUPER::getPoints(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getPoints');
        return $self->{currentPoints}->[$frame];
}


sub setPoints {
    my ($self, $currentPoints) = @_;
    return $self->SUPER::setPoints(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPoints');
        $self->{currentPoints} = $currentPoints;
        $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(scalar(@{$self->{currentPoints}}));
}


sub getBasicColorP {
    my ($self) = @_;
    return $self->SUPER::getBasicColorP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBasicColorP');
        return $self->SUPER::getBasicColorP();
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBasicColorP');
        $self->SUPER::setBasicColorP($basicColor);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::util::CircularIndexUtil ();
use org::allbinary::animation::RotationAnimation ();
use org::allbinary::animation::VectorAnimationInterface ();

1;

