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

package org::allbinary::logic::communication::http::AcceptableResponseFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::communication::http::AcceptableResponseFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{HTML} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::AcceptableResponse'} // java::lang::Object::jload('org::allbinary::logic::communication::http::AcceptableResponse'))->new("text/html", "html", 0);
    $self->{WML} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::AcceptableResponse'} // java::lang::Object::jload('org::allbinary::logic::communication::http::AcceptableResponse'))->new("text/wml", "wml", 1);
    $self->{VXML} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::AcceptableResponse'} // java::lang::Object::jload('org::allbinary::logic::communication::http::AcceptableResponse'))->new("text/vxml", "vxml", 2);
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::communication::http::AcceptableResponseFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::http::AcceptableResponse ();

1;

