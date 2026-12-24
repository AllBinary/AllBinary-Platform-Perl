# Generated Code Do Not Modify

package org::allbinary::KotlinUtil;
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


sub isKotlin {
    my ($class) = @_;
        return 0;
}


sub getShortName {
    my ($class) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

