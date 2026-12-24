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

package org::allbinary::game::displayable::canvas::EndGameProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::canvas::Processor';


sub _init_fields {
    my ($self) = @_;
    $self->{gameStateFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::state::GameStateFactory'} // java::lang::Object::jload('org::allbinary::game::state::GameStateFactory'))->getInstance();
    $self->{gameCanvas} = undef unless exists $self->{gameCanvas};
    $self->{WAIT} = 5000;
}


sub new {
    my ($class, $gameCanvas) = @_;
    @{$java::lang::Object::jpre{$class}}{'WAIT'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{gameCanvas} = $gameCanvas;
    return $self;
}


# throws Exception
sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        if ($self->{gameCanvas}->isHighScoreSubmitted()) {
            if ($self->{gameCanvas}->getGameStateTimeHelper()->isElapsedTNT($self->{WAIT})) {
                if (java::lang::Object::jsame($self->{gameCanvas}->getGameState(), $self->{gameStateFactory}->{SHOW_END_RESULT_GAME_STATE})
            ) {
                    my $highScoresBase = $self->{gameCanvas}->{highScoresHelper};
                    my $highScores = $highScoresBase->getSelectedHighScores();
                    if (!java::lang::Object::jsame($highScores, ($java::lang::Object::jloaded{'org::allbinary::game::score::NullHighScoresSingletonFactory'} // java::lang::Object::jload('org::allbinary::game::score::NullHighScoresSingletonFactory'))->getInstance())
            ) {
                        $highScoresBase->selectHighScores();
                        $self->{gameCanvas}->getRealHighScoresPaintable()->setHighScores($highScores);
                        $self->{gameCanvas}->setGameState($self->{gameStateFactory}->{SHOW_HIGH_SCORE_GAME_STATE});
                        $self->{gameCanvas}->setHighScoresPaintable($self->{gameCanvas}->getRealHighScoresPaintable());
                    }
                } elsif (java::lang::Object::jsame($self->{gameCanvas}->getGameState(), $self->{gameStateFactory}->{SHOW_HIGH_SCORE_GAME_STATE})
            ) {
                    $self->{gameCanvas}->setGameState($self->{gameStateFactory}->{SHOW_END_RESULT_GAME_STATE});
                    $self->{gameCanvas}->setHighScoresPaintable(($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance());
                }
            }
        }
}

use java::lang::Object ();
use org::allbinary::canvas::Processor ();
# lazy: use org::allbinary::game::score::HighScores ();
# lazy: use org::allbinary::game::score::HighScoresHelperBase ();
# lazy: use org::allbinary::game::score::NullHighScoresSingletonFactory ();
# lazy: use org::allbinary::game::state::GameStateFactory ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();

1;

