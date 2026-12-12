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

package org::allbinary::game::score::HighScoresCanvasInputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::PlayerGameInput';


sub _init_fields {
    my ($self) = @_;
    $self->{highScoresCanvas} = undef unless exists $self->{highScoresCanvas};
}


sub new {
    my ($class, $highScoresCanvas) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new(), -1);
    _init_fields($self);
        # super(...) made $self above
        $self->{highScoresCanvas} = $highScoresCanvas;
    return $self;
}


sub open {
    my ($self) = @_;
    return $self->SUPER::open(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::open');
}


sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
}


sub onPressGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::onPressGameKeyEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::onPressGameKeyEvent');
        $self->SUPER::onPressGameKeyEvent($gameKeyEvent);
        $self->update();
}


sub onDownGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::onDownGameKeyEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::onDownGameKeyEvent');
        $self->SUPER::onDownGameKeyEvent($gameKeyEvent);
        $self->update();
}


sub onUpGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::onUpGameKeyEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::onUpGameKeyEvent');
        $self->SUPER::onUpGameKeyEvent($gameKeyEvent);
        $self->update();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
}


sub getHighScoresCanvas {
    my ($self) = @_;
    return $self->SUPER::getHighScoresCanvas(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHighScoresCanvas');
        return $self->{highScoresCanvas};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::game::input::PlayerGameInput ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::score::displayable::HighScoresCanvas ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

