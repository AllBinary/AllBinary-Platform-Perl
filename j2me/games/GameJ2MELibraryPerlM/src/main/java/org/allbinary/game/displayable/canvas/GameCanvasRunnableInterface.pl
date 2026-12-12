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

# Java interface
package org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::thread::RunnableInterface','org::allbinary::graphics::paint::PaintableInterface','javax::microedition::lcdui::ItemStateListener','org::allbinary::game::state::GameStateCompositeInterface';



sub getTitle {
    my ($self) = @_;
    return $self->SUPER::getTitle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTitle');
    die "abstract method getTitle";
}


sub isInitialized {
    my ($self) = @_;
    return $self->SUPER::isInitialized(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isInitialized');
    die "abstract method isInitialized";
}


sub isPaused {
    my ($self) = @_;
    return $self->SUPER::isPaused(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isPaused');
    die "abstract method isPaused";
}


sub unPause {
    my ($self) = @_;
    return $self->SUPER::unPause(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::unPause');
    die "abstract method unPause";
}


sub pause {
    my ($self) = @_;
    return $self->SUPER::pause(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::pause');
    die "abstract method pause";
}


sub isHighScoreSubmitted {
    my ($self) = @_;
    return $self->SUPER::isHighScoreSubmitted(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isHighScoreSubmitted');
    die "abstract method isHighScoreSubmitted";
}


# throws Exception
sub setHighScoreSubmitted {
    my ($self, $highScoreSubmitted) = @_;
    return $self->SUPER::setHighScoreSubmitted(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHighScoreSubmitted');
    die "abstract method setHighScoreSubmitted";
}


# throws Exception
sub processGameOver {
    my ($self) = @_;
    return $self->SUPER::processGameOver(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processGameOver');
    die "abstract method processGameOver";
}


sub isGameOver {
    my ($self) = @_;
    return $self->SUPER::isGameOver(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isGameOver');
    die "abstract method isGameOver";
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
    die "abstract method initCommands";
}


# throws Exception
sub getCurrentStateHashtable {
    my ($self) = @_;
    return $self->SUPER::getCurrentStateHashtable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentStateHashtable');
    die "abstract method getCurrentStateHashtable";
}


# throws Exception
sub getLoadStateHashtable {
    my ($self) = @_;
    return $self->SUPER::getLoadStateHashtable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLoadStateHashtable');
    die "abstract method getLoadStateHashtable";
}


# throws Exception
sub setLoadStateHashtable {
    my ($self, $hashtable) = @_;
    return $self->SUPER::setLoadStateHashtable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::ABHashtable'))) && __PACKAGE__->can('SUPER::setLoadStateHashtable');
    die "abstract method setLoadStateHashtable";
}


sub getType {
    my ($self) = @_;
    return $self->SUPER::getType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getType');
    die "abstract method getType";
}

# lazy: use javax::microedition::lcdui::CommandListener ();
use javax::microedition::lcdui::ItemStateListener ();
use org::allbinary::game::state::GameStateCompositeInterface ();
use org::allbinary::graphics::paint::PaintableInterface ();
use org::allbinary::thread::RunnableInterface ();
# lazy: use org::allbinary::util::ABHashtable ();

1;

