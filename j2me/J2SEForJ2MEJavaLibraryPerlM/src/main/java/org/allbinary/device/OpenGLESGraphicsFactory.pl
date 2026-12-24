# Generated Code Do Not Modify

package org::allbinary::device::OpenGLESGraphicsFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getOpenGLESGraphicsInstance {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::device::OpenGLESNullGraphicsFactory'} // java::lang::Object::jload('org::allbinary::device::OpenGLESNullGraphicsFactory'))->getInstance();
}

use java::lang::Object ();
# lazy: use org::allbinary::device::OpenGLESNullGraphicsFactory ();

1;

