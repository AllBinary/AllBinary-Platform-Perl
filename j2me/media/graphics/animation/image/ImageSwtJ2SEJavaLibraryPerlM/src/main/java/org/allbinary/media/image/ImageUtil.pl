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

package org::allbinary::media::image::ImageUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{IIOIMAGE_POOL_NAME} = "IIOIMAGE_POOL_NAME";
    $self->{CREATE_BUFFERED_IMAGE} = "createBufferedImage";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}


sub create {
    my ($self, $width, $height) = @_;
        my $display = ($org::microemu::app::BareMain::shell // java::lang::Object::jstatic('org::microemu::app::BareMain', 'shell'))->getDisplay();
        return ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::Image'} // java::lang::Object::jload('org::eclipse::swt::graphics::Image'))->new($display, $width, $height);
}


# throws Exception
sub createBufferedImage {
    my ($self, $bufferedImageArray, $percent, $scale) = @_;
        my $size = scalar(@{$bufferedImageArray});
        my $scaledBufferedImageArray = [(undef) x ($size)];
        my $bufferedImage = undef;
        my $imageData = undef;
        for (my $index = 0; $index < $size; $index++) {
            $bufferedImage = $bufferedImageArray->[$index];
            $imageData = $bufferedImage->getImageData();
            my $newWidth = (int((((($imageData->{width} * $percent) & 4294967295) ^ 2147483648) - 2147483648) / 100));
            my $newHeight = (int((((($imageData->{height} * $percent) & 4294967295) ^ 2147483648) - 2147483648) / 100));
            $scaledBufferedImageArray->[$index] = $self->createBufferedImage5($bufferedImage, $newWidth, $newHeight, $scale);
        }
        return $scaledBufferedImageArray;
}


# throws Exception
sub createBufferedImage2 {
    my ($self, $bufferedImageArray, $percent, $scale) = @_;
        my $size = scalar(@{$bufferedImageArray});
        my $scaledBufferedImageArray = [(undef) x ($size)];
        my $bufferedImage = undef;
        my $imageData = undef;
        for (my $index = 0; $index < $size; $index++) {
            $bufferedImage = $bufferedImageArray->[$index];
            $imageData = $bufferedImage->getImageData();
            my $newWidth = java::lang::Object::jd2i(($imageData->{width} * $percent));
            my $newHeight = java::lang::Object::jd2i(($imageData->{height} * $percent));
            $scaledBufferedImageArray->[$index] = $self->createBufferedImage5($bufferedImage, $newWidth, $newHeight, $scale);
        }
        return $scaledBufferedImageArray;
}


# throws Exception
sub createBufferedImage3 {
    my ($self, $bufferedImageArray, $width, $height, $scale) = @_;
        my $size = scalar(@{$bufferedImageArray});
        my $scaledBufferedImageArray = [(undef) x ($size)];
        for (my $index = 0; $index < $size; $index++) {
            $scaledBufferedImageArray->[$index] = $self->createBufferedImage5($bufferedImageArray->[$index], $width, $height, $scale);
        }
        return $scaledBufferedImageArray;
}


# throws Exception
sub createBufferedImage4 {
    my ($self, $bufferedImage, $newWidth, $newHeight) = @_;
        return $self->createBufferedImage5($bufferedImage, $newWidth, $newHeight, 1);
}


# throws Exception
sub createBufferedImage5 {
    my ($self, $bufferedImage, $newWidth, $newHeight, $scale) = @_;
        return $self->createBufferedImage6($bufferedImage, $newWidth, $newHeight, $scale, 0);
}


# throws Exception
sub createBufferedImage6 {
    my ($self, $bufferedImage, $newWidth, $newHeight, $scale, $allowTranslate) = @_;
        my $imageData = $bufferedImage->getImageData();
        my $width = $imageData->{width};
        my $height = $imageData->{height};
        my $d_newWidth = $newWidth;
        my $d_newHeight = $newHeight;
        my $widthRatio = do { my $jl = $d_newWidth; my $jr = $width; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $heightRatio = do { my $jl = $d_newHeight; my $jr = $height; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $ratioX = 1.0;
        my $ratioY = 1.0;
        if ($scale) {
            $ratioX = $widthRatio;
            $ratioY = $heightRatio;
        }
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->appendfloat($width)->append($self->{commonSeps}->{FORWARD_SLASH})->appendfloat($height)->append($self->{commonSeps}->{COLON})->appendint($newWidth)->append($self->{commonSeps}->{FORWARD_SLASH})->appendint($newHeight)->append($self->{commonSeps}->{COLON})->appendfloat($widthRatio)->append($self->{commonSeps}->{FORWARD_SLASH})->appendfloat($heightRatio)), $self, $self->{CREATE_BUFFERED_IMAGE});
        my $dx = 0.0;
        my $dy = 0.0;
        if (!($scale) && $allowTranslate) {
            $dx = ($newWidth - $width) / 2.0;
            $dy = ($newHeight - $height) / 2.0;
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Translate dx: ")->appendfloat($dx)->append(" dy: ")->appendfloat($dy)), $self, $self->{CREATE_BUFFERED_IMAGE});
        }
        my $newBufferedImage = ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::Image'} // java::lang::Object::jload('org::eclipse::swt::graphics::Image'))->new(($org::microemu::app::BareMain::shell // java::lang::Object::jstatic('org::microemu::app::BareMain', 'shell'))->getDisplay(), $newWidth, $newHeight);
        my $gc = ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::GC'} // java::lang::Object::jload('org::eclipse::swt::graphics::GC'))->new($newBufferedImage);
        my $affineTransform = ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::Transform'} // java::lang::Object::jload('org::eclipse::swt::graphics::Transform'))->new($gc->getDevice());
        $affineTransform->scale($ratioX, $ratioY);
        $affineTransform->translate($dx, $dy);
        $gc->setTransform($affineTransform);
        $gc->setAntialias(($org::eclipse::swt::SWT::ON // java::lang::Object::jstatic('org::eclipse::swt::SWT', 'ON')));
        $gc->setInterpolation(($org::eclipse::swt::SWT::HIGH // java::lang::Object::jstatic('org::eclipse::swt::SWT', 'HIGH')));
        $gc->drawImage($bufferedImage, 0, 0, $bufferedImage->getBounds()->{width}, $bufferedImage->getBounds()->{height}, 0, 0, $newWidth, $newHeight);
        $gc->dispose();
        return $newBufferedImage;
}


sub drawTransformedImage {
    my ($self, $image, $parent, $dx, $dy, $width, $height) = @_;
        my $imageCanvas = ($java::lang::Object::jloaded{'org::eclipse::swt::widgets::Canvas'} // java::lang::Object::jload('org::eclipse::swt::widgets::Canvas'))->new($parent, ($org::eclipse::swt::SWT::NONE // java::lang::Object::jstatic('org::eclipse::swt::SWT', 'NONE')));
        $imageCanvas->addPaintListener(do {
            package org::allbinary::media::image::ImageUtil::AnonymousN70717 { our @ISA = ('org::eclipse::swt::events::PaintListener', 'java::lang::Object');
            

            sub paintControl {
                my ($self, $event) = @_;
                my $gc = $event->{gc};
                my $affineTransform = ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::Transform'} // java::lang::Object::jload('org::eclipse::swt::graphics::Transform'))->new($gc->getDevice());
                $affineTransform->translate($self->{jcaptures}->{dx}, $self->{jcaptures}->{dy});
                $gc->setAntialias(($org::eclipse::swt::SWT::ON // java::lang::Object::jstatic('org::eclipse::swt::SWT', 'ON')));
                $gc->setInterpolation(($org::eclipse::swt::SWT::HIGH // java::lang::Object::jstatic('org::eclipse::swt::SWT', 'HIGH')));
                $gc->drawImage($self->{jcaptures}->{image}, 0, 0, $self->{jcaptures}->{image}->getBounds()->{width}, $self->{jcaptures}->{image}->getBounds()->{height}, 0, 0, $self->{jcaptures}->{width}, $self->{jcaptures}->{height});
            }
            }
            my $anonymous = 'org::allbinary::media::image::ImageUtil::AnonymousN70717'->can('new') ? 'org::allbinary::media::image::ImageUtil::AnonymousN70717'->new() : bless({}, 'org::allbinary::media::image::ImageUtil::AnonymousN70717'); $anonymous->{jcaptures}->{image} = $image; $anonymous->{jcaptures}->{dx} = $dx; $anonymous->{jcaptures}->{dy} = $dy; $anonymous->{jcaptures}->{width} = $width; $anonymous->{jcaptures}->{height} = $height; $anonymous
        });
        return $imageCanvas;
}


sub toString {
    my ($self, $bufferedImage) = @_;
        my $commonLabels = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $imageData = $bufferedImage->getImageData();
        $stringBuffer->append(" org.eclipse.swt.graphics.Image: ");
        $stringBuffer->append($commonLabels->{WIDTH_LABEL});
        $stringBuffer->appendint($imageData->{width});
        $stringBuffer->append($commonLabels->{HEIGHT_LABEL});
        $stringBuffer->appendint($imageData->{height});
        $stringBuffer->append(" Type: ");
        $stringBuffer->appendint($imageData->{type});
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
BEGIN { require org::eclipse::swt::SWT if grep { !ref($_) && -f "$_/org/eclipse/swt/SWT.pm" } @INC; }
# lazy: use org::eclipse::swt::widgets::Canvas ();
# lazy: use org::eclipse::swt::widgets::Composite ();
# lazy: use org::eclipse::swt::graphics::GC ();
# lazy: use org::eclipse::swt::graphics::ImageData ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::eclipse::swt::events::PaintEvent ();
BEGIN { require org::eclipse::swt::events::PaintListener if grep { !ref($_) && -f "$_/org/eclipse/swt/events/PaintListener.pm" } @INC; }
# lazy: use org::eclipse::swt::graphics::Transform ();
# lazy: use org::eclipse::swt::widgets::Display ();
use org::microemu::app::BareMain ();
# lazy: use org::eclipse::swt::graphics::Image ();

1;

