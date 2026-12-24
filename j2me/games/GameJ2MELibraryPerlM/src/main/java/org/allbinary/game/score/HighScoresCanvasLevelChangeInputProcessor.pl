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

package org::allbinary::game::score::HighScoresCanvasLevelChangeInputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::game::score::HighScoresCanvasInputProcessor','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{displayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
    $self->{INSTRUCTIONS} = "(Right = Next Track, Left = Previous Track)";
    $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
    $self->{fontHeight} = 0;
}


sub new {
    my ($class, $highScoresCanvas) = @_;
    @{$java::lang::Object::jpre{$class}}{'anchor', 'fontHeight'} = (0, 0); my $self = $class->SUPER::new($highScoresCanvas);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{fontHeight} = $font->getHeight();
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


sub open {
    my ($self) = @_;
    return $self->SUPER::open(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::open');
        ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventHandler'))->getInstance()->addListener($self);
}


sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventHandler'))->getInstance()->removeListener($self);
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        my $list = $self->getGameKeyEventList();
        my $size = $list->size();
        for (my $index = 0; $index < $size; $index++) {
            my $anyType = $list->{objectArray}->[$index];
            my $key = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventUtil'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventUtil'))->getKey($anyType);
            if ($key == ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'))) {
                $self->getHighScoresCanvas()->getGameInfo()->nextGameLevel();
            } elsif ($key == ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'))) {
                $self->getHighScoresCanvas()->getGameInfo()->previousGameLevel();
            }
            $self->getHighScoresCanvas()->executeUpdate();
        }
        $list->clear();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{myFontProcessor}->process($graphics);
        my $width = $self->{displayInfoSingleton}->getLastWidth();
        my $topScoresWidth = (do { use integer; $graphics->getFont()->stringWidth($self->{INSTRUCTIONS}) >> 1 });
        $graphics->drawString($self->{INSTRUCTIONS}, (((((do { use integer; $width >> 1 }) - $topScoresWidth) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{fontHeight} * 2) & 4294967295) ^ 2147483648) - 2147483648), $self->{anchor});
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::input::event::GameKeyEventHandler ();
# lazy: use org::allbinary::game::input::event::GameKeyEventUtil ();
# lazy: use org::allbinary::game::score::displayable::HighScoresCanvas ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::score::HighScoresCanvasInputProcessor ();

1;

