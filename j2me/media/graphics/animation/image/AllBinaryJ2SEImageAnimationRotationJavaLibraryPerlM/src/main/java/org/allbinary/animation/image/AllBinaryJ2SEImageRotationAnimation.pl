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

package org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::ImageBaseRotationAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{imageRotationUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageRotationUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageRotationUtil'))->getInstance();
    $self->{imageModifierUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageModifierUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageModifierUtil'))->getInstanceOrCreate();
    $self->{realOriginalImage} = undef unless exists $self->{realOriginalImage};
    $self->{originalImageArray} = [(undef) x (1)];
    $self->{twoImages} = [(undef) x (2)];
    $self->{imageToShow} = undef unless exists $self->{imageToShow};
    $self->{bufferedImageIndex} = 0 unless exists $self->{bufferedImageIndex};
    $self->{lastScaleX} = 1.0;
    $self->{lastScaleY} = 1.0;
    $self->{scaleX} = 1.0;
    $self->{scaleY} = 1.0;
    $self->{maxScaleX} = 0.0 unless exists $self->{maxScaleX};
    $self->{maxScaleY} = 0.0 unless exists $self->{maxScaleY};
    $self->{alphaProcessor} = ($java::lang::Object::jloaded{'org::allbinary::animation::image::ModifierBaseProcessor'} // java::lang::Object::jload('org::allbinary::animation::image::ModifierBaseProcessor'))->getInstance();
    $self->{setColorProcessor} = ($java::lang::Object::jloaded{'org::allbinary::animation::image::ModifierBaseProcessor'} // java::lang::Object::jload('org::allbinary::animation::image::ModifierBaseProcessor'))->getInstance();
    $self->{changeColorProcessor} = ($java::lang::Object::jloaded{'org::allbinary::animation::image::ModifierBaseProcessor'} // java::lang::Object::jload('org::allbinary::animation::image::ModifierBaseProcessor'))->getInstance();
    $self->{scaleProcessor} = ($java::lang::Object::jloaded{'org::allbinary::animation::image::ScaleProcessor'} // java::lang::Object::jload('org::allbinary::animation::image::ScaleProcessor'))->getInstance();
}


sub new {
    my ($class, $originalImage, $image, $angleInfo, $totalAngle, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'bufferedImageIndex', 'lastScaleX', 'lastScaleY', 'scaleX', 'scaleY', 'maxScaleX', 'maxScaleY'} = (0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0); my $self = $class->SUPER::new($image, $angleInfo, $totalAngle, $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{realOriginalImage} = $originalImage;
        $self->{originalImageArray}->[0] = $originalImage;
        $self->{imageToShow} = $image;
        $self->{twoImages}->[0] = $image;
        do { my $ja = $self->{twoImages}; my $ji = 1; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCopyUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCopyUtil'))->getInstance()->createImageForRotation($image) };
    return $self;
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBasicColorP');
        my $changed = 0;
        if (!defined($self->getBasicColorP()) || int($self->getBasicColorP() // java::lang::Object::jnpe()) != int($basicColor // java::lang::Object::jnpe())) {
            $changed = 1;
        }
        $self->SUPER::setBasicColorP($basicColor);
        if ($changed) {
            $self->{setColorProcessor} = ($java::lang::Object::jloaded{'org::allbinary::animation::image::SetColorProcessor'} // java::lang::Object::jload('org::allbinary::animation::image::SetColorProcessor'))->getInstance();
            $self->updateImage();
        }
}


sub changeBasicColor {
    my ($self, $basicColor) = @_;
    return $self->SUPER::changeBasicColor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::changeBasicColor');
        my $changed = 0;
        if (!defined($self->getChangeBasicColor()) || int($self->getChangeBasicColor() // java::lang::Object::jnpe()) != int($basicColor // java::lang::Object::jnpe())) {
            $changed = 1;
        }
        $self->SUPER::changeBasicColor($basicColor);
        if ($changed) {
            $self->{changeColorProcessor} = ($java::lang::Object::jloaded{'org::allbinary::animation::image::ChangeColorProcessor'} // java::lang::Object::jload('org::allbinary::animation::image::ChangeColorProcessor'))->getInstance();
            $self->updateImage();
        }
}


sub setAlpha {
    my ($self, $alpha) = @_;
    return $self->SUPER::setAlpha(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAlpha');
        my $changed = 0;
        if ($self->{alphaP} != $alpha) {
            $changed = 1;
        }
        $self->SUPER::setAlpha($alpha);
        if ($changed) {
            $self->{alphaProcessor} = ($java::lang::Object::jloaded{'org::allbinary::animation::image::AlphaProcessor'} // java::lang::Object::jload('org::allbinary::animation::image::AlphaProcessor'))->getInstance();
            $self->updateImage();
        }
}


sub setScale {
    my ($self, $scaleX, $scaleY) = @_;
    return $self->SUPER::setScale(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setScale');
        $self->{scaleX} = $scaleX;
        $self->{scaleY} = $scaleY;
        if ($self->{scaleX} != $self->{lastScaleX} || $self->{scaleY} != $self->{lastScaleY}) {
            $self->{scaleProcessor}->update($self->{realOriginalImage}, $self->{originalImageArray}, $self->{twoImages}, $self->{bufferedImageIndex}, $self->{scaleX}, $self->{scaleY}, $self->{maxScaleX}, $self->{maxScaleY});
            $self->updateImage();
        }
        $self->{lastScaleX} = $self->{scaleX};
        $self->{lastScaleY} = $self->{scaleY};
}


sub setMaxScale {
    my ($self, $maxScaleX, $maxScaleY) = @_;
    return $self->SUPER::setMaxScale(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setMaxScale');
        $self->{maxScaleX} = $maxScaleX;
        $self->{maxScaleY} = $maxScaleY;
        $self->{scaleProcessor}->update($self->{realOriginalImage}, $self->{originalImageArray}, $self->{twoImages}, $self->{bufferedImageIndex}, $self->{scaleX}, $self->{scaleY}, $self->{maxScaleX}, $self->{maxScaleY});
        $self->updateImage();
}


sub nextRotation {
    my ($self) = @_;
    return $self->SUPER::nextRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextRotation');
        $self->SUPER::nextRotation();
        $self->updateImage();
}


sub previousRotation {
    my ($self) = @_;
    return $self->SUPER::previousRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousRotation');
        $self->SUPER::previousRotation();
        $self->updateImage();
}


sub updateImage {
    my ($self) = @_;
    return $self->SUPER::updateImage(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateImage');
        $self->{imageRotationUtil}->rotateImage($self->{originalImageArray}->[0], $self->{twoImages}->[$self->{bufferedImageIndex}], (((($self->{angleInfo}->getAngle() + 90) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{alphaProcessor}->updateAlpha($self->{imageModifierUtil}, ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')), $self->{twoImages}->[$self->{bufferedImageIndex}], 0, $self->{alphaP});
        $self->{setColorProcessor}->updateColor($self->{imageModifierUtil}, ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')), $self->{twoImages}->[$self->{bufferedImageIndex}], 0, $self->{basicColor});
        $self->{changeColorProcessor}->updateColor($self->{imageModifierUtil}, ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')), $self->{twoImages}->[$self->{bufferedImageIndex}], 0, $self->{changeBasicColorP});
        $self->swap();
}


sub setFrame {
    my ($self, $index) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        $self->SUPER::setFrame($index);
        $self->updateImage();
}


sub swap {
    my ($self) = @_;
    return $self->SUPER::swap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::swap');
        $self->{imageToShow} = $self->{twoImages}->[$self->{bufferedImageIndex}];
        if ($self->{bufferedImageIndex} == 0) {
            $self->{bufferedImageIndex} = 1;
        } else {
            $self->{bufferedImageIndex} = 0;
        }
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $graphics->drawImage($self->{imageToShow}, $x, $y, $self->{anchor});
}


# throws Exception
sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        $self->SUPER::close();
        my $disposalUtil = ($java::lang::Object::jloaded{'org::allbinary::DisposalUtil'} // java::lang::Object::jload('org::allbinary::DisposalUtil'))->getInstance();
        my $size2 = scalar(@{$self->{twoImages}});
        for (my $index = 0; $index < $size2; $index++) {
            $disposalUtil->disposeImage($self->{twoImages}->[$index]);
        }
        my $size = scalar(@{$self->{originalImageArray}});
        for (my $index = 0; $index < $size; $index++) {
            $disposalUtil->disposeImage($self->{originalImageArray}->[$index]);
        }
        $disposalUtil->disposeImage($self->{realOriginalImage});
        $disposalUtil->disposeImage($self->{imageToShow});
}


# throws Throwable
sub finalize {
    my ($self) = @_;
    return $self->SUPER::finalize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::finalize');
        $self->SUPER::finalize();
        my $disposalUtil = ($java::lang::Object::jloaded{'org::allbinary::DisposalUtil'} // java::lang::Object::jload('org::allbinary::DisposalUtil'))->getInstance();
        my $size2 = scalar(@{$self->{twoImages}});
        for (my $index = 0; $index < $size2; $index++) {
            $disposalUtil->disposeImage($self->{twoImages}->[$index]);
        }
        my $size = scalar(@{$self->{originalImageArray}});
        for (my $index = 0; $index < $size; $index++) {
            $disposalUtil->disposeImage($self->{originalImageArray}->[$index]);
        }
        $disposalUtil->disposeImage($self->{realOriginalImage});
        $disposalUtil->disposeImage($self->{imageToShow});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
# lazy: use org::allbinary::DisposalUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::media::image::ImageCopyUtil ();
# lazy: use org::allbinary::media::image::ImageModifierUtil ();
# lazy: use org::allbinary::media::image::ImageRotationUtil ();
use org::allbinary::animation::image::ImageBaseRotationAnimation ();
# lazy: use org::allbinary::animation::image::ModifierBaseProcessor ();
# lazy: use org::allbinary::animation::image::ScaleProcessor ();
# lazy: use org::allbinary::animation::image::SetColorProcessor ();
# lazy: use org::allbinary::animation::image::ChangeColorProcessor ();
# lazy: use org::allbinary::animation::image::AlphaProcessor ();

1;

