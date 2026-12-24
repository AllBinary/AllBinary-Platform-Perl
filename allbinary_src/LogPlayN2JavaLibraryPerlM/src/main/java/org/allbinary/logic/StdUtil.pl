# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

#ActualPlatform
package org::allbinary::logic::StdUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::StdUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{EMPTY_VECTOR} = $self->createVector();
    $self->{NULL_TABLE} = $self->createHashtable();
    $self->{NULL_MAP} = $self->createHashMap();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::StdUtil::instance;
}


sub createStack {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::util::ABStack'} // java::lang::Object::jload('org::allbinary::util::ABStack'))->new();
}


sub createVector {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::util::ABVector'} // java::lang::Object::jload('org::allbinary::util::ABVector'))->new();
}


sub createHashtable {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::util::ABHashtable'} // java::lang::Object::jload('org::allbinary::util::ABHashtable'))->new();
}


sub createHashMap {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::util::ABHashMap'} // java::lang::Object::jload('org::allbinary::util::ABHashMap'))->new();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use jsinterop::annotations::JsType ();
# use jsinterop::annotations::JsProperty ();
# use jsinterop::annotations::JsMethod ();
# lazy: use org::allbinary::util::ABHashMap ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::ABStack ();
# lazy: use org::allbinary::util::ABVector ();

1;

