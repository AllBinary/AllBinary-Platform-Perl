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

#OpenGLESSWTJOGLImageJavaLibrary
package org::allbinary::image::opengles::OpenGLESImage;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'javax::microedition::lcdui::Image','org::allbinary::image::opengles::OpenGLSurfaceChangedInterface';

tie our $NULL_OPENGL_IMAGE, 'java::lang::LazyStatic', sub { 'org::allbinary::image::opengles::OpenGLESImage'->new(($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')), ($org::allbinary::platform::graphics::PlatformBitmapBaseFactory::NULL_PLATFORM_BITMAP_BASE_FACTORY // java::lang::Object::jstatic('org::allbinary::platform::graphics::PlatformBitmapBaseFactory', 'NULL_PLATFORM_BITMAP_BASE_FACTORY')), ($org::allbinary::platform::opengles::PlatformTextureBaseFactory::NULL_PLATFORM_TEXTURE_BASE_FACTORY // java::lang::Object::jstatic('org::allbinary::platform::opengles::PlatformTextureBaseFactory', 'NULL_PLATFORM_TEXTURE_BASE_FACTORY'))) };
tie our $texture2dList, 'java::lang::LazyStatic', sub { 'org::allbinary::util::BasicArrayListD'->new() };
our $TYPE = 4;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{commonStrings} = 'org::allbinary::string::CommonStrings'->getInstance();
    $self->{textureFactory} = undef unless exists $self->{textureFactory};
    $self->{openGLBitmap} = undef unless exists $self->{openGLBitmap};
    $self->{imageProcessor} = 'org::allbinary::image::opengles::OpenGLESImageProcessor'->getInstance();
    $self->{openGLESImageTranslate} = 'org::allbinary::image::opengles::OpenGLESImageTranslate'->getInstance();
    $self->{openGLESImageProperties} = 'org::allbinary::image::opengles::OpenGLESImageProperties'->new();
}


sub new {
    my ($class, $image, $bitmapFactory, $textureFactory) = @_;
    my $self = $class->SUPER::new($image->getName(), ($javax::microedition::lcdui::PostLoadImageProcessor::NULL_POST_LOAD_IMAGE_PROCESSOR // java::lang::Object::jstatic('javax::microedition::lcdui::PostLoadImageProcessor', 'NULL_POST_LOAD_IMAGE_PROCESSOR')));
    _init_fields($self);
        # super(...) made $self above
        $self->{openGLBitmap} = $bitmapFactory->createBitmap($image);
        $self->{textureFactory} = $textureFactory;
        'org::allbinary::image::opengles::OpenGLImageCacheFactory'->getInstance()->init($self);
        $self->{platformImage} = 'javax::microedition::lcdui::OpenGLESPostLoadPlatformImage'->getInstance();
    return $self;
}


sub getHeight {
    my ($self) = @_;
    return $self->SUPER::getHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHeight');
        return unpack('l', pack('L', (int(($self->{openGLBitmap}->getHeight() * $self->{openGLESImageProperties}->{scaleY2}))) & 0xffffffff));
}


sub getWidth {
    my ($self) = @_;
    return $self->SUPER::getWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWidth');
        return unpack('l', pack('L', (int(($self->{openGLBitmap}->getWidth() * $self->{openGLESImageProperties}->{scaleX2}))) & 0xffffffff));
}


# throws Exception
sub set {
    my ($self, $gl) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
        die ($self->{commonStrings}->{NOT_IMPLEMENTED});
}


sub initTexture {
    my ($self, $gl) = @_;
    return $self->SUPER::initTexture(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initTexture');
        if (!($org::allbinary::image::opengles::OpenGLESImage::texture2dList->contains($self))) {
            $org::allbinary::image::opengles::OpenGLESImage::texture2dList->add($self);
            my $textures = [(0) x (1)];
            $gl->glEnable(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_2D // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_2D')));
            if ($self->{openGLESImageProperties}->{textureID} != -1) {
                $textures->[0] = $self->{openGLESImageProperties}->{textureID};
                $gl->glDeleteTextures(1, $textures, 0);
            }
            $gl->glGenTextures(1, $textures, 0);
            $self->{openGLESImageProperties}->{textureID} = $textures->[0];
            $gl->glBindTexture(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_2D // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_2D')), $self->{openGLESImageProperties}->{textureID});
            $gl->glTexParameterf(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_2D // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_2D')), ($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_MIN_FILTER // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_MIN_FILTER')), ($javax::microedition::khronos::opengles::GL10::GL_NEAREST // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_NEAREST')));
            $gl->glTexParameterf(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_2D // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_2D')), ($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_WRAP_S // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_WRAP_S')), ($javax::microedition::khronos::opengles::GL10::GL_CLAMP_TO_EDGE // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_CLAMP_TO_EDGE')));
            $gl->glTexParameterf(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_2D // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_2D')), ($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_WRAP_T // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_WRAP_T')), ($javax::microedition::khronos::opengles::GL10::GL_CLAMP_TO_EDGE // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_CLAMP_TO_EDGE')));
            return 1;
        }
        return 0;
}


sub drawRegion {
    my ($self, $gl, $viewHeight, $x_src, $y_src, $width, $height, $x, $y, $z) = @_;
    return $self->SUPER::drawRegion(@_[1..$#_]) if (@_ != 10) && __PACKAGE__->can('SUPER::drawRegion');
}


sub draw {
    my ($self, $gl, $x, $y, $z) = @_;
    return $self->SUPER::draw(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::draw');
}


sub getType {
    my ($self) = @_;
    return $self->SUPER::getType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getType');
        return unpack('l', pack('L', ($org::allbinary::image::opengles::OpenGLESImage::TYPE) & 0xffffffff));
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $graphicsStrings = 'org::allbinary::graphics::GraphicsStrings'->getInstance();
        return java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append($self->getName())->append(java::lang::Object::jstring($self))->append($graphicsStrings->{OPACITY})->appendfloat($self->{openGLESImageProperties}->{alphaf}));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::khronos::opengles::GL ();
use javax::microedition::khronos::opengles::GL10 ();
use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
use javax::microedition::lcdui::OpenGLESPostLoadPlatformImage ();
use javax::microedition::lcdui::PostLoadImageProcessor ();
use org::allbinary::graphics::GraphicsStrings ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::platform::graphics::PlatformBitmapBase ();
use org::allbinary::platform::graphics::PlatformBitmapBaseFactory ();
use org::allbinary::platform::opengles::PlatformTextureBaseFactory ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::image::opengles::OpenGLSurfaceChangedInterface ();
use org::allbinary::image::opengles::OpenGLESImageProcessor ();
use org::allbinary::image::opengles::OpenGLESImageTranslate ();
use org::allbinary::image::opengles::OpenGLESImageProperties ();
use org::allbinary::image::opengles::OpenGLImageCacheFactory ();

1;

