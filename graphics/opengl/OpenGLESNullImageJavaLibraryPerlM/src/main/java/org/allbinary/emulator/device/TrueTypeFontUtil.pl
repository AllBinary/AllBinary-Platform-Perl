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

package org::allbinary::emulator::device::TrueTypeFontUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::emulator::device::TrueTypeFontUtilBase';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::emulator::device::TrueTypeFontUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{fontImage} = ($org::allbinary::image::opengles::OpenGLESImage::NULL_OPENGL_IMAGE // java::lang::Object::jstatic('org::allbinary::image::opengles::OpenGLESImage', 'NULL_OPENGL_IMAGE'));
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::emulator::device::TrueTypeFontUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(1);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getAsTextureSize {
    my ($self, $textureSize) = @_;
    return $self->SUPER::getAsTextureSize(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getAsTextureSize');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getCellSize {
    my ($self, $cellSize) = @_;
    return $self->SUPER::getCellSize(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getCellSize');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getFontBitmap {
    my ($self, $filename, $fontSize, $cellSize, $basicColor) = @_;
    return $self->SUPER::getFontBitmap(@_[1..$#_]) if (@_ != 5 || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::getFontBitmap');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub saveFontAtlasAsFile {
    my ($self) = @_;
    return $self->SUPER::saveFontAtlasAsFile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::saveFontAtlasAsFile');
}


sub getFontBitmapGL {
    my ($self, $gl, $filename, $cellSize, $basicColor) = @_;
    return $self->SUPER::getFontBitmapGL(@_[1..$#_]) if (@_ != 5 || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::getFontBitmapGL');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getFontWidths {
    my ($self, $filename, $fontSize) = @_;
    return $self->SUPER::getFontWidths(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getFontWidths');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::image::opengles::OpenGLESImage ();
use org::allbinary::emulator::device::TrueTypeFontUtilBase ();

1;

