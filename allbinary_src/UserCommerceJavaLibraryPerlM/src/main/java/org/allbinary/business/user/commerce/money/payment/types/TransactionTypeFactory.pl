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

package org::allbinary::business::user::commerce::money::payment::types::TransactionTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::user::commerce::money::payment::types::TransactionTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{SALE} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::TransactionType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::TransactionType'))->new("Sale");
    $self->{CREDIT} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::TransactionType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::TransactionType'))->new("Credit");
    $self->{AUTHORIZATION} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::TransactionType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::TransactionType'))->new("Authorization");
    $self->{DELAYEDCAPTURE} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::TransactionType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::TransactionType'))->new("Delayed Capture");
    $self->{VOID} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::TransactionType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::TransactionType'))->new("Void");
    $self->{INQUIRY} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::TransactionType'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::TransactionType'))->new("Inquiry");
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::business::user::commerce::money::payment::types::TransactionTypeFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::business::user::commerce::money::payment::types::TransactionType ();

1;

