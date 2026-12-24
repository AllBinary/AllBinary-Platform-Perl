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

package org::allbinary::animation::image::sprite::AdjustedSpriteIndexedAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::sprite::SpriteIndexedAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{dx} = 0 unless exists $self->{dx};
    $self->{dy} = 0 unless exists $self->{dy};
}


sub new {
    my ($class, $sprite, $image, $basicColorArray, $dx, $dy, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'dx', 'dy'} = (0, 0); my $self = $class->SUPER::new($sprite, $image, $basicColorArray, $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{dx} = $dx;
        $self->{dy} = $dy;
    return $self;
}


sub paintFrame {
    my ($self, $graphics, $frame, $x, $y) = @_;
    return $self->SUPER::paintFrame(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintFrame');
        $self->setFrame($frame);
        $self->{sprite}->setPosition((((($x + $self->{dx}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{dy}) & 4294967295) ^ 2147483648) - 2147483648));
        $self->SUPER::paint($graphics);
}


sub paintXY {
    my ($self, $g, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{sprite}->setPosition((((($x + $self->{dx}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{dy}) & 4294967295) ^ 2147483648) - 2147483648));
        $self->SUPER::paint($g);
}


sub paint {
    my ($self, $g) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{sprite}->setPosition($self->{dx}, $self->{dy});
        $self->SUPER::paint($g);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use javax::microedition::lcdui::game::Sprite ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
use org::allbinary::animation::image::sprite::SpriteIndexedAnimation ();

1;

