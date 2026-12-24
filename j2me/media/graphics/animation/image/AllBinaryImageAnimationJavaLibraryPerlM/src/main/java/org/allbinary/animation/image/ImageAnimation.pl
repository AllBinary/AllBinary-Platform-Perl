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

package org::allbinary::animation::image::ImageAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::IndexedAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{image} = undef unless exists $self->{image};
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
}


sub new {
    my ($class, $image, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'anchor'} = (0); my $self = $class->SUPER::new($animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{image} = $image;
    return $self;
}


# throws Exception
sub getAnimationSize {
    my ($self) = @_;
    return $self->SUPER::getAnimationSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationSize');
        return $self->getSize();
}


sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
}


sub previousFrame {
    my ($self) = @_;
    return $self->SUPER::previousFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousFrame');
}


sub setFrame {
    my ($self, $index) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
}


sub getFrame {
    my ($self) = @_;
    return $self->SUPER::getFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFrame');
        return 0;
}


sub getSize {
    my ($self) = @_;
    return $self->SUPER::getSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSize');
        return 1;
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
        $graphics->drawImage($self->{image}, $x, $y, $self->{anchor});
}


sub getImage {
    my ($self) = @_;
    return $self->SUPER::getImage(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getImage');
        return $self->{image};
}


# throws Exception
sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        ($java::lang::Object::jloaded{'org::allbinary::DisposalUtil'} // java::lang::Object::jload('org::allbinary::DisposalUtil'))->getInstance()->disposeImage($self->{image});
}


# throws Throwable
sub finalize {
    my ($self) = @_;
    return $self->SUPER::finalize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::finalize');
        ($java::lang::Object::jloaded{'org::allbinary::DisposalUtil'} // java::lang::Object::jload('org::allbinary::DisposalUtil'))->getInstance()->disposeImage($self->{image});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::DisposalUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::IndexedAnimation ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();

1;

