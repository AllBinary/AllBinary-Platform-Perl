# Generated Code Do Not Modify

package org::allbinary::game::midlet::GameMidletStateFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $INSTANCE, 'java::lang::LazyStatic', sub { 'org::allbinary::game::midlet::GameMidletStateFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{currentGameState} = ($java::lang::Object::jloaded{'org::allbinary::game::state::GameStateFactory'} // java::lang::Object::jload('org::allbinary::game::state::GameStateFactory'))->getInstance()->{NO_GAME_STATE};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::midlet::GameMidletStateFactory::INSTANCE;
}


sub getCurrentGameState {
    my ($self) = @_;
        return $self->{currentGameState};
}


sub setCurrentGameState {
    my ($self, $currentGameState) = @_;
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{CURRENT})->append(" GameState: ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($currentGameState))), $self, "setCurrentGameState");
        $self->{currentGameState} = $currentGameState;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::state::GameState ();
# lazy: use org::allbinary::game::state::GameStateFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonLabels ();

1;

