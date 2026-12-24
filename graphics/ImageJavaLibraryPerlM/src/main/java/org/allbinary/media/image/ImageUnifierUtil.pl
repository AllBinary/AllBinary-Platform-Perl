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

package org::allbinary::media::image::ImageUnifierUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageUnifierUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{imageUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageUnifierUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getDefaultConfiguration {
    my ($self) = @_;
        my $ge = 'java::awt::GraphicsEnvironment'->getLocalGraphicsEnvironment();
        my $gd = $ge->getDefaultScreenDevice();
        return $gd->getDefaultConfiguration();
}


sub getImage {
    my ($self, $bufferedImageArray, $imageUnifierProperties) = @_;
        my $newBufferedImage = $self->{imageUtil}->create($imageUnifierProperties->getWidth(), $imageUnifierProperties->getHeight());
        my $commonLabels = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance();
        $self->{logUtil}->putF("Setting Image - " . ($commonLabels->{WIDTH_LABEL} // 'null') . ($newBufferedImage->getWidth() // 'null') . ($commonLabels->{HEIGHT_LABEL} // 'null') . ($newBufferedImage->getHeight() // 'null'), $self, "getImage");
        my $g = $newBufferedImage->createGraphics();
        my $columnIndex = 0;
        my $rowIndex = 0;
        for (my $index = 0; $index < scalar(@{$bufferedImageArray}); $index++) {
            my $x = ((((int($imageUnifierProperties->getImageUnifierCell()->getWidth() // java::lang::Object::jnpe()) * ($columnIndex++ + 0 * ($columnIndex > 2147483647 && ($columnIndex = -2147483648)))) & 4294967295) ^ 2147483648) - 2147483648);
            my $y = ((((int($imageUnifierProperties->getImageUnifierCell()->getHeight() // java::lang::Object::jnpe()) * $rowIndex) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{logUtil}->putF("Adding Image: " . $index . " x: " . $x . " y: " . $y, $self, "getImage");
            $g->drawImage(do { my $jc = $bufferedImageArray->[$index]; $jc }, $x, $y, int($imageUnifierProperties->getImageUnifierCell()->getWidth() // java::lang::Object::jnpe()), int($imageUnifierProperties->getImageUnifierCell()->getHeight() // java::lang::Object::jnpe()), undef);
            my $totalColumnsMinusOne = (((((int($imageUnifierProperties->getColumns() // java::lang::Object::jnpe()) - 1) & 4294967295) ^ 2147483648) - 2147483648));
            if ($columnIndex > $totalColumnsMinusOne) {
                (++$rowIndex > 2147483647 && ($rowIndex = -2147483648));
                $columnIndex = 0;
            }
        }
        $g->dispose();
        return $newBufferedImage;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::awt::GraphicsEnvironment ();
# use java::awt::GraphicsDevice ();
# use java::awt::GraphicsConfiguration ();
# use java::awt::Graphics2D ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::media::image::ImageUtil ();

1;

