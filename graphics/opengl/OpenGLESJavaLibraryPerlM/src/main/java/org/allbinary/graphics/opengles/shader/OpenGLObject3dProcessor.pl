# Generated Code Do Not Modify

package org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub process_j2 {
    my ($self, $gl, $object3d) = @_;
}


sub process_j3 {
    my ($self, $gl, $object3d, $index) = @_;
}

sub process {
    my ($invocant, @arguments) = @_;
    return process_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return process_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method process takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

