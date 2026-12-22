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

package org::allbinary::graphics::opengles::shader::CompositeShaderUpdater;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::opengles::shader::ShaderUpdater';

tie our $instanceC, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::opengles::shader::CompositeShaderUpdater'->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getArrayInstance(), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getArrayInstance(), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getArrayInstance(), ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_INT_ARRAY}) };

sub _init_fields {
    my ($self) = @_;
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{shaderStrings} = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::shader::ShaderStrings'} // java::lang::Object::jload('org::allbinary::graphics::opengles::shader::ShaderStrings'))->getInstance();
    $self->{uniformBlockHandleArray} = undef unless exists $self->{uniformBlockHandleArray};
    $self->{uniformBlockArray} = undef unless exists $self->{uniformBlockArray};
    $self->{uniformHandleArray} = undef unless exists $self->{uniformHandleArray};
    $self->{uniformArray} = undef unless exists $self->{uniformArray};
    $self->{attributeHandleArray} = undef unless exists $self->{attributeHandleArray};
    $self->{attributeArray} = undef unless exists $self->{attributeArray};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::opengles::shader::CompositeShaderUpdater::instanceC;
}


sub new {
    my ($class, $uniformBlockArray, $uniformArray, $attributeArray, $attributeHandleArray) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{uniformBlockArray} = $uniformBlockArray;
        $self->{uniformBlockHandleArray} = [(0) x (scalar(@{$self->{uniformBlockArray}}))];
        $self->{uniformArray} = $uniformArray;
        $self->{uniformHandleArray} = [(0) x (scalar(@{$self->{uniformArray}}))];
        $self->{attributeArray} = $attributeArray;
        $self->{attributeHandleArray} = $attributeHandleArray;
    return $self;
}


sub onSurfaceCreated {
    my ($self, $gl, $eglConfig, $programHandle) = @_;
    return $self->SUPER::onSurfaceCreated(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::onSurfaceCreated');
}


sub onSurfaceDestroyed {
    my ($self, $gl) = @_;
    return $self->SUPER::onSurfaceDestroyed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onSurfaceDestroyed');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::khronos::egl::EGLConfig ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
use org::allbinary::graphics::opengles::shader::ShaderUpdater ();
# lazy: use org::allbinary::graphics::opengles::shader::ShaderStrings ();

1;

