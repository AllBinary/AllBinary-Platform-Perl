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

package org::allbinary::animation::compound::SimultaneousCompoundRotationAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::RotationAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{animationInterfaceArray} = undef unless exists $self->{animationInterfaceArray};
}


sub new {
    my ($class, $animationInterfaceArray, $animationBehavior) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance(($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{QUARTER_TOTAL_ANGLE}), ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(4), $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{animationInterfaceArray} = $animationInterfaceArray;
    return $self;
}


sub setFrame {
    my ($self, $frameIndex) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->setFrame($frameIndex);
        }
}


sub getFrame {
    my ($self) = @_;
    return $self->SUPER::getFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFrame');
        return (((($self->{animationInterfaceArray}->[0]->getFrame()) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub getAnimationSize {
    my ($self) = @_;
    return $self->SUPER::getAnimationSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationSize');
        return (((($self->{animationInterfaceArray}->[0]->getAnimationSize()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getSize {
    my ($self) = @_;
    return $self->SUPER::getSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSize');
        return (((($self->{animationInterfaceArray}->[0]->getSize()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub previousFrame {
    my ($self) = @_;
    return $self->SUPER::previousFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousFrame');
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->previousFrame();
        }
}


# throws Exception
sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->nextFrame();
        }
}


sub previousRotation {
    my ($self) = @_;
    return $self->SUPER::previousRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousRotation');
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->previousRotation();
        }
}


sub nextRotation {
    my ($self) = @_;
    return $self->SUPER::nextRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextRotation');
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->nextRotation();
        }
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
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->paintXY($graphics, $x, $y);
        }
}


sub paintThreedXYZ {
    my ($self, $graphics, $x, $y, $z) = @_;
    return $self->SUPER::paintThreedXYZ(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintThreedXYZ');
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->paintThreedXYZ($graphics, $x, $y, $z);
        }
}


sub setFrameByDirection {
    my ($self, $direction) = @_;
    return $self->SUPER::setFrameByDirection(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::direction::Direction'))) && __PACKAGE__->can('SUPER::setFrameByDirection');
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->setFrameByDirection($direction);
        }
}


sub setFrameToAngle {
    my ($self, $angle) = @_;
    return $self->SUPER::setFrameToAngle(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::math::Angle'))) && __PACKAGE__->can('SUPER::setFrameToAngle');
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->setFrameToAngle($angle);
        }
}


sub adjustFrameToAngle {
    my ($self, $newAngle) = @_;
    return $self->SUPER::adjustFrameToAngle(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::math::Angle'))) && __PACKAGE__->can('SUPER::adjustFrameToAngle');
        $self->adjustFrame($newAngle->getValue());
}


sub adjustFrame {
    my ($self, $angle) = @_;
    return $self->SUPER::adjustFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::adjustFrame');
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->adjustFrame($angle);
        }
}


sub getAngleInfoP {
    my ($self) = @_;
    return $self->SUPER::getAngleInfoP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAngleInfoP');
        return $self->{animationInterfaceArray}->[0]->getAngleInfoP();
}


sub getAnimationInterfaceArray {
    my ($self) = @_;
    return $self->SUPER::getAnimationInterfaceArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationInterfaceArray');
        return $self->{animationInterfaceArray};
}


sub setAnimationInterfaceArray {
    my ($self, $animationInterfaceArray) = @_;
    return $self->SUPER::setAnimationInterfaceArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAnimationInterfaceArray');
        $self->{animationInterfaceArray} = $animationInterfaceArray;
}


# throws Exception
sub set {
    my ($self, $gl) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->set($gl);
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::khronos::opengles::GL ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::RotationAnimation ();
# lazy: use org::allbinary::direction::Direction ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::math::Angle ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::util::CircularIndexUtil ();

1;

