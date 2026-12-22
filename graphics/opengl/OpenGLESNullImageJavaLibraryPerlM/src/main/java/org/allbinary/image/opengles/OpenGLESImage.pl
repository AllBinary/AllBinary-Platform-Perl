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

#OpenGLESNullImageJavaLibrary
package org::allbinary::image::opengles::OpenGLESImage;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'javax::microedition::lcdui::Image','org::allbinary::image::opengles::OpenGLSurfaceChangedInterface';

tie our $NULL_OPENGL_IMAGE, 'java::lang::LazyStatic', sub { 'org::allbinary::image::opengles::OpenGLESImage'->new(($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')), ($org::allbinary::platform::graphics::PlatformBitmapBaseFactory::NULL_PLATFORM_BITMAP_BASE_FACTORY // java::lang::Object::jstatic('org::allbinary::platform::graphics::PlatformBitmapBaseFactory', 'NULL_PLATFORM_BITMAP_BASE_FACTORY')), ($org::allbinary::platform::opengles::PlatformTextureBaseFactory::NULL_PLATFORM_TEXTURE_BASE_FACTORY // java::lang::Object::jstatic('org::allbinary::platform::opengles::PlatformTextureBaseFactory', 'NULL_PLATFORM_TEXTURE_BASE_FACTORY'))) };
tie our $texture2dList, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new() };
our $TYPE = 4;

sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{textureFactory} = undef unless exists $self->{textureFactory};
    $self->{openGLBitmap} = undef unless exists $self->{openGLBitmap};
    $self->{openGLESImageProperties} = ($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLESImageProperties'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLESImageProperties'))->new();
    $self->{imageProcessor} = ($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLESImageProcessor'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLESImageProcessor'))->getInstance();
    $self->{openGLESImageTranslate} = ($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLESImageTranslate'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLESImageTranslate'))->getInstance();
}


sub new {
    my ($class, $image, $bitmapFactory, $textureFactory) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{openGLBitmap} = $bitmapFactory->createBitmap($image);
        $self->{textureFactory} = $textureFactory;
    return $self;
}


# throws Exception
sub set {
    my ($self, $gl) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


sub initTexture {
    my ($self, $gl) = @_;
    return $self->SUPER::initTexture(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initTexture');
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
        return $org::allbinary::image::opengles::OpenGLESImage::TYPE;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::khronos::opengles::GL ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
# lazy: use org::allbinary::platform::graphics::PlatformBitmapBase ();
use org::allbinary::platform::graphics::PlatformBitmapBaseFactory ();
use org::allbinary::platform::opengles::PlatformTextureBaseFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::image::opengles::OpenGLSurfaceChangedInterface ();
# lazy: use org::allbinary::image::opengles::OpenGLESImageProperties ();
# lazy: use org::allbinary::image::opengles::OpenGLESImageProcessor ();
# lazy: use org::allbinary::image::opengles::OpenGLESImageTranslate ();

1;

