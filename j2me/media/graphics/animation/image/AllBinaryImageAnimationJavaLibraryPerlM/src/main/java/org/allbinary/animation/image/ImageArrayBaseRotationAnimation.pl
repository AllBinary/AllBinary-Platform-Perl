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

package org::allbinary::animation::image::ImageArrayBaseRotationAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::RotationAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{imageModifierUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageModifierUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageModifierUtil'))->getInstanceOrCreate();
    $self->{originalImageArray} = undef unless exists $self->{originalImageArray};
    $self->{imageArray} = ($javax::microedition::lcdui::NullImage::NULL_IMAGE_ARRAY // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE_ARRAY'));
    $self->{currentImage} = undef unless exists $self->{currentImage};
    $self->{totalFrames} = 0 unless exists $self->{totalFrames};
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
}


sub new {
    my ($class, $originalImageArray, $angleInfo, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'totalFrames', 'anchor'} = (0, 0); my $self = $class->SUPER::new($angleInfo, ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(((((int(360 / $angleInfo->getAngleIncrementInfo()->getAngleIncrement())) & 4294967295) ^ 2147483648) - 2147483648)), $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{originalImageArray} = $originalImageArray;
        $self->setImageArray($self->{imageModifierUtil}->getImageArray($originalImageArray));
        $self->{currentImage} = $self->{imageArray}->[$self->{circularIndexUtil}->getIndex()];
    return $self;
}


# throws Exception
sub getAnimationSize {
    my ($self) = @_;
    return $self->SUPER::getAnimationSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationSize');
        return $self->getSize();
}


sub setAlpha {
    my ($self, $alpha) = @_;
    return $self->SUPER::setAlpha(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAlpha');
        if ($self->{alphaP} != $alpha) {
            $self->SUPER::setAlpha($alpha);
            $self->{imageModifierUtil}->reset();
            my $index = $self->{circularIndexUtil}->getIndex();
            $self->{imageModifierUtil}->setAlpha($self->{originalImageArray}->[$index], $self->{imageArray}->[$index], $index, $self->{alphaP});
        }
}


sub nextRotation {
    my ($self) = @_;
    return $self->SUPER::nextRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextRotation');
        $self->SUPER::nextRotation();
        my $index = $self->{circularIndexUtil}->getIndex();
        $self->{imageModifierUtil}->setAlpha($self->{originalImageArray}->[$index], $self->{imageArray}->[$index], $index, $self->{alphaP});
        $self->{currentImage} = $self->{imageArray}->[$index];
}


sub previousRotation {
    my ($self) = @_;
    return $self->SUPER::previousRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousRotation');
        $self->SUPER::previousRotation();
        my $index = $self->{circularIndexUtil}->getIndex();
        $self->{imageModifierUtil}->setAlpha($self->{originalImageArray}->[$index], $self->{imageArray}->[$index], $index, $self->{alphaP});
        $self->{currentImage} = $self->{imageArray}->[$index];
}


sub setFrame {
    my ($self, $index2) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        $self->SUPER::setFrame($index2);
        my $index = $self->{circularIndexUtil}->getIndex();
        $self->{imageModifierUtil}->setAlpha($self->{originalImageArray}->[$index], $self->{imageArray}->[$index], $index, $self->{alphaP});
        $self->{currentImage} = $self->{imageArray}->[$index];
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


sub setImageArray {
    my ($self, $imageArray) = @_;
    return $self->SUPER::setImageArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setImageArray');
        $self->{imageArray} = $imageArray;
        $self->{totalFrames} = scalar(@{$imageArray});
        $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance($self->{totalFrames});
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $graphics->drawImage($self->{currentImage}, $x, $y, $self->{anchor});
}


# throws Exception
sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        my $disposalUtil = ($java::lang::Object::jloaded{'org::allbinary::DisposalUtil'} // java::lang::Object::jload('org::allbinary::DisposalUtil'))->getInstance();
        my $size2 = scalar(@{$self->{imageArray}});
        for (my $index = 0; $index < $size2; $index++) {
            $disposalUtil->disposeImage($self->{imageArray}->[$index]);
        }
        my $size = scalar(@{$self->{originalImageArray}});
        for (my $index = 0; $index < $size; $index++) {
            $disposalUtil->disposeImage($self->{originalImageArray}->[$index]);
        }
        $disposalUtil->disposeImage($self->{currentImage});
}


# throws Throwable
sub finalize {
    my ($self) = @_;
    return $self->SUPER::finalize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::finalize');
        my $disposalUtil = ($java::lang::Object::jloaded{'org::allbinary::DisposalUtil'} // java::lang::Object::jload('org::allbinary::DisposalUtil'))->getInstance();
        my $size2 = scalar(@{$self->{imageArray}});
        for (my $index = 0; $index < $size2; $index++) {
            $disposalUtil->disposeImage($self->{imageArray}->[$index]);
        }
        my $size = scalar(@{$self->{originalImageArray}});
        for (my $index = 0; $index < $size; $index++) {
            $disposalUtil->disposeImage($self->{originalImageArray}->[$index]);
        }
        $disposalUtil->disposeImage($self->{currentImage});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
# lazy: use org::allbinary::DisposalUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::RotationAnimation ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::media::image::ImageModifierUtil ();
# lazy: use org::allbinary::util::CircularIndexUtil ();

1;

