# Generated Code Do Not Modify

package org::allbinary::business::context::configuration::ContextConfigurationPathUtil;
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


# throws Exception
sub getAbFile {
    my ($class, $contextName) = @_;
        return undef;
}


# throws Exception
sub getAbPath {
    my ($class, $contextName) = @_;
        return undef;
}


# throws Exception
sub getPath {
    my ($class) = @_;
        return undef;
}


sub getFileName {
    my ($class, $contextName) = @_;
        return undef;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::path::AbPath ();

1;

