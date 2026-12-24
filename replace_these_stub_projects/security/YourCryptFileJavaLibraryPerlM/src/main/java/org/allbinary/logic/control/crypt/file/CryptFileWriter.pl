# Generated Code Do Not Modify

package org::allbinary::logic::control::crypt::file::CryptFileWriter;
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
sub write {
    my ($self, $fileAbPath, $document) = @_;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::w3c::dom::Document ();

1;

