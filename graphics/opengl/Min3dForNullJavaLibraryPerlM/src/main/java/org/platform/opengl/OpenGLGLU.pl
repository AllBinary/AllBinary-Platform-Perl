# Generated Code Do Not Modify

package org::platform::opengl::OpenGLGLU;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::platform::opengl::OpenGLGLU'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::platform::opengl::OpenGLGLU::instance;
}


sub gluLookAt {
    my ($self, $gl, $eyeX, $eyeY, $eyeZ, $centerX, $centerY, $centerZ, $upX, $upY, $upZ) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub gluProject {
    my ($self, $gl, $objX, $objY, $objZ, $model, $modelOffset, $project, $projectOffset, $view, $viewOffset, $win, $winOffset) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub gluUnProject {
    my ($self, $gl, $winX, $winY, $winZ, $model, $modelOffset, $project, $projectOffset, $view, $viewOffset, $obj, $objOffset) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub glFrustumf {
    my ($self, $gl, $lt, $rt, $btm, $top, $zNear, $zFar) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();

1;

