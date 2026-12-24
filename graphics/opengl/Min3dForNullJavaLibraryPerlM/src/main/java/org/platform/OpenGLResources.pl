# Generated Code Do Not Modify

package org::platform::OpenGLResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::platform::OpenGLResources'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::platform::OpenGLResources::instance;
}


sub init {
    my ($self) = @_;
}


sub isExcluded {
    my ($self, $name) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getIdentifier {
    my ($self, $name, $defType, $defPackage) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub openRawResource {
    my ($self, $id) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub openRawResourceFromName {
    my ($self, $resourceName) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub getResourceAsStream {
    my ($self, $resourceName) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getPackageName {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::InputStream ();

1;

