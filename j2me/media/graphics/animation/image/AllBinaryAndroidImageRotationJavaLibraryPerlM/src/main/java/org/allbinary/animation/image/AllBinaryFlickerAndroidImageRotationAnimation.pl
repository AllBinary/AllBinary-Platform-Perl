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

package org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::animation::image::ImageBaseRotationAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{imageModifierUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageModifierUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageModifierUtil'))->getInstanceOrCreate();
    $self->{androidImageUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::AndroidImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::AndroidImageUtil'))->getInstance();
    $self->{matrix} = 'android::graphics::Matrix'->new();
    $self->{halfWidth} = 0 unless exists $self->{halfWidth};
    $self->{halfHeight} = 0 unless exists $self->{halfHeight};
    $self->{increment} = 0 unless exists $self->{increment};
    $self->{originalImage} = undef unless exists $self->{originalImage};
}


sub new {
    my ($class, $originalImage, $image, $angleInfo, $totalAngle, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'halfWidth', 'halfHeight', 'increment'} = (0, 0, 0); my $self = $class->SUPER::new($image, $angleInfo, $totalAngle, $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{originalImage} = $originalImage;
        $self->{halfWidth} = (do { use integer; $image->getWidth() >> 1 });
        $self->{halfHeight} = (do { use integer; $image->getHeight() >> 1 });
        $self->{increment} = ($self->{angleInfo}->getAngleIncrementInfo()->getAngleIncrement());
    return $self;
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBasicColorP');
        my $changed = 0;
        if (!defined($self->getBasicColorP()) || int($self->getBasicColorP() // java::lang::Object::jnpe()) != int($basicColor // java::lang::Object::jnpe())) {
            $self->{imageModifierUtil}->setColor($self->{originalImage}, $self->getImage(), 0, $basicColor);
            $changed = 1;
        }
        $self->SUPER::setBasicColorP($basicColor);
        if ($changed) {
            $self->{matrix}->setRotate(0.0, $self->{halfWidth}, $self->{halfHeight});
            $self->updateImage();
        }
}


sub changeBasicColor {
    my ($self, $basicColor) = @_;
    return $self->SUPER::changeBasicColor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::changeBasicColor');
        $self->setBasicColorP($basicColor);
}


sub setAlpha {
    my ($self, $alpha) = @_;
    return $self->SUPER::setAlpha(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAlpha');
        my $changed = 0;
        if ($self->{alphaP} != $alpha) {
            $changed = 1;
        }
        $self->SUPER::setAlpha($alpha);
        $self->{imageModifierUtil}->setAlpha($self->{originalImage}, $self->getImage(), 0, $self->{alphaP});
        if ($changed) {
            $self->{matrix}->setRotate(0.0, $self->{halfWidth}, $self->{halfHeight});
            $self->updateImage();
        }
}


sub nextRotation {
    my ($self) = @_;
    return $self->SUPER::nextRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextRotation');
        $self->SUPER::nextRotation();
        $self->{matrix}->setRotate($self->{increment}, $self->{halfWidth}, $self->{halfHeight});
        $self->updateImage();
}


sub previousRotation {
    my ($self) = @_;
    return $self->SUPER::previousRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousRotation');
        $self->SUPER::previousRotation();
        $self->{matrix}->setRotate(-$self->{increment}, $self->{halfWidth}, $self->{halfHeight});
        $self->updateImage();
}


sub updateImage {
    my ($self) = @_;
    return $self->SUPER::updateImage(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateImage');
        $self->{androidImageUtil}->rotate($self->getImage(), $self->{originalImage}, $self->{matrix}, $self->{imageModifierUtil}->{paint});
}


sub setFrame {
    my ($self, $index) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        my $currentFrame = $self->{circularIndexUtil}->getIndex();
        $self->{circularIndexUtil}->setIndex($index);
        my $newFrame = $self->{circularIndexUtil}->getIndex();
        $self->{angleInfo}->adjustAngle($newFrame);
        $self->{matrix}->setRotate(((((($newFrame - $currentFrame) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{increment}, $self->{halfWidth}, $self->{halfHeight});
        $self->updateImage();
}

use java::lang::Object ();
# use android::graphics::Matrix ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::media::image::AndroidImageUtil ();
# lazy: use org::allbinary::media::image::ImageModifierUtil ();
use org::allbinary::animation::image::ImageBaseRotationAnimation ();

1;

