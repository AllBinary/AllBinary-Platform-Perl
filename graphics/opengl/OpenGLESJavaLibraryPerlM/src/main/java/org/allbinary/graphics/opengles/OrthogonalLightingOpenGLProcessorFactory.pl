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

package org::allbinary::graphics::opengles::OrthogonalLightingOpenGLProcessorFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::opengles::OrthogonalLightingOpenGLProcessorFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{sceneLightingOrthogonalModeOpenGLProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::NullOpenGLProcessorFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory'))->getInstance();
    $self->{sceneLightsOrthogonalModeOpenGLProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::NullOpenGLProcessorFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::opengles::OrthogonalLightingOpenGLProcessorFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::opengles::NullOpenGLProcessorFactory ();

1;

