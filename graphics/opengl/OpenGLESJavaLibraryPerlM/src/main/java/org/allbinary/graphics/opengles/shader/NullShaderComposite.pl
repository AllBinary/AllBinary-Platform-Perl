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

package org::allbinary::graphics::opengles::shader::NullShaderComposite;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::opengles::shader::ShaderComposite';

tie our $instance, 'java::lang::LazyStatic', sub { do {
        package org::allbinary::graphics::opengles::shader::NullShaderComposite::AnonymousN65746 { our @ISA = ('org::allbinary::graphics::opengles::shader::NullShaderComposite', 'java::lang::Object');
        

        sub init {
            my ($self, $gl) = @_;
        }
        }
        my $anonymous = 'org::allbinary::graphics::opengles::shader::NullShaderComposite::AnonymousN65746'->can('new') ? 'org::allbinary::graphics::opengles::shader::NullShaderComposite::AnonymousN65746'->new(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLCapabilities'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLCapabilities'))->getInstance()->{VERSION_2_0}, [($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::shader::Shader'} // java::lang::Object::jload('org::allbinary::graphics::opengles::shader::Shader'))->new(), ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::shader::Shader'} // java::lang::Object::jload('org::allbinary::graphics::opengles::shader::Shader'))->new()], ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::shader::CompositeShaderUpdater'} // java::lang::Object::jload('org::allbinary::graphics::opengles::shader::CompositeShaderUpdater'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::shader::ShaderInitializer'} // java::lang::Object::jload('org::allbinary::graphics::opengles::shader::ShaderInitializer'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::shader::ModelViewProjection'} // java::lang::Object::jload('org::allbinary::graphics::opengles::shader::ModelViewProjection'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::NullOpenGLProcessorFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::NullOpenGLProcessorFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::NullOpenGLProcessorFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory'))->getInstance()) : bless({}, 'org::allbinary::graphics::opengles::shader::NullShaderComposite::AnonymousN65746'); $anonymous
    } };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::opengles::shader::NullShaderComposite::instance;
}


sub new {
    my ($class, $requiresOpenGLVersion, $shaderArray, $compositeShaderUpdater, $shaderInitializer, $modelViewProjection, $colorOpenGLProcessor, $vertexOpenGLProcessor, $disableProgramShaderOpenGLProcessor) = @_;
    my $self = $class->SUPER::new($requiresOpenGLVersion, $shaderArray, $compositeShaderUpdater, $shaderInitializer, $modelViewProjection, $colorOpenGLProcessor, $vertexOpenGLProcessor, $disableProgramShaderOpenGLProcessor);
        # super(...) made $self above
        $self->{useProgramShaderOpenGLProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::NullOpenGLProcessorFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory'))->getInstance();
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use org::allbinary::graphics::opengles::NullOpenGLProcessorFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLCapabilities ();
# lazy: use org::allbinary::graphics::opengles::OpenGLProcessor ();
use org::allbinary::graphics::opengles::shader::ShaderComposite ();
# lazy: use org::allbinary::graphics::opengles::shader::Shader ();
# lazy: use org::allbinary::graphics::opengles::shader::CompositeShaderUpdater ();
# lazy: use org::allbinary::graphics::opengles::shader::ShaderInitializer ();
# lazy: use org::allbinary::graphics::opengles::shader::ModelViewProjection ();

1;

