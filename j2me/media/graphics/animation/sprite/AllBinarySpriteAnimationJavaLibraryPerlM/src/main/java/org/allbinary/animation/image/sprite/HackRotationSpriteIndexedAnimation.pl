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

package org::allbinary::animation::image::sprite::HackRotationSpriteIndexedAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::RotationAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{sprite} = undef unless exists $self->{sprite};
    $self->{image} = undef unless exists $self->{image};
}


sub new {
    my ($class, $sprite, $image, $angleInfo, $animationBehavior) = @_;
    my $self = $class->SUPER::new($angleInfo, ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(360 / $angleInfo->getAngleIncrementInfo()->getAngleIncrement()), $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{sprite} = $sprite;
        $self->{image} = $image;
    return $self;
}


# throws Exception
sub getAnimationSize {
    my ($self) = @_;
    return $self->SUPER::getAnimationSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationSize');
        return unpack('l', pack('L', ($self->getSize()) & 0xffffffff));
}


sub paintFrame {
    my ($self, $g, $frame, $x, $y) = @_;
    return $self->SUPER::paintFrame(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintFrame');
        $self->setFrame($frame);
        $self->paintXY($g, $x, $y);
}


sub paintXY {
    my ($self, $g, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{sprite}->setPosition($x, $y);
        $self->paint($g);
}


sub paint {
    my ($self, $g) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{sprite}->paint($g);
}


sub nextRotation {
    my ($self) = @_;
    return $self->SUPER::nextRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextRotation');
        $self->{sprite}->nextFrame();
}


sub previousRotation {
    my ($self) = @_;
    return $self->SUPER::previousRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousRotation');
        $self->{sprite}->prevFrame();
}


sub getSize {
    my ($self) = @_;
    return $self->SUPER::getSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSize');
        return unpack('l', pack('L', ($self->{sprite}->getRawFrameCount()) & 0xffffffff));
}


sub setFrame {
    my ($self, $frame) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        $self->{sprite}->setFrame($frame);
}


sub getFrame {
    my ($self) = @_;
    return $self->SUPER::getFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFrame');
        return unpack('l', pack('L', ($self->{sprite}->getFrame()) & 0xffffffff));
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

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use javax::microedition::lcdui::game::Sprite ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::RotationAnimation ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::util::CircularIndexUtil ();

1;

