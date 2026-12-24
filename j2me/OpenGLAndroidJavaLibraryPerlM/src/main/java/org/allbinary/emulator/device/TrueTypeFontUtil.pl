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
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{preResourceImageUtil} = ($java::lang::Object::jloaded{'org::allbinary::image::PreResourceImageUtil'} // java::lang::Object::jload('org::allbinary::image::PreResourceImageUtil'))->getInstance();
    $self->{realFontSize} = 18;
    $self->{fontImage} = ($org::allbinary::image::opengles::OpenGLESImage::NULL_OPENGL_IMAGE // java::lang::Object::jstatic('org::allbinary::image::opengles::OpenGLESImage', 'NULL_OPENGL_IMAGE'));
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::emulator::device::TrueTypeFontUtil::instance;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'realFontSize'} = (0); my $self = $class->SUPER::new(1);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub saveFontAtlasAsFile {
    my ($self) = @_;
    return $self->SUPER::saveFontAtlasAsFile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::saveFontAtlasAsFile');
        try {
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            my $file = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance()->getContext()->getFilesDir();
            my $path = ($file->getAbsolutePath() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance()->{FONT_ATLAS} // 'null');
            $self->{logUtil}->putF($path, $self, $commonStrings->{CONSTRUCTOR});
            my $fos = 'java::io::FileOutputStream'->new($path);
            my $bitmap = ($self->{fontImage}->{openGLBitmap}->getImage())->getBitmap();
            $bitmap->compress(($android::graphics::Bitmap::CompressFormat // java::lang::Object::jstatic('android::graphics::Bitmap', 'CompressFormat'))->{PNG}, 100, $fos);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($commonStrings->{EXCEPTION}, $self, $commonStrings->{EXCEPTION}, $e);
            } else { die $jexception; }}
}


sub getFontBitmapGL {
    my ($self, $gl, $filename, $cellSize, $basicColor) = @_;
    return $self->SUPER::getFontBitmapGL(@_[1..$#_]) if (@_ != 5 || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::getFontBitmapGL');
        if (java::lang::Object::jsame($self->{fontImage}, ($org::allbinary::image::opengles::OpenGLESImage::NULL_OPENGL_IMAGE // java::lang::Object::jstatic('org::allbinary::image::opengles::OpenGLESImage', 'NULL_OPENGL_IMAGE')))
            ) {
            my $cellsPerRow2 = (((($self->{CELLS_PER_ROW} * 2) & 4294967295) ^ 2147483648) - 2147483648);
            my $cellsPerRow3 = (((($self->{CELLS_PER_ROW} * 3) & 4294967295) ^ 2147483648) - 2147483648);
            my $cellsPerRow4 = (((($self->{CELLS_PER_ROW} * 4) & 4294967295) ^ 2147483648) - 2147483648);
            my $cellsPerRow5 = (((($self->{CELLS_PER_ROW} * 5) & 4294967295) ^ 2147483648) - 2147483648);
            my $cellsPerRow6 = (((($self->{CELLS_PER_ROW} * 6) & 4294967295) ^ 2147483648) - 2147483648);
            my $cellsPerRow7 = (((($self->{CELLS_PER_ROW} * 7) & 4294967295) ^ 2147483648) - 2147483648);
            my $typeface = ($android::graphics::Typeface::DEFAULT // java::lang::Object::jstatic('android::graphics::Typeface', 'DEFAULT'));
            my $textureSize = $self->getAsTextureSize((((($self->{CELLS_PER_ROW} * $cellSize) & 4294967295) ^ 2147483648) - 2147483648));
            my $bitmap = 'android::graphics::Bitmap'->createBitmap($textureSize, $textureSize, ($android::graphics::Bitmap::Config // java::lang::Object::jstatic('android::graphics::Bitmap', 'Config'))->{ARGB_8888});
            my $canvas = 'android::graphics::Canvas'->new($bitmap);
            my $paint = 'android::graphics::Paint'->new();
            $paint->setTypeface($typeface);
            $paint->setTextSize($self->{realFontSize});
            $paint->setAlpha($basicColor->{alpha});
            $paint->setColor(int($basicColor // java::lang::Object::jnpe()));
            my $biggestHeight = 0;
            my $bounds = 'android::graphics::Rect'->new();
            my $x = 0;
            my $y = 0;
            for (my $index = 0; $index < $self->{size}; $index++) {
                do { my $ja = $self->{characterArray}; my $ji = 0; $ja->[$ji] = (($index) >= 0 && ($index) < length($self->{pattern}) ? substr($self->{pattern}, $index, 1) : java::lang::Object::jsioobe($index, $self->{pattern})) };
                $paint->getTextBounds($self->{characterArray}, 0, 1, $bounds);
                $self->{_characterWidth}->[$index] = $bounds->{right};
                if ($bounds->{bottom} - $bounds->{top} > $biggestHeight) {
                    $biggestHeight = $bounds->{bottom} - $bounds->{top};
                }
                $x = (((((do { use integer; $index % $self->{CELLS_PER_ROW} }) * $cellSize) & 4294967295) ^ 2147483648) - 2147483648);
                $x = (((($x + ((do { use integer; $cellSize >> 1 }))) & 4294967295) ^ 2147483648) - 2147483648);
                $x = (((($x - ((do { use integer; $self->{_characterWidth}->[$index] >> 1 }))) & 4294967295) ^ 2147483648) - 2147483648);
                $y = 0;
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
                $canvas->drawText($self->{characterArray}, 0, 1, $x - 3.0, $y - 6.0, $paint);
            }
            $canvas->save();
            my $image = ($java::lang::Object::jloaded{'org::microemu::android::device::AndroidImmutableImage'} // java::lang::Object::jload('org::microemu::android::device::AndroidImmutableImage'))->create($bitmap);
            $self->{fontImage} = $self->{preResourceImageUtil}->encapsulate($image);
            return $self->{fontImage};
        } else {
            return $self->{fontImage};
        }
}


sub getFontWidths {
    my ($self, $filename, $fontSize) = @_;
    return $self->SUPER::getFontWidths(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getFontWidths');
        my $typeface = ($android::graphics::Typeface::DEFAULT // java::lang::Object::jstatic('android::graphics::Typeface', 'DEFAULT'));
        my $paint = 'android::graphics::Paint'->new();
        $paint->setTypeface($typeface);
        $paint->setTextSize($fontSize);
        $paint->setARGB(255, 255, 255, 255);
        my $bounds = 'android::graphics::Rect'->new();
        for (my $index = 0; $index < $self->{size}; $index++) {
            do { my $ja = $self->{characterArray}; my $ji = 0; $ja->[$ji] = (($index) >= 0 && ($index) < length($self->{pattern}) ? substr($self->{pattern}, $index, 1) : java::lang::Object::jsioobe($index, $self->{pattern})) };
            $paint->getTextBounds($self->{characterArray}, 0, 1, $bounds);
            if ($index < $self->{lastCapIndex}) {
                if ($self->{characterArray}->[0] eq "1") {
                    $self->{_characterWidth}->[$index] = $bounds->{right} + 3;
                } elsif ($self->{characterArray}->[0] eq "J" || $self->{characterArray}->[0] eq "V" || $self->{characterArray}->[0] eq "2" || $self->{characterArray}->[0] eq "9" || $self->{characterArray}->[0] eq "I" || $self->{characterArray}->[0] eq "N" || $self->{characterArray}->[0] eq "U") {
                    $self->{_characterWidth}->[$index] = $bounds->{right} + 1;
                } elsif ($self->{characterArray}->[0] eq "4" || $self->{characterArray}->[0] eq "C" || $self->{characterArray}->[0] eq "E" || $self->{characterArray}->[0] eq "O") {
                    $self->{_characterWidth}->[$index] = $bounds->{right} - 2;
                } elsif ($self->{characterArray}->[0] eq "B" || $self->{characterArray}->[0] eq "D" || $self->{characterArray}->[0] eq "G" || $self->{characterArray}->[0] eq "H" || $self->{characterArray}->[0] eq "T" || $self->{characterArray}->[0] eq "W") {
                    $self->{_characterWidth}->[$index] = $bounds->{right} - 3;
                } elsif ($self->{characterArray}->[0] eq "A" || $self->{characterArray}->[0] eq "Q" || $self->{characterArray}->[0] eq "R") {
                    $self->{_characterWidth}->[$index] = $bounds->{right} - 5;
                } elsif ($self->{characterArray}->[0] eq "M") {
                    $self->{_characterWidth}->[$index] = $bounds->{right} - 6;
                } elsif ($self->{characterArray}->[0] eq "m") {
                    $self->{_characterWidth}->[$index] = $bounds->{right} - 8;
                } else {
                    $self->{_characterWidth}->[$index] = $bounds->{right};
                }
            } else {
                if ($self->{characterArray}->[0] eq " ") {
                    $self->{_characterWidth}->[$index] = $bounds->{right} + 10;
                } elsif ($self->{characterArray}->[0] eq "l" || $self->{characterArray}->[0] eq "i" || $self->{characterArray}->[0] eq "j" || $self->{characterArray}->[0] eq "." || $self->{characterArray}->[0] eq "!" || $self->{characterArray}->[0] eq "|") {
                    $self->{_characterWidth}->[$index] = $bounds->{right} + 6;
                } elsif ($self->{characterArray}->[0] eq "f" || $self->{characterArray}->[0] eq "t" || $self->{characterArray}->[0] eq "u" || $self->{characterArray}->[0] eq "v") {
                    $self->{_characterWidth}->[$index] = $bounds->{right} + 1;
                } elsif ($self->{characterArray}->[0] eq "r") {
                    $self->{_characterWidth}->[$index] = $bounds->{right} + 2;
                } elsif ($self->{characterArray}->[0] eq "a" || $self->{characterArray}->[0] eq "b" || $self->{characterArray}->[0] eq "g" || $self->{characterArray}->[0] eq "u") {
                    $self->{_characterWidth}->[$index] = $bounds->{right} - 1;
                } elsif ($self->{characterArray}->[0] eq "o" || $self->{characterArray}->[0] eq "e") {
                    $self->{_characterWidth}->[$index] = $bounds->{right} - 2;
                } elsif ($self->{characterArray}->[0] eq "m") {
                    $self->{_characterWidth}->[$index] = $bounds->{right} - 7;
                } else {
                    $self->{_characterWidth}->[$index] = $bounds->{right};
                }
            }
        }
        $self->{_characterWidth}->[0] = (((((do { use integer; $fontSize >> 1 }) - 2) & 4294967295) ^ 2147483648) - 2147483648);
        return $self->{_characterWidth};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::File ();
use java::io::FileOutputStream ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use javax::microedition::lcdui::Image ();
# use android::graphics::Bitmap ();
# use android::graphics::Canvas ();
# use android::graphics::Paint ();
# use android::graphics::Rect ();
# use android::graphics::Typeface ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::displayable::CanvasStrings ();
# lazy: use org::allbinary::image::PreResourceImageUtil ();
use org::allbinary::image::opengles::OpenGLESImage ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::microemu::android::device::AndroidImageInterface ();
# lazy: use org::microemu::android::device::AndroidImmutableImage ();
use org::allbinary::emulator::device::TrueTypeFontUtilBase ();

1;

