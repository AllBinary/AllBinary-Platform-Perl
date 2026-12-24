# Generated Code Do Not Modify

package org::allbinary::logic::control::crypt::file::CryptFileReader;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



sub new {
    my ($class, $decryptedExtension, $encryptedExtension) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub get {
    my ($self, $fileAbPath) = @_;
        return undef;
}


# throws Exception
sub getInputStream {
    my ($self, $fileAbPath) = @_;
        return undef;
}

use java::lang::Object ();
use java::io::InputStream ();
# lazy: use org::allbinary::logic::io::path::AbPath ();

1;

