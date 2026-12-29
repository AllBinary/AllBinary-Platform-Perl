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

package org::allbinary::animation::image::TopToBottomImageAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::ImageSegmentAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{currentHeight} = 0 unless exists $self->{currentHeight};
    $self->{anchor_pTopToBottomImageAnimation} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
}


sub new {
    my ($class, $image, $sequenceArray, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'currentHeight', 'anchor_pTopToBottomImageAnimation'} = (0, 0); my $self = $class->SUPER::new($image, $sequenceArray, $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{currentHeight} = 0;
        if ($self->getSequence()->[0] == -1) {
            $self->setFrame((((($self->getSize() - 1) & 4294967295) ^ 2147483648) - 2147483648));
        }
    return $self;
}


sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
        if ($self->getSequence()->[0] == -1) {
            $self->SUPER::previousFrame();
        } else {
            $self->SUPER::nextFrame();
        }
        $self->update();
}


sub previousFrame {
    my ($self) = @_;
    return $self->SUPER::previousFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousFrame');
        if ($self->getSequence()->[0] == -1) {
            $self->SUPER::nextFrame();
        } else {
            $self->SUPER::previousFrame();
        }
        $self->update();
}


sub setFrame {
    my ($self, $index) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        $self->SUPER::setFrame($index);
        $self->update();
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        $self->{currentHeight} = ((((int((((($self->getDrawHeight() * $self->getFrame()) & 4294967295) ^ 2147483648) - 2147483648) / $self->getSize())) & 4294967295) ^ 2147483648) - 2147483648);
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $graphics->drawRegion($self->getImage(), $self->getStartX(), $self->getStartY(), $self->getDrawWidth(), $self->{currentHeight}, ($javax::microedition::lcdui::game::Sprite::TRANS_NONE // java::lang::Object::jstatic('javax::microedition::lcdui::game::Sprite', 'TRANS_NONE')), $x, $y, $self->{anchor_pTopToBottomImageAnimation});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::game::Sprite ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::graphics::Anchor ();
use org::allbinary::animation::image::ImageSegmentAnimation ();

1;

