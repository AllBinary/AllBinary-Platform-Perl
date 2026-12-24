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

package org::allbinary::game::PlayerTypesFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::PlayerTypesFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{PLAYER_TYPE_ONE} = ($java::lang::Object::jloaded{'org::allbinary::game::PlayerType'} // java::lang::Object::jload('org::allbinary::game::PlayerType'))->new("Player Type One", 0);
    $self->{PLAYER_TYPE_TWO} = ($java::lang::Object::jloaded{'org::allbinary::game::PlayerType'} // java::lang::Object::jload('org::allbinary::game::PlayerType'))->new("Player Type Two", 1);
    $self->{PLAYER_TYPE_THREE} = ($java::lang::Object::jloaded{'org::allbinary::game::PlayerType'} // java::lang::Object::jload('org::allbinary::game::PlayerType'))->new("Player Type Three", 2);
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::PlayerTypesFactory::SINGLETON;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::PlayerType ();

1;

