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

#This is not actually VBO impl
package org::allbinary::image::opengles::OpenGLESGL11VBOImage;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::image::opengles::OpenGLESImage';


sub _init_fields {
    my ($self) = @_;
    $self->{glUtil} = ($java::lang::Object::jloaded{'org::allbinary::opengles::GLUtil'} // java::lang::Object::jload('org::allbinary::opengles::GLUtil'))->getInstance();
    $self->{textureVertexFloatBuffer} = 'java::nio::ByteBuffer'->allocateDirect(((((((((4 * 4) & 4294967295) ^ 2147483648) - 2147483648) * 2) & 4294967295) ^ 2147483648) - 2147483648))->order('java::nio::ByteOrder'->nativeOrder())->asFloatBuffer();
    $self->{regionRectangleFloatArray} = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
    $self->{regionRectangleVertexFloatBuffer} = 'java::nio::ByteBuffer'->allocateDirect(((((((((4 * 4) & 4294967295) ^ 2147483648) - 2147483648) * 3) & 4294967295) ^ 2147483648) - 2147483648))->order('java::nio::ByteOrder'->nativeOrder())->asFloatBuffer();
    $self->{regionTextureRectangleFloatArray} = [(0.0) x (8)];
    $self->{regionTextureVertexFloatBuffer} = 'java::nio::ByteBuffer'->allocateDirect(((((((((4 * 4) & 4294967295) ^ 2147483648) - 2147483648) * 2) & 4294967295) ^ 2147483648) - 2147483648))->order('java::nio::ByteOrder'->nativeOrder())->asFloatBuffer();
}


sub new {
    my ($class, $image, $bitmapFactory, $textureFactory) = @_;
    my $self = $class->SUPER::new($image, $bitmapFactory, $textureFactory);
    _init_fields($self);
        # super(...) made $self above
        $self->initVertices();
        $self->{regionRectangleVertexFloatBuffer}->put('java::nio::FloatBuffer'->wrap($self->{regionRectangleFloatArray}));
        $self->{regionTextureVertexFloatBuffer}->put('java::nio::FloatBuffer'->wrap($self->{regionTextureRectangleFloatArray}));
    return $self;
}


sub initVertices {
    my ($self) = @_;
    return $self->SUPER::initVertices(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initVertices');
        $self->{textureVertexFloatBuffer}->put(0);
        $self->{textureVertexFloatBuffer}->put(1);
        $self->{textureVertexFloatBuffer}->put(1);
        $self->{textureVertexFloatBuffer}->put(1);
        $self->{textureVertexFloatBuffer}->put(0);
        $self->{textureVertexFloatBuffer}->put(0);
        $self->{textureVertexFloatBuffer}->put(1);
        $self->{textureVertexFloatBuffer}->put(0);
        $self->{textureVertexFloatBuffer}->rewind();
}


sub set {
    my ($self, $gl) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
        my $gl10 = $gl;
        if ($self->SUPER::initTexture($gl10)) {
            $self->{textureFactory}->load($gl10, ($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_2D // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_2D')), 0, $self, 0, 1);
            $gl10->glDisable(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_2D // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_2D')));
            ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLLogUtil'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLLogUtil'))->getInstance()->logError($gl10, $self);
        }
}


sub drawRegion {
    my ($self, $gl, $viewHeight, $x_src, $y_src, $width, $height, $x, $y, $z) = @_;
    return $self->SUPER::drawRegion(@_[1..$#_]) if (@_ != 10) && __PACKAGE__->can('SUPER::drawRegion');
        $self->{regionRectangleFloatArray}->[0] = $x;
        $self->{regionRectangleFloatArray}->[7] = (((($viewHeight - $y) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{regionRectangleFloatArray}->[1] = $self->{regionRectangleFloatArray}->[7] - $height;
        $self->{regionRectangleFloatArray}->[3] = $x + $width;
        $self->{regionRectangleFloatArray}->[4] = $self->{regionRectangleFloatArray}->[1];
        $self->{regionRectangleFloatArray}->[6] = $x;
        $self->{regionRectangleFloatArray}->[9] = $self->{regionRectangleFloatArray}->[3];
        $self->{regionRectangleFloatArray}->[10] = $self->{regionRectangleFloatArray}->[7];
        do { my $ja = $self->{regionTextureRectangleFloatArray}; my $ji = 0; $ja->[$ji] = do { my $jl = $x_src; my $jr = $self->getWidth(); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } };
        do { my $ja = $self->{regionTextureRectangleFloatArray}; my $ji = 1; $ja->[$ji] = do { my $jl = ($y_src + $height); my $jr = $self->getHeight(); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } };
        do { my $ja = $self->{regionTextureRectangleFloatArray}; my $ji = 2; $ja->[$ji] = do { my $jl = ($x_src + $width); my $jr = $self->getWidth(); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } };
        $self->{regionTextureRectangleFloatArray}->[3] = $self->{regionTextureRectangleFloatArray}->[1];
        $self->{regionTextureRectangleFloatArray}->[4] = $self->{regionTextureRectangleFloatArray}->[0];
        do { my $ja = $self->{regionTextureRectangleFloatArray}; my $ji = 5; $ja->[$ji] = do { my $jl = $y_src; my $jr = $self->getHeight(); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } };
        $self->{regionTextureRectangleFloatArray}->[6] = $self->{regionTextureRectangleFloatArray}->[2];
        $self->{regionTextureRectangleFloatArray}->[7] = $self->{regionTextureRectangleFloatArray}->[5];
        $self->{glUtil}->position($self->{regionRectangleVertexFloatBuffer}, 0);
        $gl->glVertexPointer(3, ($javax::microedition::khronos::opengles::GL10::GL_FLOAT // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_FLOAT')), 0, $self->{regionRectangleVertexFloatBuffer});
        $gl->glEnableClientState(($javax::microedition::khronos::opengles::GL10::GL_VERTEX_ARRAY // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_VERTEX_ARRAY')));
        $gl->glEnable(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_2D // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_2D')));
        $gl->glBindTexture(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_2D // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_2D')), $self->{openGLESImageProperties}->{textureID});
        $gl->glEnableClientState(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_COORD_ARRAY // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_COORD_ARRAY')));
        $self->{glUtil}->position($self->{regionTextureVertexFloatBuffer}, 0);
        $gl->glTexCoordPointer(2, ($javax::microedition::khronos::opengles::GL10::GL_FLOAT // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_FLOAT')), 0, $self->{regionTextureVertexFloatBuffer});
        $gl->glDrawArrays(($javax::microedition::khronos::opengles::GL10::GL_TRIANGLE_STRIP // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TRIANGLE_STRIP')), 0, 4);
        $gl->glDisableClientState(($javax::microedition::khronos::opengles::GL10::GL_VERTEX_ARRAY // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_VERTEX_ARRAY')));
        $gl->glDisableClientState(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_COORD_ARRAY // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_COORD_ARRAY')));
        $gl->glDisable(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_2D // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_2D')));
}


sub draw {
    my ($self, $gl, $x, $y, $z) = @_;
    return $self->SUPER::draw(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::draw');
        $self->{regionRectangleFloatArray}->[0] = $x;
        do { my $ja = $self->{regionRectangleFloatArray}; my $ji = 7; $ja->[$ji] = (((((($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance()->getLastHeight() - $y) & 4294967295) ^ 2147483648) - 2147483648)) };
        do { my $ja = $self->{regionRectangleFloatArray}; my $ji = 1; $ja->[$ji] = (0 + $self->{regionRectangleFloatArray}->[7]) - $self->getHeight() };
        do { my $ja = $self->{regionRectangleFloatArray}; my $ji = 3; $ja->[$ji] = ((((($x + $self->getWidth()) & 4294967295) ^ 2147483648) - 2147483648)) };
        $self->{regionRectangleFloatArray}->[4] = $self->{regionRectangleFloatArray}->[1];
        $self->{regionRectangleFloatArray}->[6] = $x;
        $self->{regionRectangleFloatArray}->[9] = $self->{regionRectangleFloatArray}->[3];
        $self->{regionRectangleFloatArray}->[10] = $self->{regionRectangleFloatArray}->[7];
        $self->{glUtil}->position($self->{regionRectangleVertexFloatBuffer}, 0);
        $gl->glVertexPointer(3, ($javax::microedition::khronos::opengles::GL10::GL_FLOAT // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_FLOAT')), 0, $self->{regionRectangleVertexFloatBuffer});
        $gl->glEnableClientState(($javax::microedition::khronos::opengles::GL10::GL_VERTEX_ARRAY // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_VERTEX_ARRAY')));
        $gl->glEnable(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_2D // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_2D')));
        $gl->glBindTexture(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_2D // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_2D')), $self->{openGLESImageProperties}->{textureID});
        $gl->glEnableClientState(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_COORD_ARRAY // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_COORD_ARRAY')));
        $self->{glUtil}->position($self->{textureVertexFloatBuffer}, 0);
        $gl->glTexCoordPointer(2, ($javax::microedition::khronos::opengles::GL10::GL_FLOAT // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_FLOAT')), 0, $self->{textureVertexFloatBuffer});
        $gl->glDrawArrays(($javax::microedition::khronos::opengles::GL10::GL_TRIANGLE_STRIP // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TRIANGLE_STRIP')), 0, 4);
        $gl->glDisableClientState(($javax::microedition::khronos::opengles::GL10::GL_VERTEX_ARRAY // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_VERTEX_ARRAY')));
        $gl->glDisableClientState(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_COORD_ARRAY // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_COORD_ARRAY')));
        $gl->glDisable(($javax::microedition::khronos::opengles::GL10::GL_TEXTURE_2D // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_TEXTURE_2D')));
}

use java::lang::Object ();
# use java::nio::ByteBuffer ();
# use java::nio::ByteOrder ();
# use java::nio::FloatBuffer ();
# lazy: use javax::microedition::khronos::opengles::GL ();
use javax::microedition::khronos::opengles::GL10 ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::graphics::opengles::OpenGLLogUtil ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::opengles::GLUtil ();
# lazy: use org::allbinary::platform::graphics::PlatformBitmapBaseFactory ();
# lazy: use org::allbinary::platform::opengles::PlatformTextureBaseFactory ();
use org::allbinary::image::opengles::OpenGLESImage ();

1;

