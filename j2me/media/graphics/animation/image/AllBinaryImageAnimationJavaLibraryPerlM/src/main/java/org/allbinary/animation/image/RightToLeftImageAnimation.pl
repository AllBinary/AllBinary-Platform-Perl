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

package org::allbinary::animation::image::RightToLeftImageAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::ImageSegmentAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{startWidth} = 0 unless exists $self->{startWidth};
    $self->{currentWidth} = 0 unless exists $self->{currentWidth};
    $self->{anchor_pRightToLeftImageAnimation} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
}


sub new {
    my ($class, $image, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'startWidth', 'currentWidth', 'anchor_pRightToLeftImageAnimation'} = (0, 0, 0); my $self = $class->SUPER::new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->setFrame((((($self->getSize() - 1) & 4294967295) ^ 2147483648) - 2147483648));
    return $self;
}


sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
        $self->SUPER::previousFrame();
        $self->update();
}


sub previousFrame {
    my ($self) = @_;
    return $self->SUPER::previousFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousFrame');
        $self->SUPER::nextFrame();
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
        $self->{startWidth} = ((((int((((($self->getDrawWidth() * $self->getFrame()) & 4294967295) ^ 2147483648) - 2147483648) / $self->getSize())) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{currentWidth} = (((($self->getDrawWidth() - $self->{startWidth}) & 4294967295) ^ 2147483648) - 2147483648);
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $graphics->drawRegion($self->getImage(), $self->{startWidth}, $self->getStartY(), $self->{currentWidth}, $self->getDrawHeight(), ($javax::microedition::lcdui::game::Sprite::TRANS_NONE // java::lang::Object::jstatic('javax::microedition::lcdui::game::Sprite', 'TRANS_NONE')), (((($x + $self->{startWidth}) & 4294967295) ^ 2147483648) - 2147483648), $y, $self->{anchor_pRightToLeftImageAnimation});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::game::Sprite ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
use org::allbinary::animation::image::ImageSegmentAnimation ();

1;

