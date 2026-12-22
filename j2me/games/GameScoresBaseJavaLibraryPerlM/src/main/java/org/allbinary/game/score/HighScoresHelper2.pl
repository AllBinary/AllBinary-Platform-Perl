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

package org::allbinary::game::score::HighScoresHelper2;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::score::HighScoresHelperBase';


sub _init_fields {
    my ($self) = @_;
    $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstanceAt(0, 0);
    $self->{selectedHighScores} = ($java::lang::Object::jloaded{'org::allbinary::game::score::NullHighScoresSingletonFactory'} // java::lang::Object::jload('org::allbinary::game::score::NullHighScoresSingletonFactory'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub setSelectedHighScores {
    my ($self, $selectedHighScores) = @_;
    return $self->SUPER::setSelectedHighScores(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSelectedHighScores');
        $self->{selectedHighScores} = $selectedHighScores;
}


sub getSelectedHighScores {
    my ($self) = @_;
    return $self->SUPER::getSelectedHighScores(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedHighScores');
        return $self->{selectedHighScores};
}


sub setHighScoresArray {
    my ($self, $highScoresArrayP) = @_;
    return $self->SUPER::setHighScoresArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHighScoresArray');
        $self->SUPER::setHighScoresArray($highScoresArrayP);
        $self->{circularIndexUtil}->setSize(scalar(@{$self->{highScoresArrayP}}));
        $self->selectHighScores();
}


sub selectHighScores {
    my ($self) = @_;
    return $self->SUPER::selectHighScores(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::selectHighScores');
        if (scalar(@{$self->{highScoresArrayP}}) == 0) {
            $self->setSelectedHighScores(($java::lang::Object::jloaded{'org::allbinary::game::score::NullHighScoresSingletonFactory'} // java::lang::Object::jload('org::allbinary::game::score::NullHighScoresSingletonFactory'))->getInstance());
            return;
        }
        $self->{circularIndexUtil}->next();
        my $highScores = $self->{highScoresArrayP}->[$self->{circularIndexUtil}->getIndex()];
        my $index = 0;
        while ($highScores->getTotal() < 1 && $index < scalar(@{$self->{highScoresArrayP}})) {
            $highScores = $self->{highScoresArrayP}->[$self->{circularIndexUtil}->next()];
            (++$index > 2147483647 && ($index = -2147483648));
        }
        $self->setSelectedHighScores($highScores);
}

use java::lang::Object ();
# lazy: use org::allbinary::util::CircularIndexUtil ();
use org::allbinary::game::score::HighScoresHelperBase ();
# lazy: use org::allbinary::game::score::NullHighScoresSingletonFactory ();

1;

