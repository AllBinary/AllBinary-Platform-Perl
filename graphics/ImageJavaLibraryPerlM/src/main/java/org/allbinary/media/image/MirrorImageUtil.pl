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

package org::allbinary::media::image::MirrorImageUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::MirrorImageUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{imageUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::MirrorImageUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getImage {
    my ($self, $bufferedImage, $verticle, $horizontal) = @_;
        $self->{logUtil}->putF("Starting", $self, "getImage");
        my $newBufferedImage = $self->{imageUtil}->create($bufferedImage->getWidth(undef), $bufferedImage->getHeight(undef));
        my $g = $newBufferedImage->createGraphics();
        if ($verticle) {
            my $tx = 'java::awt::geom::AffineTransform'->getScaleInstance(1, -1);
            $tx->translate(0, -$bufferedImage->getHeight(undef));
            my $op = 'java::awt::image::AffineTransformOp'->new($tx, ($java::awt::image::AffineTransformOp::TYPE_NEAREST_NEIGHBOR // java::lang::Object::jstatic('java::awt::image::AffineTransformOp', 'TYPE_NEAREST_NEIGHBOR')));
            $bufferedImage = $op->filter($bufferedImage, undef);
        }
        if ($horizontal) {
            my $tx = 'java::awt::geom::AffineTransform'->getScaleInstance(-1, 1);
            $tx->translate(-$bufferedImage->getWidth(undef), 0);
            my $op = 'java::awt::image::AffineTransformOp'->new($tx, ($java::awt::image::AffineTransformOp::TYPE_NEAREST_NEIGHBOR // java::lang::Object::jstatic('java::awt::image::AffineTransformOp', 'TYPE_NEAREST_NEIGHBOR')));
            $bufferedImage = $op->filter($bufferedImage, undef);
        }
        $g->drawImage($bufferedImage, 0, 0, $bufferedImage->getWidth(undef), $bufferedImage->getHeight(undef), undef);
        $g->dispose();
        return $newBufferedImage;
}


sub getImages {
    my ($self, $bufferedImage, $verticle, $horizontal) = @_;
        my $width = $bufferedImage->getWidth();
        my $height = $bufferedImage->getHeight();
        my $cellHeight = $height;
        my $cellWidth = $height;
        my $numberOfFramesPerOrientation = ((((int($width / $cellWidth)) & 4294967295) ^ 2147483648) - 2147483648);
        my $numberOfFrames = $numberOfFramesPerOrientation;
        if ($verticle) {
            $numberOfFrames = (((($numberOfFrames * (2)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        if ($horizontal) {
            $numberOfFrames = (((($numberOfFrames * (2)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        $self->{logUtil}->putF("numberOfFramesPerOrientation: " . $numberOfFramesPerOrientation . " numberOfFrames: " . $numberOfFrames, $self, "getImages");
        my $bufferedImageArray = [(undef) x ($numberOfFrames)];
        my $y = 0;
        for (my $index = 0; $index < $numberOfFramesPerOrientation; $index++) {
            my $x = (((($index * $cellWidth) & 4294967295) ^ 2147483648) - 2147483648);
            $bufferedImageArray->[$index] = $bufferedImage->getSubimage($x, $y, $cellWidth, $cellHeight);
        }
        for (my $index = 0; $index < $numberOfFramesPerOrientation; $index++) {
            $bufferedImageArray->[$index + $numberOfFramesPerOrientation] = $self->getImage($bufferedImageArray->[$index], $verticle, $horizontal);
        }
        return $bufferedImageArray;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::awt::Graphics2D ();
# use java::awt::geom::AffineTransform ();
# use java::awt::image::AffineTransformOp ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::media::image::ImageUtil ();

1;

