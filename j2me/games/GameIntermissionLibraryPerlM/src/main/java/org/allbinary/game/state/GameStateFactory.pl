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

package org::allbinary::game::state::GameStateFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{index} = 0;
    $self->{NO_GAME_STATE} = $self->createGameState("NO_GAME_STATE");
    $self->{PLAYING_GAME_STATE} = $self->createGameState("PLAYING_GAME_STATE");
    $self->{SHOW_END_RESULT_GAME_STATE} = $self->createGameState("SHOW_END_RESULT_GAME_STATE");
    $self->{SHOW_HIGH_SCORE_GAME_STATE} = $self->createGameState("SHOW_HIGH_SCORE_GAME_STATE");
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::state::GameStateFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::state::GameStateFactory::instance = 'org::allbinary::game::state::GameStateFactory'->new();
        }
        return $org::allbinary::game::state::GameStateFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub createGameState {
    my ($self, $name) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::state::GameState'} // java::lang::Object::jload('org::allbinary::game::state::GameState'))->new(do { my $jc = $name; $jc }, ($self->{index}++ + 0 * ($self->{index} > 2147483647 && ($self->{index} = -2147483648))));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::game::state::GameState ();

1;

