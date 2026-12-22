# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::graphics::opengles::vbo::TextureAttributePointerVBOOpenGLProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::opengles::vbo::TextureAttributePointerVBOOpenGLProcessor'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::opengles::vbo::TextureAttributePointerVBOOpenGLProcessor::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub process {
    my ($self, $gl, $anyType) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::process');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
use org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor ();

1;

