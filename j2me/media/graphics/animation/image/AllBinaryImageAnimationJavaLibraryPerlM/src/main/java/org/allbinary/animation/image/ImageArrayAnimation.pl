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

package org::allbinary::animation::image::ImageArrayAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::IndexedAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{imageArray} = ($javax::microedition::lcdui::NullImage::NULL_IMAGE_ARRAY // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE_ARRAY'));
    $self->{totalFrames} = 0 unless exists $self->{totalFrames};
    $self->{circularIndexUtil} = ($org::allbinary::util::CircularIndexUtil::NULL_CIRCULAR_INDEX_UTIL // java::lang::Object::jstatic('org::allbinary::util::CircularIndexUtil', 'NULL_CIRCULAR_INDEX_UTIL'));
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
}


sub new {
    my ($class, $imageArray, $animationBehavior) = @_;
    my $self = $class->SUPER::new($animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->setImageArray($imageArray);
    return $self;
}


# throws Exception
sub getAnimationSize {
    my ($self) = @_;
    return $self->SUPER::getAnimationSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationSize');
        return unpack('l', pack('L', ($self->getSize()) & 0xffffffff));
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
        return unpack('l', pack('L', ($self->{totalFrames}) & 0xffffffff));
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


sub getImage {
    my ($self, $index) = @_;
    return $self->SUPER::getImage(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getImage');
        return $self->{imageArray}->[$index];
}


sub getImageArray {
    my ($self) = @_;
    return $self->SUPER::getImageArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getImageArray');
        return $self->{imageArray};
}


sub setImageArray {
    my ($self, $imageArray) = @_;
    return $self->SUPER::setImageArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setImageArray');
        $self->{imageArray} = $imageArray;
        $self->{totalFrames} = scalar(@{$imageArray});
        $self->{circularIndexUtil} = 'org::allbinary::util::CircularIndexUtil'->createInstance($self->{totalFrames});
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $graphics->drawImage($self->{imageArray}->[$self->{circularIndexUtil}->getIndex()], $x, $y, $self->{anchor});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::IndexedAnimation ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
use org::allbinary::util::CircularIndexUtil ();

1;

