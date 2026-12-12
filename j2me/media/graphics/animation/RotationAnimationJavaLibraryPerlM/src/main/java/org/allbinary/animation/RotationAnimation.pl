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

package org::allbinary::animation::RotationAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::IndexedAnimation','org::allbinary::animation::RotationAnimationInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{frameUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::FrameUtil'} // java::lang::Object::jload('org::allbinary::math::FrameUtil'))->getInstance();
    $self->{directionUtil} = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionUtil'} // java::lang::Object::jload('org::allbinary::direction::DirectionUtil'))->getInstance();
    $self->{angleInfo} = undef unless exists $self->{angleInfo};
    $self->{circularIndexUtil} = undef unless exists $self->{circularIndexUtil};
}


sub new {
    my ($class, $angleInfo, $circularIndexUtil, $animationBehavior) = @_;
    my $self = $class->SUPER::new($animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{angleInfo} = $angleInfo;
        $self->{circularIndexUtil} = $circularIndexUtil;
    return $self;
}


sub nextRotationX {
    my ($self) = @_;
    return $self->SUPER::nextRotationX(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextRotationX');
}


sub previousRotationX {
    my ($self) = @_;
    return $self->SUPER::previousRotationX(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousRotationX');
}


sub nextRotation {
    my ($self) = @_;
    return $self->SUPER::nextRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextRotation');
        $self->{angleInfo}->adjustAngle($self->{circularIndexUtil}->next());
}


sub previousRotation {
    my ($self) = @_;
    return $self->SUPER::previousRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousRotation');
        $self->{angleInfo}->adjustAngle($self->{circularIndexUtil}->previous());
}


sub nextRotationZ {
    my ($self) = @_;
    return $self->SUPER::nextRotationZ(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextRotationZ');
}


sub previousRotationZ {
    my ($self) = @_;
    return $self->SUPER::previousRotationZ(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousRotationZ');
}


sub setFrame {
    my ($self, $index) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        $self->{circularIndexUtil}->setIndex($index);
        my $newFrame = $self->{circularIndexUtil}->getIndex();
        $self->{angleInfo}->adjustAngle($newFrame);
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


sub adjustFrameToAngle {
    my ($self, $angle) = @_;
    return $self->SUPER::adjustFrameToAngle(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::math::Angle'))) && __PACKAGE__->can('SUPER::adjustFrameToAngle');
        $self->adjustFrame($angle->getValue());
}


sub adjustFrame {
    my ($self, $angle) = @_;
    return $self->SUPER::adjustFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::adjustFrame');
        $self->setFrame($self->{frameUtil}->getFrameForAngle($angle, int($self->{angleInfo}->getAngleIncrementInfo()->getAngleIncrement())));
}


sub getFrame {
    my ($self) = @_;
    return $self->SUPER::getFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFrame');
        return unpack('l', pack('L', ($self->{circularIndexUtil}->getIndex()) & 0xffffffff));
}


sub getSize {
    my ($self) = @_;
    return $self->SUPER::getSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSize');
        return unpack('l', pack('L', ($self->{circularIndexUtil}->getSize()) & 0xffffffff));
}


sub getAngleInfoP {
    my ($self) = @_;
    return $self->SUPER::getAngleInfoP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAngleInfoP');
        return $self->{angleInfo};
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->SUPER::toString())->append("circularIndexUtil: ")->append(java::lang::Object::jstring($self->{circularIndexUtil}))->append("angleInfo: ")->append(java::lang::Object::jstring($self->{angleInfo})));
}

use java::lang::Object ();
# lazy: use org::allbinary::direction::Direction ();
# lazy: use org::allbinary::direction::DirectionUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::math::Angle ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::math::FrameUtil ();
# lazy: use org::allbinary::util::CircularIndexUtil ();
use org::allbinary::animation::IndexedAnimation ();
use org::allbinary::animation::RotationAnimationInterface ();

1;

