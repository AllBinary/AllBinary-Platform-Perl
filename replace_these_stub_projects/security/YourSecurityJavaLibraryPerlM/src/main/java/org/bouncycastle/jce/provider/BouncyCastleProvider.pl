# Generated Code Do Not Modify

package org::bouncycastle::jce::provider::BouncyCastleProvider;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $info = "BouncyCastle Security Provider v1.41";
our $PROVIDER_NAME = "BC";


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new($org::bouncycastle::jce::provider::BouncyCastleProvider::PROVIDER_NAME, 1.41, $org::bouncycastle::jce::provider::BouncyCastleProvider::info);
        # super(...) made $self above
    return $self;
}


sub setParameter {
    my ($self, $parameterName, $parameter) = @_;
    return $self->SUPER::setParameter(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setParameter');
}

use java::lang::Object ();
# use java::security::Provider ();

1;

