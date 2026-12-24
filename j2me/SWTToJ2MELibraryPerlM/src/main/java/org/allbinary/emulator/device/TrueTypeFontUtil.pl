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

#TTF
package org::allbinary::emulator::device::TrueTypeFontUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::emulator::device::TrueTypeFontUtilBase';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::emulator::device::TrueTypeFontUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{preResourceImageUtil} = ($java::lang::Object::jloaded{'org::allbinary::image::PreResourceImageUtil'} // java::lang::Object::jload('org::allbinary::image::PreResourceImageUtil'))->getInstance();
    $self->{widthFloatArray} = undef unless exists $self->{widthFloatArray};
    $self->{fontImage} = ($org::allbinary::image::opengles::OpenGLESImage::NULL_OPENGL_IMAGE // java::lang::Object::jstatic('org::allbinary::image::opengles::OpenGLESImage', 'NULL_OPENGL_IMAGE'));
    $self->{widthScale} = 0.0 unless exists $self->{widthScale};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::emulator::device::TrueTypeFontUtil::instance;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'widthScale'} = (0.0); my $self = $class->SUPER::new(2);
    _init_fields($self);
        # super(...) made $self above
        if (($java::lang::Object::jloaded{'org::allbinary::AvianUtil'} // java::lang::Object::jload('org::allbinary::AvianUtil'))->isAvian()) {
            $self->{widthFloatArray} = [1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 961.0, 961.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 952.0, 952.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0];
        } else {
            $self->{widthFloatArray} = [1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0];
        }
        $self->{widthScale} = (($self->{scale} == 2) ? 1.2 : 1);
    return $self;
}


sub getFontBitmapGL {
    my ($self, $gl, $filename, $cellSize, $basicColor) = @_;
    return $self->SUPER::getFontBitmapGL(@_[1..$#_]) if (@_ != 5 || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::getFontBitmapGL');
        try {
            if (java::lang::Object::jsame($self->{fontImage}, ($org::allbinary::image::opengles::OpenGLESImage::NULL_OPENGL_IMAGE // java::lang::Object::jstatic('org::allbinary::image::opengles::OpenGLESImage', 'NULL_OPENGL_IMAGE')))
            ) {
                my $canvasStrings = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance();
                my $openGLCapabilities = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLCapabilities'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLCapabilities'))->getInstance();
                if ($openGLCapabilities->isTextureSizeValid(1024) && $self->{scale} == 2) {
                    my $FONT_ATLAS_1024 = "/font_1024.png";
                    my $image = ($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createImageFromInputStream(($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance()->getResourceAsStream($FONT_ATLAS_1024));
                    $image->setName($canvasStrings->{FONT_ATLAS});
                    $self->{fontImage} = $self->{preResourceImageUtil}->encapsulate($image);
                } elsif ($openGLCapabilities->isTextureSizeValid(512)) {
                    my $FONT_ATLAS_512 = "/font_512.png";
                    my $image = ($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createImageFromInputStream(($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance()->getResourceAsStream($FONT_ATLAS_512));
                    $image->setName($canvasStrings->{FONT_ATLAS});
                    $self->{fontImage} = $self->{preResourceImageUtil}->encapsulate($image);
                } else {
                    my $FONT_ATLAS_512 = "/font_512.png";
                    my $image = ($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createImageFromInputStream(($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance()->getResourceAsStream($FONT_ATLAS_512));
                    $image->setName($canvasStrings->{FONT_ATLAS});
                    $self->{fontImage} = $self->{preResourceImageUtil}->encapsulate($image);
                }
                return $self->{fontImage};
            } else {
                return $self->{fontImage};
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($commonStrings->{EXCEPTION}, $self, $commonStrings->{EXCEPTION}, $e);
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
            } else { die $jexception; }}
}


sub saveFontAtlasAsFile {
    my ($self) = @_;
    return $self->SUPER::saveFontAtlasAsFile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::saveFontAtlasAsFile');
        my $image = $self->getFontBitmap(undef, $self->{cellSize}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE});
        my $imageLoader = ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::ImageLoader'} // java::lang::Object::jload('org::eclipse::swt::graphics::ImageLoader'))->new();
        my $width = $image->getWidth();
        my $height = $image->getHeight();
        my $pixels = [(0) x ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))];
        $image->getRGB($pixels, 0, $width, 0, 0, $width, $height);
        my $imageData = ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::ImageData'} // java::lang::Object::jload('org::eclipse::swt::graphics::ImageData'))->new($width, $height, 32, ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::PaletteData'} // java::lang::Object::jload('org::eclipse::swt::graphics::PaletteData'))->new(0xFF0000, 0xFF00, 0xFF));
        for (my $index = 0; $index < scalar(@{$pixels}); $index++) {
            $pixels->[$index] = (((($pixels->[$index] & (0xFFFFFF)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        for (my $row = 0; $row < $height; $row++) {
            $imageData->setPixels(0, $row, $width, $pixels, (((($row * $width) & 4294967295) ^ 2147483648) - 2147483648));
        }
        $imageData->{transparentPixel} = $imageData->getPixel(0, 0);
        $imageLoader->{data} = [$imageData];
        $imageLoader->save((($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{PERIOD} // 'null') . (($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance()->{FONT_ATLAS} // 'null'), ($org::eclipse::swt::SWT::IMAGE_PNG // java::lang::Object::jstatic('org::eclipse::swt::SWT', 'IMAGE_PNG')));
}


sub getFontBitmap {
    my ($self, $filename, $cellSize, $basicColor) = @_;
    return $self->SUPER::getFontBitmap(@_[1..$#_]) if (@_ != 4 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::getFontBitmap');
        my $cellsPerRow2 = (((($self->{CELLS_PER_ROW} * 2) & 4294967295) ^ 2147483648) - 2147483648);
        my $cellsPerRow3 = (((($self->{CELLS_PER_ROW} * 3) & 4294967295) ^ 2147483648) - 2147483648);
        my $cellsPerRow4 = (((($self->{CELLS_PER_ROW} * 4) & 4294967295) ^ 2147483648) - 2147483648);
        my $cellsPerRow5 = (((($self->{CELLS_PER_ROW} * 5) & 4294967295) ^ 2147483648) - 2147483648);
        my $cellsPerRow6 = (((($self->{CELLS_PER_ROW} * 6) & 4294967295) ^ 2147483648) - 2147483648);
        my $cellsPerRow7 = (((($self->{CELLS_PER_ROW} * 7) & 4294967295) ^ 2147483648) - 2147483648);
        my $image = ($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createImage($self->{textureSize}, $self->{textureSize});
        my $graphics = $image->getGraphics();
        $graphics->setColor(int($basicColor // java::lang::Object::jnpe()));
        my $biggestHeight = 0;
        my $bounds = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY(0, 0), $cellSize, $cellSize);
        my $x = 0;
        my $y = 0;
        for (my $index = 0; $index < $self->{size}; $index++) {
            do { my $ja = $self->{characterArray}; my $ji = 0; $ja->[$ji] = (($index) >= 0 && ($index) < length($self->{pattern}) ? substr($self->{pattern}, $index, 1) : java::lang::Object::jsioobe($index, $self->{pattern})) };
            $self->{_characterWidth}->[$index] = $bounds->getMaxX();
            if ((((($bounds->getMaxY() - $bounds->getPoint()->getX()) & 4294967295) ^ 2147483648) - 2147483648) > $biggestHeight) {
                $biggestHeight = (((($bounds->getMaxY() - $bounds->getPoint()->getX()) & 4294967295) ^ 2147483648) - 2147483648);
            }
            $x = (((((do { use integer; $index % $self->{CELLS_PER_ROW} }) * $cellSize) & 4294967295) ^ 2147483648) - 2147483648);
            $x = (((($x + ((do { use integer; $cellSize >> 1 }))) & 4294967295) ^ 2147483648) - 2147483648);
            $x = (((($x - ((do { use integer; $self->{_characterWidth}->[$index] >> 1 }))) & 4294967295) ^ 2147483648) - 2147483648);
            $y = ((((-((do { use integer; $cellSize >> 1 }))) & 4294967295) ^ 2147483648) - 2147483648);
            if ($index >= $self->{CELLS_PER_ROW}) {
                $y = (((($y + ($cellSize)) & 4294967295) ^ 2147483648) - 2147483648);
            }
            if ($index >= $cellsPerRow2) {
                $y = (((($y + ($cellSize)) & 4294967295) ^ 2147483648) - 2147483648);
            }
            if ($index >= $cellsPerRow3) {
                $y = (((($y + ($cellSize)) & 4294967295) ^ 2147483648) - 2147483648);
            }
            if ($index >= $cellsPerRow4) {
                $y = (((($y + ($cellSize)) & 4294967295) ^ 2147483648) - 2147483648);
            }
            if ($index >= $cellsPerRow5) {
                $y = (((($y + ($cellSize)) & 4294967295) ^ 2147483648) - 2147483648);
            }
            if ($index >= $cellsPerRow6) {
                $y = (((($y + ($cellSize)) & 4294967295) ^ 2147483648) - 2147483648);
            }
            if ($index >= $cellsPerRow7) {
                $y = (((($y + ($cellSize)) & 4294967295) ^ 2147483648) - 2147483648);
            }
            $y = (((($y + ($cellSize)) & 4294967295) ^ 2147483648) - 2147483648);
            $y = (((($y - ((do { use integer; $cellSize >> 2 }))) & 4294967295) ^ 2147483648) - 2147483648);
            $graphics->drawChar($self->{characterArray}->[0], $x, $y, 0);
        }
        return $image;
}


sub getFontWidths {
    my ($self, $filename, $fontSize) = @_;
    return $self->SUPER::getFontWidths(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getFontWidths');
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        for (my $index = 0; $index < $self->{size}; $index++) {
            do { my $ja = $self->{characterArray}; my $ji = 0; $ja->[$ji] = (($index) >= 0 && ($index) < length($self->{pattern}) ? substr($self->{pattern}, $index, 1) : java::lang::Object::jsioobe($index, $self->{pattern})) };
            if ($self->{characterArray}->[0] eq " ") {
                $self->{_characterWidth}->[$index] = (int($fontSize / 4));
            } else {
                my $shortPatternIndex = index($self->{shortPattern}, $self->{characterArray}->[0]);
                my $w = ((((java::lang::Object::jd2i(($self->{widthFloatArray}->[$shortPatternIndex] / 75.0)) + 19) & 4294967295) ^ 2147483648) - 2147483648);
                $self->{_characterWidth}->[$index] = $w;
                if ($self->{characterArray}->[0] eq "." || $self->{characterArray}->[0] eq "1") {
                    $self->{_characterWidth}->[$index] = (((($self->{_characterWidth}->[$index] + (4)) & 4294967295) ^ 2147483648) - 2147483648);
                }
                if ($self->{characterArray}->[0] ge "a" && $self->{characterArray}->[0] lt "k") {
                    $self->{_characterWidth}->[$index] = (((($self->{_characterWidth}->[$index] - (2)) & 4294967295) ^ 2147483648) - 2147483648);
                }
                if ($self->{characterArray}->[0] ge "k" && $self->{characterArray}->[0] lt "v") {
                    $self->{_characterWidth}->[$index] = (((($self->{_characterWidth}->[$index] - (4)) & 4294967295) ^ 2147483648) - 2147483648);
                }
                if ($self->{characterArray}->[0] ge "v" && $self->{characterArray}->[0] lt "z") {
                    $self->{_characterWidth}->[$index] = (((($self->{_characterWidth}->[$index] - (8)) & 4294967295) ^ 2147483648) - 2147483648);
                }
                if ($self->{characterArray}->[0] eq "D") {
                    $self->{_characterWidth}->[$index] = (((($self->{_characterWidth}->[$index] - (4)) & 4294967295) ^ 2147483648) - 2147483648);
                }
                if ($self->{characterArray}->[0] ge "A" && $self->{characterArray}->[0] le "Z") {
                    $self->{_characterWidth}->[$index] = (((($self->{_characterWidth}->[$index] - (2)) & 4294967295) ^ 2147483648) - 2147483648);
                }
            }
            $self->{_characterWidth}->[$index] = java::lang::Object::jd2i(($self->{_characterWidth}->[$index] * $self->{widthScale}));
        }
        return $self->{_characterWidth};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
BEGIN { require org::eclipse::swt::SWT if grep { !ref($_) && -f "$_/org/eclipse/swt/SWT.pm" } @INC; }
# lazy: use org::eclipse::swt::graphics::ImageData ();
# lazy: use org::eclipse::swt::graphics::ImageLoader ();
# lazy: use org::eclipse::swt::graphics::PaletteData ();
# lazy: use org::allbinary::AvianUtil ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::displayable::CanvasStrings ();
# lazy: use org::allbinary::graphics::opengles::OpenGLCapabilities ();
# lazy: use org::allbinary::image::PreResourceImageUtil ();
use org::allbinary::image::opengles::OpenGLESImage ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::emulator::device::TrueTypeFontUtilBase ();

1;

