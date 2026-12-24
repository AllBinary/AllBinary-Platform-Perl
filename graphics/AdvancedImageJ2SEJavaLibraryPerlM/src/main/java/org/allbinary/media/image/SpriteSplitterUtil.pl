# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::media::image::SpriteSplitterUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::SpriteSplitterUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{ANIMATIONS_LABELS} = ["Row Total:", "Column Total:", "Column Total:", "Row Total:", "Column Total:", "Row Total:"];
    $self->{DIRECTIONAL_ANIMATIONS} = "Directional DLRU";
    $self->{HORIZONTAL_ANIMATIONS} = "Horizontal Animations";
    $self->{HORIZONTAL_SPRITE} = "Horizontal A=R=Y F=C=X";
    $self->{ROW_NAME} = ["idle", "walk", "attack", "defeat"];
    $self->{_ROW} = "_row";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::SpriteSplitterUtil::instance;
}


# throws Exception
sub process {
    my ($self, $imageProcessorInput, $totalFrames, $totalAnimations, $widthReduction, $heightReduction, $increaseWidth, $increaseHeight, $spriteType, $visitor) = @_;
        my $bufferedImage = undef;
        my $generatedBufferedImageArray = undef;
        my $bufferedImageArray = $imageProcessorInput->getBufferedImageArray();
        for (my $index = 0; $index < scalar(@{$bufferedImageArray}); $index++) {
            $bufferedImage = $bufferedImageArray->[$index];
            $self->{logUtil}->putF($spriteType, $self, $self->{commonStrings}->{RUN});
            if (($spriteType // "\x{110000}") eq $self->{HORIZONTAL_SPRITE}) {
                my $cellHeight = $bufferedImage->getHeight() / $totalAnimations;
                my $cellWidth = $bufferedImage->getWidth() / $totalFrames;
                my $columns = $totalFrames;
                my $rows = $totalAnimations;
                $generatedBufferedImageArray = [map { [(undef) x ($columns)] } 1 .. ($rows)];
                $self->{logUtil}->putF("Processing Individual Cells columns: " . $columns . " rows: " . $rows, $self, $self->{commonStrings}->{RUN});
                $self->{logUtil}->putF("Processing Individual Cells cellHeight: " . $cellHeight . " cellWidth: " . $cellWidth, $self, $self->{commonStrings}->{RUN});
                my $imageUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUtil'))->getInstance();
                my $nameEnding = undef;
                my $x = 0;
                my $y = 0;
                for (my $index2 = 0; $index2 < $rows; $index2++) {
                    $y = (((($cellHeight * $index2) & 4294967295) ^ 2147483648) - 2147483648);
                    for (my $index3 = 0; $index3 < $columns; $index3++) {
                        $x = (((($cellWidth * $index3) & 4294967295) ^ 2147483648) - 2147483648);
                        do { my $ja = $generatedBufferedImageArray->[$index2]; my $ji = $index3; $ja->[$ji] = $bufferedImage->getSubimage((((($x + $widthReduction) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $heightReduction) & 4294967295) ^ 2147483648) - 2147483648), (((($cellWidth - ((((($widthReduction * 2) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648), (((($cellHeight - ((((($heightReduction * 2) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) };
                        if ($increaseWidth != 0 || $increaseHeight != 0) {
                            do { my $ja = $generatedBufferedImageArray->[$index2]; my $ji = $index3; $ja->[$ji] = $imageUtil->createBufferedImageAllowTranslate($generatedBufferedImageArray->[$index2]->[$index3], (((($cellWidth + $increaseWidth) & 4294967295) ^ 2147483648) - 2147483648), (((($cellHeight + $increaseHeight) & 4294967295) ^ 2147483648) - 2147483648), 0, 1) };
                        }
                        $nameEnding = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->appendint($index2)->append($self->{commonSeps}->{UNDERSCORE})->appendint($index3));
                        $visitor->visit($generatedBufferedImageArray->[$index2]->[$index3], $nameEnding, $index);
                    }
                }
                $self->{logUtil}->putF("Processing Rows from Cells", $self, $self->{commonStrings}->{RUN});
                my $imageUnifierProperties = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUnifierProperties'} // java::lang::Object::jload('org::allbinary::media::image::ImageUnifierProperties'))->new();
                $imageUnifierProperties->setRows(("" . (1)));
                $imageUnifierProperties->setColumns(("" . ($columns)));
                my $imageUnifierCell = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUnifierCell'} // java::lang::Object::jload('org::allbinary::media::image::ImageUnifierCell'))->new(("" . ((((($cellWidth - (((((2 * $widthReduction) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648))), ("" . ((((($cellHeight - (((((2 * $heightReduction) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648))));
                $imageUnifierProperties->setImageUnifierCell($imageUnifierCell);
                for (my $index2 = 0; $index2 < $rows; $index2++) {
                    $y = (((($cellHeight * $index2) & 4294967295) ^ 2147483648) - 2147483648);
                    my $tempBufferedImageArray = [(undef) x ($columns)];
                    for (my $index3 = 0; $index3 < $columns; $index3++) {
                        $tempBufferedImageArray->[$index3] = $generatedBufferedImageArray->[$index2]->[$index3];
                        $nameEnding = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->appendint($index2)->append($self->{commonSeps}->{UNDERSCORE})->appendint(1)->append($self->{_ROW}));
                    }
                    my $generatedBufferedImage = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUnifierUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUnifierUtil'))->getInstance()->getImage($tempBufferedImageArray, $imageUnifierProperties);
                    $visitor->visit($generatedBufferedImage, $nameEnding, $index);
                }
            } elsif (($spriteType // "\x{110000}") eq $self->{HORIZONTAL_ANIMATIONS}) {
            } elsif (($spriteType // "\x{110000}") eq $self->{DIRECTIONAL_ANIMATIONS}) {
                my $totalFrames2 = 4;
                my $cellHeight = $bufferedImage->getHeight() / $totalFrames2;
                my $cellWidth = $bufferedImage->getWidth() / $totalAnimations;
                my $columns = $totalAnimations;
                my $rows = $totalFrames2;
                $generatedBufferedImageArray = [map { [(undef) x ($columns)] } 1 .. ($rows)];
                $self->{logUtil}->putF("Processing Individual Cells for each Direction", $self, $self->{commonStrings}->{RUN});
                my $nameEnding = undef;
                my $x = 0;
                my $y = 0;
                for (my $index2 = 0; $index2 < $rows; $index2++) {
                    $y = (((($cellHeight * $index2) & 4294967295) ^ 2147483648) - 2147483648);
                    for (my $index3 = 0; $index3 < $columns; $index3++) {
                        $x = (((($cellWidth * $index3) & 4294967295) ^ 2147483648) - 2147483648);
                        do { my $ja = $generatedBufferedImageArray->[$index2]; my $ji = $index3; $ja->[$ji] = $bufferedImage->getSubimage((((($x + $widthReduction) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $heightReduction) & 4294967295) ^ 2147483648) - 2147483648), (((($cellWidth - ((((($widthReduction * 2) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648), (((($cellHeight - ((((($heightReduction * 2) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) };
                        if ($increaseWidth != 0 || $increaseHeight != 0) {
                            do { my $ja = $generatedBufferedImageArray->[$index2]; my $ji = $index3; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUtil'))->getInstance()->createBufferedImageAllowTranslate($generatedBufferedImageArray->[$index2]->[$index3], (((($cellWidth + $increaseWidth) & 4294967295) ^ 2147483648) - 2147483648), (((($cellHeight + $increaseHeight) & 4294967295) ^ 2147483648) - 2147483648), 0, 1) };
                        }
                        $nameEnding = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{commonStrings}->{DIRECTION_NAME}->[$index2])->append($self->{commonSeps}->{UNDERSCORE})->appendint($index3));
                        $visitor->visit($generatedBufferedImageArray->[$index2]->[$index3], $nameEnding, $index);
                    }
                }
                my $imageUnifierProperties = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUnifierProperties'} // java::lang::Object::jload('org::allbinary::media::image::ImageUnifierProperties'))->new();
                $imageUnifierProperties->setRows(("" . (1)));
                $imageUnifierProperties->setColumns(("" . ($columns)));
                my $imageUnifierCell = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUnifierCell'} // java::lang::Object::jload('org::allbinary::media::image::ImageUnifierCell'))->new(("" . ((((($cellWidth - (((((2 * $widthReduction) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648))) + $increaseWidth, ("" . ((((($cellHeight - (((((2 * $heightReduction) & 4294967295) ^ 2147483648) - 2147483648)) + $increaseHeight) & 4294967295) ^ 2147483648) - 2147483648))));
                $imageUnifierProperties->setImageUnifierCell($imageUnifierCell);
                $self->{logUtil}->putF("Processing Rows from Cells for each Direction", $self, $self->{commonStrings}->{RUN});
                for (my $index2 = 0; $index2 < $rows; $index2++) {
                    $y = (((($cellHeight * $index2) & 4294967295) ^ 2147483648) - 2147483648);
                    my $tempBufferedImageArray = [(undef) x ($columns)];
                    for (my $index3 = 0; $index3 < $columns; $index3++) {
                        $tempBufferedImageArray->[$index3] = $generatedBufferedImageArray->[$index2]->[$index3];
                        $nameEnding = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{commonStrings}->{DIRECTION_NAME}->[$index2])->append($self->{commonSeps}->{UNDERSCORE})->appendint(1)->append($self->{_ROW}));
                    }
                    my $generatedBufferedImage = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUnifierUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUnifierUtil'))->getInstance()->getImage($tempBufferedImageArray, $imageUnifierProperties);
                    $visitor->visit($generatedBufferedImage, $nameEnding, $index);
                }
            }
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::image::ImageUtil ();
# lazy: use org::allbinary::media::image::ImageUnifierProperties ();
# lazy: use org::allbinary::media::image::ImageUnifierCell ();
# lazy: use org::allbinary::media::image::ImageUnifierUtil ();

1;

