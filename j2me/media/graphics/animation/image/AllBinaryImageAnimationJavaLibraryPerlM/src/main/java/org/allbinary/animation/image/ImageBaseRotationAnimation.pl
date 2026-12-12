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

package org::allbinary::animation::image::ImageBaseRotationAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::RotationAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{image} = undef unless exists $self->{image};
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
}


sub new {
    my ($class, $image, $angleInfo, $totalAngle, $animationBehavior) = @_;
    my $self = $class->SUPER::new($angleInfo, ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance($totalAngle / $angleInfo->getAngleIncrementInfo()->getAngleIncrement()), $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{image} = $image;
    return $self;
}


# throws Exception
sub getAnimationSize {
    my ($self) = @_;
    return $self->SUPER::getAnimationSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationSize');
        return unpack('l', pack('L', ($self->getSize()) & 0xffffffff));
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


sub getWidth {
    my ($self) = @_;
    return $self->SUPER::getWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWidth');
        return unpack('l', pack('L', ($self->{image}->getWidth()) & 0xffffffff));
}


sub getHeight {
    my ($self) = @_;
    return $self->SUPER::getHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHeight');
        return unpack('l', pack('L', ($self->{image}->getHeight()) & 0xffffffff));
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
use org::allbinary::animation::RotationAnimation ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::util::CircularIndexUtil ();

1;

