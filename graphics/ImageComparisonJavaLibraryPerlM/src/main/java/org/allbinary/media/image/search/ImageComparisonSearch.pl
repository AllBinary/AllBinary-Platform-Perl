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

package org::allbinary::media::image::search::ImageComparisonSearch;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{isSameHeight} = 0 unless exists $self->{isSameHeight};
    $self->{isSameWidth} = 0 unless exists $self->{isSameWidth};
    $self->{pixelsThatMatch} = 0 unless exists $self->{pixelsThatMatch};
    $self->{pixelsIgnored} = 0 unless exists $self->{pixelsIgnored};
    $self->{imageHeight} = 0 unless exists $self->{imageHeight};
    $self->{imageWidth} = 0 unless exists $self->{imageWidth};
    $self->{tolerance} = 0 unless exists $self->{tolerance};
    $self->{nonMatchingPixelVector} = undef unless exists $self->{nonMatchingPixelVector};
    $self->{bufferedImages} = undef unless exists $self->{bufferedImages};
    $self->{matchingPercent} = -1;
}


sub new {
    my ($class, $bufferedImage, $bufferedImage2, $tolerance) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{nonMatchingPixelVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->setBufferedImages([(undef) x (2)]);
        $self->getBufferedImages()->[0] = $bufferedImage;
        $self->getBufferedImages()->[1] = $bufferedImage2;
        $self->{imageHeight} = $bufferedImage->getHeight();
        $self->{imageWidth} = $bufferedImage->getWidth();
        if (!java::lang::Object::jsame($bufferedImage->getHeight(), $bufferedImage2->getHeight())
            ) {
            $self->{isSameHeight} = 0;
            if ((0 + $self->{imageHeight}) > $bufferedImage2->getHeight()) {
                $self->{imageHeight} = $bufferedImage2->getHeight();
            }
        } else {
            $self->{isSameHeight} = 1;
        }
        if (!java::lang::Object::jsame($bufferedImage->getWidth(), $bufferedImage2->getWidth())
            ) {
            $self->{isSameWidth} = 0;
            if ((0 + $self->{imageWidth}) > $bufferedImage2->getWidth()) {
                $self->{imageWidth} = $bufferedImage2->getWidth();
            }
        } else {
            $self->{isSameWidth} = 1;
        }
        if (!($self->{isSameWidth}) || !($self->{isSameHeight})) {
            my $imageUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUtil'))->getInstance();
            $self->{logUtil}->putF("Images were not the same size? Most likely a resolution change.", $self, $self->{commonStrings}->{CONSTRUCTOR});
            $self->{logUtil}->putF("1: " . ($imageUtil->toString($bufferedImage) // 'null'), $self, $self->{commonStrings}->{CONSTRUCTOR});
            $self->{logUtil}->putF("2: " . ($imageUtil->toString($bufferedImage2) // 'null'), $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
    return $self;
}


sub getMatchingPercent {
    my ($self) = @_;
        if ($self->{matchingPercent} == -1) {
            $self->{matchingPercent} = do { my $jl = $self->{pixelsThatMatch}; my $jr = ((((($self->{imageWidth} * $self->{imageHeight}) & 4294967295) ^ 2147483648) - 2147483648)); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        }
        return $self->{matchingPercent};
}


sub add {
    my ($self, $pixel) = @_;
        $self->{nonMatchingPixelVector}->add($pixel);
}


sub getNonMatchingPixelVector {
    my ($self) = @_;
        return $self->{nonMatchingPixelVector};
}


sub toString {
    my ($self) = @_;
        return "ImageComparisonInfo: " . " Number Of Matching Pixels: " . (0 + $self->{pixelsThatMatch}) . "\nNumber Of Non-Matching Pixels: " . $self->getNonMatchingPixelVector()->size() . "\nNumber Of Pixels Ignored: " . (0 + $self->{pixelsIgnored}) . "\nMatching Percentage: " . java::lang::Object::jfloat_text($self->getMatchingPercent());
}


sub getBufferedImages {
    my ($self) = @_;
        return $self->{bufferedImages};
}


sub setBufferedImages {
    my ($self, $bufferedImages) = @_;
        $self->{bufferedImages} = $bufferedImages;
}


sub getTolerance {
    my ($self) = @_;
        return $self->{tolerance};
}


sub setTolerance {
    my ($self, $tolerance) = @_;
        $self->{tolerance} = $tolerance;
}

use java::lang::Object ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::media::image::ImageUtil ();
# lazy: use org::allbinary::media::image::comparison::pixel::PixelDelta ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

