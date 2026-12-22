# Generated Code Do Not Modify

package org::allbinary::graphics::opengles::shader::ShaderOpenGLProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::opengles::OpenGLProcessor';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub process0 {
    my ($self, $gl) = @_;
    return $self->SUPER::process0(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process0');
}


sub process1 {
    my ($self, $gl) = @_;
    return $self->SUPER::process1(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process1');
}


sub process {
    my ($self, $gl) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process');
}


sub process2 {
    my ($self, $gl) = @_;
    return $self->SUPER::process2(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process2');
}


sub process3 {
    my ($self, $gl) = @_;
    return $self->SUPER::process3(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process3');
}

use java::lang::Object ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
use org::allbinary::graphics::opengles::OpenGLProcessor ();

1;

