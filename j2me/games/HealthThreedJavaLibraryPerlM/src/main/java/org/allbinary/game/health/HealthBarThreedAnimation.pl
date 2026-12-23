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

package org::allbinary::game::health::HealthBarThreedAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::health::HealthBarAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{rectangle} = undef unless exists $self->{rectangle};
    $self->{basicColorFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
    $self->{object3dProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::threed::min3d::renderer::Object3dProcessorUtil'} // java::lang::Object::jload('org::allbinary::graphics::threed::min3d::renderer::Object3dProcessorUtil'))->getInstance()->getInstanceObject3dProcessor();
}


sub new {
    my ($class, $layerInterface, $location) = @_;
    my $self = $class->SUPER::new($layerInterface, $location);
    _init_fields($self);
        # super(...) made $self above
        $self->{basicColor} = $self->{basicColorFactory}->{GREEN};
        $self->{colorP} = int($self->{basicColor} // java::lang::Object::jnpe());
        $self->{rectangle} = 'min3d::objectPrimitives::Rectangle'->new(0, 0, 1, 1, $self->{basicColor});
        $self->{rectangle}->setDoubleSidedEnabled(1);
        $self->{rectangle}->setNormalsEnabled(0);
        $self->{rectangle}->setTexturesEnabled(0);
    return $self;
}


sub updateColor {
    my ($self) = @_;
    return $self->SUPER::updateColor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateColor');
        my $colorBufferList = $self->{rectangle}->getVertices()->getColor4BufferList();
        my $size = $colorBufferList->size();
        for (my $index = $size; (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $colorBufferList->set($index, $self->{basicColor});
        }
}


sub updateSize {
    my ($self) = @_;
    return $self->SUPER::updateSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateSize');
        my $number3dBufferList = $self->{rectangle}->getVertices()->getPointsOnFacesNumber3dBufferList();
        my $width = $self->{x2};
        my $height = (((($self->{thickness} * 2) & 4294967295) ^ 2147483648) - 2147483648);
        my $segsH = 1;
        my $segsW = 1;
        my $row = 0;
        my $col = 0;
        my $w = ((((int($width / $segsW)) & 4294967295) ^ 2147483648) - 2147483648);
        my $h = ((((int($height / $segsH)) & 4294967295) ^ 2147483648) - 2147483648);
        my $width5 = do { my $jl = $width; my $jr = 2; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $height5 = do { my $jl = $height; my $jr = 2; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $index = 0;
        for ($row = 0; $row <= $segsH; $row++) {
            for ($col = 0; $col <= $segsW; $col++) {
                $number3dBufferList->set(($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))), $col * $w - $width5, $row * $h - $height5, 0);
            }
        }
}


sub onHealthChange {
    my ($self, $newX2) = @_;
    return $self->SUPER::onHealthChange(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onHealthChange');
        $self->SUPER::onHealthChange($newX2);
        $self->updateColor();
        $self->updateSize();
}


sub paintThreedXYZ {
    my ($self, $graphics, $x, $y, $z) = @_;
    return $self->SUPER::paintThreedXYZ(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintThreedXYZ');
        my $openGLESGraphics = $graphics;
        my $gl = $openGLESGraphics->getGl10();
        my $viewPosition = $self->{allbinaryLayer}->getViewPosition();
        my $positionNumber3d = $self->{rectangle}->getPosition();
        $positionNumber3d->{x} = -($viewPosition->getX());
        $positionNumber3d->{z} = -($viewPosition->getY());
        $positionNumber3d->{y} = (((($viewPosition->getZ() + $self->{allbinaryLayer}->getHeight()) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{object3dProcessor}->drawObject($gl, $self->{rectangle});
}

use java::lang::Object ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use javax::microedition::lcdui::Graphics ();
use min3d::core::ColorBufferList ();
use min3d::core::Number3dBufferList ();
use min3d::objectPrimitives::Rectangle ();
use min3d::vos::Number3d ();
# lazy: use org::allbinary::device::OpenGLESGraphics ();
# lazy: use org::allbinary::graphics::threed::min3d::renderer::Object3dProcessor ();
# lazy: use org::allbinary::graphics::threed::min3d::renderer::Object3dProcessorUtil ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::view::ViewPositionBase ();
use org::allbinary::game::health::HealthBarAnimation ();

1;

