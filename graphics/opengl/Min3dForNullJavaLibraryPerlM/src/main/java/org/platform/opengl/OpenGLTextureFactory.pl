# Generated Code Do Not Modify

package org::platform::opengl::OpenGLTextureFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::platform::opengles::PlatformTextureBaseFactory';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::platform::opengl::OpenGLTextureFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{gluUtils} = ($java::lang::Object::jloaded{'org::platform::opengl::OpenGLGLUUtils'} // java::lang::Object::jload('org::platform::opengl::OpenGLGLUUtils'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::platform::opengl::OpenGLTextureFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub load {
    my ($self, $gl, $target, $level, $image, $border, $flip) = @_;
    return $self->SUPER::load(@_[1..$#_]) if (@_ != 7) && __PACKAGE__->can('SUPER::load');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use javax::microedition::lcdui::Image ();
use org::allbinary::platform::opengles::PlatformTextureBaseFactory ();
# lazy: use org::platform::opengl::OpenGLGLUUtils ();

1;

