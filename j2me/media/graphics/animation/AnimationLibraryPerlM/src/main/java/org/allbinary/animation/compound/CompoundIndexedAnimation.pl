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

package org::allbinary::animation::compound::CompoundIndexedAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::IndexedAnimation','org::allbinary::animation::compound::CompoundAnimationInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{circularIndexUtil} = undef unless exists $self->{circularIndexUtil};
    $self->{animationInterfaceArray} = undef unless exists $self->{animationInterfaceArray};
}


sub new {
    my ($class, $animationInterfaceArray, $animationBehavior) = @_;
    my $self = $class->SUPER::new($animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{animationInterfaceArray} = $animationInterfaceArray;
        $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(scalar(@{$self->{animationInterfaceArray}}));
    return $self;
}


sub setFrame {
    my ($self, $index) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        my $indexedAnimation = $self->{animationInterfaceArray}->[$self->{circularIndexUtil}->getIndex()];
        $indexedAnimation->setFrame($index);
}


sub getFrame {
    my ($self) = @_;
    return $self->SUPER::getFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFrame');
        my $indexedAnimation = $self->{animationInterfaceArray}->[$self->{circularIndexUtil}->getIndex()];
        return unpack('l', pack('L', ($indexedAnimation->getFrame()) & 0xffffffff));
}


sub getSize {
    my ($self) = @_;
    return $self->SUPER::getSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSize');
        my $indexedAnimation = $self->{animationInterfaceArray}->[$self->{circularIndexUtil}->getIndex()];
        return unpack('l', pack('L', ($indexedAnimation->getSize()) & 0xffffffff));
}


sub previousFrame {
    my ($self) = @_;
    return $self->SUPER::previousFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousFrame');
        my $indexedAnimation = $self->{animationInterfaceArray}->[$self->{circularIndexUtil}->getIndex()];
        $indexedAnimation->previousFrame();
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


# throws Exception
sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
        $self->{animationInterfaceArray}->[$self->{circularIndexUtil}->getIndex()]->nextFrame();
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{animationInterfaceArray}->[$self->{circularIndexUtil}->getIndex()]->paintXY($graphics, $x, $y);
}


sub paintThreedXYZ {
    my ($self, $graphics, $x, $y, $z) = @_;
    return $self->SUPER::paintThreedXYZ(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintThreedXYZ');
        $self->{animationInterfaceArray}->[$self->{circularIndexUtil}->getIndex()]->paintThreedXYZ($graphics, $x, $y, $z);
}


sub getCurrentAnimation {
    my ($self) = @_;
    return $self->SUPER::getCurrentAnimation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentAnimation');
        return $self->{animationInterfaceArray}->[$self->{circularIndexUtil}->getIndex()];
}


sub nextAnimation {
    my ($self) = @_;
    return $self->SUPER::nextAnimation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextAnimation');
        my $frame = $self->getFrame();
        $self->{circularIndexUtil}->next();
        $self->setFrame($frame);
}


sub previousAnimation {
    my ($self) = @_;
    return $self->SUPER::previousAnimation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousAnimation');
        my $frame = $self->getFrame();
        $self->{circularIndexUtil}->previous();
        $self->setFrame($frame);
}


sub setAnimation {
    my ($self, $index) = @_;
    return $self->SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAnimation');
        my $frame = $self->getFrame();
        $self->{circularIndexUtil}->setIndex($index);
        $self->setFrame($frame);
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
        for (my $index = scalar(@{$self->{animationInterfaceArray}}); --$index >= 0; ) {
            $self->{animationInterfaceArray}->[$index]->set($gl);
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::khronos::opengles::GL ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::util::CircularIndexUtil ();
use org::allbinary::animation::compound::CompoundAnimationInterface ();

1;

