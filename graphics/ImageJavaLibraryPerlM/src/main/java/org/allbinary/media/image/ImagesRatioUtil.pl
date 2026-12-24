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

package org::allbinary::media::image::ImagesRatioUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImagesRatioUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{imageUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImagesRatioUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub isEqual {
    my ($self, $bufferedImageArray, $totalImages) = @_;
        my $end = $totalImages;
        if (scalar(@{$bufferedImageArray}) < $totalImages) {
            $end = scalar(@{$bufferedImageArray});
        }
        my $ratio = ($bufferedImageArray->[0]->getWidth() / $bufferedImageArray->[0]->getHeight());
        for (my $index = 1; $index < $end; $index++) {
            if ($ratio != ($bufferedImageArray->[$index]->getWidth() / $bufferedImageArray->[$index]->getHeight())) {
                return 0;
            }
        }
        return 1;
}


sub getAverage {
    my ($self, $bufferedImageArray, $totalImages) = @_;
        my $ratio = 0.0;
        my $end = $totalImages;
        if (scalar(@{$bufferedImageArray}) < $totalImages) {
            $end = scalar(@{$bufferedImageArray});
        }
        for (my $index = 0; $index < $end; $index++) {
            $ratio += ($bufferedImageArray->[$index]->getWidth() / $bufferedImageArray->[$index]->getHeight());
        }
        return (do { my $jl = $ratio; my $jr = $end; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
}


# throws Exception
sub fudge_j2 {
    my ($self, $bufferedImage, $ratio) = @_;
        my $imageRatio = ($bufferedImage->getWidth() / $bufferedImage->getHeight());
        my $point = 'java::awt::Point'->new();
        my $newHeight = $bufferedImage->getHeight();
        my $newWidth = $bufferedImage->getWidth();
        if ($ratio > $imageRatio) {
            $newWidth = java::lang::Object::jd2i(($bufferedImage->getHeight() * $ratio));
            $point->{x} = ($newWidth - $bufferedImage->getWidth()) / 2;
        } else {
            $newHeight = java::lang::Object::jd2i((do { my $jl = $bufferedImage->getWidth(); my $jr = $ratio; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
            $point->{y} = ($newHeight - $bufferedImage->getHeight()) / 2;
        }
        my $commonLabels = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance();
        $self->{logUtil}->putF(($commonLabels->{WIDTH_LABEL} // 'null') . ($bufferedImage->getWidth() // 'null') . " newWidth: " . $newWidth . ($commonLabels->{HEIGHT_LABEL} // 'null') . ($bufferedImage->getHeight() // 'null') . " newHeight: " . $newHeight . " needed ratio: " . java::lang::Object::jdouble_text((do { my $jl = $newWidth; my $jr = $newHeight; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })), $self, "fudge");
        my $newBufferedImage = $self->{imageUtil}->create($newWidth, $newHeight);
        my $g = $newBufferedImage->createGraphics();
        if ($point->{x} > 0) {
            my $firstColumnBufferedImage = $bufferedImage->getSubimage(0, 0, 1, $bufferedImage->getHeight());
            my $lastColumnBufferedImage = $bufferedImage->getSubimage($bufferedImage->getWidth() - 1, 0, 1, $bufferedImage->getHeight());
            $self->{logUtil}->putF("Draw some columns to fill in gap", $self, "fudge");
            for (my $index = 0; $index < $point->{x}; $index++) {
                $g->drawImage($firstColumnBufferedImage, $index, 0, undef);
                $g->drawImage($lastColumnBufferedImage, (((($newWidth - $index) & 4294967295) ^ 2147483648) - 2147483648), 0, undef);
            }
        }
        if ($point->{y} > 0) {
            my $firstRowBufferedImage = $bufferedImage->getSubimage(0, 0, $bufferedImage->getWidth(), 1);
            my $lastRowBufferedImage = $bufferedImage->getSubimage(0, $bufferedImage->getHeight() - 1, $bufferedImage->getWidth(), 1);
            $self->{logUtil}->putF("Draw some rows to fill in gap", $self, "fudge");
            for (my $index = 0; $index < $point->{y}; $index++) {
                $g->drawImage($firstRowBufferedImage, 0, $index, undef);
                $g->drawImage($lastRowBufferedImage, 0, (((($newHeight - $index) & 4294967295) ^ 2147483648) - 2147483648), undef);
            }
        }
        $g->drawImage($bufferedImage, $point->{x}, $point->{y}, $bufferedImage->getWidth(), $bufferedImage->getHeight(), undef);
        return $newBufferedImage;
}


# throws Exception
sub fudge_j3 {
    my ($self, $bufferedImageArray, $totalImages, $ratio) = @_;
        my $end = $totalImages;
        if (scalar(@{$bufferedImageArray}) < $totalImages) {
            $end = scalar(@{$bufferedImageArray});
        }
        my $fudgedBufferedImageArray = [(undef) x ($end)];
        for (my $index = 0; $index < $end; $index++) {
            $fudgedBufferedImageArray->[$index] = $self->fudge($bufferedImageArray->[$index], $ratio);
        }
        return $fudgedBufferedImageArray;
}

sub fudge {
    my ($invocant, @arguments) = @_;
    return fudge_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return fudge_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method fudge takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::awt::Point ();
# use java::awt::Graphics2D ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::media::image::ImageUtil ();

1;

