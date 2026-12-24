#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify

package org::allbinary::business::user::commerce::money::payment::types::CreditCardTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::user::commerce::money::payment::types::CreditCardTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{VISA} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::CreditCardType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::CreditCardType'))->new("Visa");
    $self->{MASTERCARD} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::CreditCardType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::CreditCardType'))->new("MasterCard");
    $self->{DISCOVER} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::CreditCardType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::CreditCardType'))->new("Discover");
    $self->{AMERICANEXPRESS} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::CreditCardType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::CreditCardType'))->new("AMX");
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::business::user::commerce::money::payment::types::CreditCardTypeFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::business::user::commerce::money::payment::types::CreditCardType ();

1;

