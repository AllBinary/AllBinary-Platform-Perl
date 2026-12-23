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

package org::allbinary::animation::VectorAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::IndexedAnimation','org::allbinary::animation::VectorAnimationInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{currentPoints} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_INT_ARRAY_ARRAY_ARRAY};
    $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(0);
}


sub createVectorAnimation {
    my ($class, $currentPoints2, $basicColor, $animationBehavior) = @_;
        my $currentPoints = [map { [map { [(0) x (2)] } 1 .. (scalar(@{$currentPoints2}))] } 1 .. (1)];
        my $size = scalar(@{$currentPoints2});
        for (my $index = 0; $index < $size; $index++) {
            $currentPoints->[0]->[$index]->[0] = $currentPoints2->[$index]->[0];
            $currentPoints->[0]->[$index]->[1] = $currentPoints2->[$index]->[1];
        }
        return 'org::allbinary::animation::VectorAnimation'->new($currentPoints, $basicColor, $animationBehavior);
}


sub new {
    my ($class, $currentPoints, $basicColor, $animationBehavior) = @_;
    my $self = $class->SUPER::new($animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->setPoints($currentPoints);
        $self->setBasicColorP($basicColor);
    return $self;
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBasicColorP');
        my $changed = 0;
        if (!defined($self->getBasicColorP()) || int($self->getBasicColorP() // java::lang::Object::jnpe()) != int($basicColor // java::lang::Object::jnpe())) {
            $changed = 1;
        }
        $self->SUPER::setBasicColorP($basicColor);
        if ($changed) {
            $self->updateModifiers();
        }
}


sub changeBasicColor {
    my ($self, $basicColor) = @_;
    return $self->SUPER::changeBasicColor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::changeBasicColor');
        my $changed = 0;
        if (!defined($self->getChangeBasicColor()) || int($self->getChangeBasicColor() // java::lang::Object::jnpe()) != int($basicColor // java::lang::Object::jnpe())) {
            $changed = 1;
        }
        $self->SUPER::changeBasicColor($basicColor);
        if ($changed) {
            $self->updateModifiers();
        }
}


sub setAlpha {
    my ($self, $alpha) = @_;
    return $self->SUPER::setAlpha(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAlpha');
        my $changed = 0;
        if ($self->{alphaP} != $alpha) {
            $changed = 1;
        }
        $self->SUPER::setAlpha($alpha);
        if ($changed) {
            $self->updateModifiers();
        }
}


sub setScale {
    my ($self, $scaleX, $scaleY) = @_;
    return $self->SUPER::setScale(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setScale');
}


sub setMaxScale {
    my ($self, $maxScaleX, $maxScaleY) = @_;
    return $self->SUPER::setMaxScale(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setMaxScale');
}


sub updateModifiers {
    my ($self) = @_;
    return $self->SUPER::updateModifiers(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateModifiers');
}


# throws Exception
sub getAnimationSize {
    my ($self) = @_;
    return $self->SUPER::getAnimationSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationSize');
        return $self->getSize();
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


sub paintVectors {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintVectors(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintVectors');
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


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{basicSetColorUtil}->setBasicColorP($graphics, $self->{basicColor});
        $self->paintVectors($graphics, $x, $y);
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


sub getPoints {
    my ($self, $frame) = @_;
    return $self->SUPER::getPoints(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getPoints');
        return $self->{currentPoints}->[$frame];
}


sub setPoints {
    my ($self, $currentPoints) = @_;
    return $self->SUPER::setPoints(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPoints');
        $self->{currentPoints} = $currentPoints;
        $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(scalar(@{$currentPoints}));
}


sub getBasicColorP {
    my ($self) = @_;
    return $self->SUPER::getBasicColorP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBasicColorP');
        return $self->SUPER::getBasicColorP();
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::NullImage ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::util::CircularIndexUtil ();
use org::allbinary::animation::IndexedAnimation ();
use org::allbinary::animation::VectorAnimationInterface ();

1;

