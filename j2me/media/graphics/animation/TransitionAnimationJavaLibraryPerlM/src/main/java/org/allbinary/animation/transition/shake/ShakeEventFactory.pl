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

package org::allbinary::animation::transition::shake::ShakeEventFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::animation::transition::shake::ShakeEventFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{MICRO} = ($java::lang::Object::jloaded{'org::allbinary::animation::transition::shake::ShakeEvent'} // java::lang::Object::jload('org::allbinary::animation::transition::shake::ShakeEvent'))->new();
    $self->{SMALL} = ($java::lang::Object::jloaded{'org::allbinary::animation::transition::shake::ShakeEvent'} // java::lang::Object::jload('org::allbinary::animation::transition::shake::ShakeEvent'))->new();
    $self->{MEDIUM} = ($java::lang::Object::jloaded{'org::allbinary::animation::transition::shake::ShakeEvent'} // java::lang::Object::jload('org::allbinary::animation::transition::shake::ShakeEvent'))->new();
    $self->{LARGE} = ($java::lang::Object::jloaded{'org::allbinary::animation::transition::shake::ShakeEvent'} // java::lang::Object::jload('org::allbinary::animation::transition::shake::ShakeEvent'))->new();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::animation::transition::shake::ShakeEventFactory::instance;
}


sub init {
    my ($self) = @_;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::transition::shake::ShakeEvent ();

1;

