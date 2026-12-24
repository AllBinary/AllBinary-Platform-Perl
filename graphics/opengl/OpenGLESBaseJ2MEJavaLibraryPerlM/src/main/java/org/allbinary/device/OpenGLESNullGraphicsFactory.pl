# Generated Code Do Not Modify

package org::allbinary::device::OpenGLESNullGraphicsFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::device::OpenGLESGraphics'} // java::lang::Object::jload('org::allbinary::device::OpenGLESGraphics'))->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::device::OpenGLESNullGraphicsFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::device::OpenGLESGraphics ();

1;

