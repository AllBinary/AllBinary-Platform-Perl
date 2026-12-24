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

package org::allbinary::media::image::ImageRotationUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageRotationUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{imageSwtRotationUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageSwtRotationUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageSwtRotationUtil'))->getInstance();
    $self->{features} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageRotationUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub rotateImage {
    my ($self, $originalImage, $image, $totalAngle) = @_;
        my $originalImage2 = $originalImage;
        if ($self->{features}->isFeature(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL})) {
            if ($image->getType() >= ($org::allbinary::image::opengles::OpenGLESImage::TYPE // java::lang::Object::jstatic('org::allbinary::image::opengles::OpenGLESImage', 'TYPE'))) {
                my $openGLESImage = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->getOpenGLESImage($image);
                $openGLESImage->{openGLESImageProperties}->{angle} = $totalAngle;
                return;
            } else {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("OpenGL but image is: " . ($image // 'null') . " type: " . $image->getType(), $self, "rotateImage");
            }
        }
        my $originalSwtImage = ($originalImage2->getImage());
        my $gc = undef;
        my $copySwtImage = undef;
        if ($image->isMutable()) {
            my $swtImage = $image;
            $copySwtImage = $swtImage->getImage();
            $gc = $swtImage->getGc();
            $self->{imageSwtRotationUtil}->rotateImage($originalSwtImage, $copySwtImage, $gc, $totalAngle);
        } else {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("No rotation for: " . (java::lang::Object::jstring($image) // 'null'), $self, "rotateImage");
        }
}


# throws Exception
sub createRotatedImage {
    my ($self, $originalImage, $rotationInDegrees) = @_;
        return $originalImage;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
use org::allbinary::image::opengles::OpenGLESImage ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::eclipse::swt::graphics::GC ();
# lazy: use org::microemu::device::swt::SwtImmutableImage ();
# lazy: use org::microemu::device::swt::SwtMutableImage ();
# lazy: use org::allbinary::media::image::ImageSwtRotationUtil ();
# lazy: use org::allbinary::media::image::SwtOpenGLESImageBridge ();

1;

