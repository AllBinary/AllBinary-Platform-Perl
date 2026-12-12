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

package org::allbinary::animation::image::ImageSegmentAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::ImageAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{startX} = 0 unless exists $self->{startX};
    $self->{startY} = 0 unless exists $self->{startY};
    $self->{drawWidth} = 0 unless exists $self->{drawWidth};
    $self->{drawHeight} = 0 unless exists $self->{drawHeight};
    $self->{circularIndexUtil} = undef unless exists $self->{circularIndexUtil};
    $self->{sequenceArray} = undef unless exists $self->{sequenceArray};
}


sub new {
    my ($class, $image, $sequenceArray, $animationBehavior) = @_;
    my $self = $class->SUPER::new($image, $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{startX} = 0;
        $self->{startY} = 0;
        $self->{drawWidth} = $self->getImage()->getWidth();
        $self->{drawHeight} = $self->getImage()->getHeight();
        $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance($self->{drawHeight});
        $self->{sequenceArray} = $sequenceArray;
    return $self;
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


sub setFrame {
    my ($self, $index) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        $self->{circularIndexUtil}->setIndex($index);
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


sub setSequence {
    my ($self, $sequenceArray) = @_;
    return $self->SUPER::setSequence(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSequence');
        $self->{sequenceArray} = $sequenceArray;
}


sub getSequence {
    my ($self) = @_;
    return $self->SUPER::getSequence(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSequence');
        return $self->{sequenceArray};
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
}


sub getStartX {
    my ($self) = @_;
    return $self->SUPER::getStartX(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStartX');
        return unpack('l', pack('L', ($self->{startX}) & 0xffffffff));
}


sub setStartX {
    my ($self, $startX) = @_;
    return $self->SUPER::setStartX(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStartX');
        $self->{startX} = $startX;
}


sub getStartY {
    my ($self) = @_;
    return $self->SUPER::getStartY(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStartY');
        return unpack('l', pack('L', ($self->{startY}) & 0xffffffff));
}


sub setStartY {
    my ($self, $startY) = @_;
    return $self->SUPER::setStartY(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStartY');
        $self->{startY} = $startY;
}


sub getDrawWidth {
    my ($self) = @_;
    return $self->SUPER::getDrawWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDrawWidth');
        return unpack('l', pack('L', ($self->{drawWidth}) & 0xffffffff));
}


sub setDrawWidth {
    my ($self, $drawWidth) = @_;
    return $self->SUPER::setDrawWidth(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDrawWidth');
        $self->{drawWidth} = $drawWidth;
}


sub getDrawHeight {
    my ($self) = @_;
    return $self->SUPER::getDrawHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDrawHeight');
        return unpack('l', pack('L', ($self->{drawHeight}) & 0xffffffff));
}


sub setDrawHeight {
    my ($self, $drawHeight) = @_;
    return $self->SUPER::setDrawHeight(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDrawHeight');
        $self->{drawHeight} = $drawHeight;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::util::CircularIndexUtil ();
use org::allbinary::animation::image::ImageAnimation ();

1;

