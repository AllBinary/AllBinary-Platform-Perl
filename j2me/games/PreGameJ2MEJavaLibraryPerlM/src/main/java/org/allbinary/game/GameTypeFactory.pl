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

package org::allbinary::game::GameTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::GameTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NULL_GAME_TYPE_ARRAY} = [(undef) x (0)];
    $self->{NONE} = ($java::lang::Object::jloaded{'org::allbinary::game::GameType'} // java::lang::Object::jload('org::allbinary::game::GameType'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING});
    $self->{SINGLE_PLAYER} = ($java::lang::Object::jloaded{'org::allbinary::game::GameType'} // java::lang::Object::jload('org::allbinary::game::GameType'))->new("Single Player");
    $self->{MULTI_PLAYER} = ($java::lang::Object::jloaded{'org::allbinary::game::GameType'} // java::lang::Object::jload('org::allbinary::game::GameType'))->new("Multi Player");
    $self->{BOT} = ($java::lang::Object::jloaded{'org::allbinary::game::GameType'} // java::lang::Object::jload('org::allbinary::game::GameType'))->new("Artificial Player");
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::GameTypeFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::game::GameType ();

1;

