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

#ImageCacheOpenGLESJavaLibrary
package org::allbinary::image::opengles::OpenGLImageCache;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::image::ImageCache';


sub _init_fields {
    my ($self) = @_;
    $self->{imageCache} = ($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance();
    $self->{preResourceImageUtil} = ($java::lang::Object::jloaded{'org::allbinary::image::PreResourceImageUtil'} // java::lang::Object::jload('org::allbinary::image::PreResourceImageUtil'))->getInstance();
    $self->{gl} = ($org::allbinary::device::NullGL10::NULL_GL10 // java::lang::Object::jstatic('org::allbinary::device::NullGL10', 'NULL_GL10'));
    $self->{lock} = ($java::lang::Object::jloaded{'org::allbinary::thread::SynchObject'} // java::lang::Object::jload('org::allbinary::thread::SynchObject'))->new();
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{renderer} = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::renderer::AllBinaryRendererBase3'} // java::lang::Object::jload('org::allbinary::graphics::opengles::renderer::AllBinaryRendererBase3'))->new();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub addListener {
    my ($self, $renderer) = @_;
    return $self->SUPER::addListener(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addListener');
        $self->{renderer} = $renderer;
}


# throws Exception
sub update {
    my ($self, $gl) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::update');
        $self->{gl} = $gl;
        {; # synchronized ($self->{lock})
            for (my $index = (((($self->{list}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
                my $openGLESImage = ($self->{list}->{objectArray}->[$index]);
                if (!java::lang::Object::jsame($openGLESImage, ($org::allbinary::image::opengles::OpenGLESImage::NULL_OPENGL_IMAGE // java::lang::Object::jstatic('org::allbinary::image::opengles::OpenGLESImage', 'NULL_OPENGL_IMAGE')))
            ) {
                    $openGLESImage->set($gl);
                }
            }
        }
}


# throws Exception
sub createImage {
    my ($self, $caller, $width, $height) = @_;
    return $self->SUPER::createImage(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::createImage');
        my $textureSize = $width;
        if ($height > $width) {
            $textureSize = $height;
        }
        while ((do { use integer; $textureSize % 4 }) != 0) {
            (++$textureSize > 2147483647 && ($textureSize = -2147483648));
        }
        $width = $textureSize;
        $height = $textureSize;
        my $image2 = $self->{imageCache}->get($caller, $width, $height);
        my $image = $self->{preResourceImageUtil}->encapsulate($image2);
        {; # synchronized ($self->{lock})
            if (!java::lang::Object::jsame($image, ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')))
            ) {
                $self->{list}->add($image);
            }
        }
        return $image;
}


# throws Exception
sub createImageFromInputStream {
    my ($self, $key, $inputStream) = @_;
    return $self->SUPER::createImageFromInputStream(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::createImageFromInputStream');
        my $cachedImage = $self->{imageCache}->getWithKey($key);
        my $image = $self->{preResourceImageUtil}->encapsulate($cachedImage);
        {; # synchronized ($self->{lock})
            if (!java::lang::Object::jsame($image, ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')))
            ) {
                $self->{list}->add($image);
            }
        }
        return $image;
}


sub getGlP {
    my ($self) = @_;
    return $self->SUPER::getGlP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGlP');
        return $self->{gl};
}


sub init {
    my ($self, $image) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::init');
        try {
            {; # synchronized ($self->{lock})
                if ($self->{list}->contains($image)) {
                    die java::lang::Throwable::jnew('java::lang::RuntimeException');
                }
                $self->{list}->add($image);
            }
            $self->{renderer}->add($image);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{INIT}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::io::InputStream ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
use org::allbinary::device::NullGL10 ();
# lazy: use org::allbinary::graphics::opengles::renderer::AllBinaryRendererBase3 ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::image::PreResourceImageUtil ();
# lazy: use org::allbinary::thread::SynchObject ();
use org::allbinary::image::opengles::OpenGLESImage ();

1;

