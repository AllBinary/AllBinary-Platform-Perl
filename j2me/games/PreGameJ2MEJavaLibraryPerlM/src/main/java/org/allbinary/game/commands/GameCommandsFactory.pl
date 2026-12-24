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

package org::allbinary::game::commands::GameCommandsFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{TOGGLE_FULLSCREEN} = 'javax::microedition::lcdui::Command'->new("Toggle FullScreen", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{TOGGLE_KEYBOARD} = 'javax::microedition::lcdui::Command'->new("Keyboard", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{SET_MENU_DISPLAYABLE} = 'javax::microedition::lcdui::Command'->new("Set Menu Displayable", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{APPLICATION_UPDATE} = 'javax::microedition::lcdui::Command'->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{UPDATE}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{DISPLAY_ABOUT} = 'javax::microedition::lcdui::Command'->new(($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance()->{ABOUT}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 2);
    $self->{OPEN_WEB_URL} = 'javax::microedition::lcdui::Command'->new("Open Web URL", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 2);
    $self->{CLOSE_OPTIONS} = 'javax::microedition::lcdui::Command'->new("Back", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{DISPLAY_OPTIONS} = 'javax::microedition::lcdui::Command'->new(($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance()->{OPTIONS}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 2);
    $self->{START_TRACE} = 'javax::microedition::lcdui::Command'->new("Start Trace", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{STOP_TRACE} = 'javax::microedition::lcdui::Command'->new("Stop Trace", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{DEFAULT_OPTIONS} = 'javax::microedition::lcdui::Command'->new("Default", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{SHOW_GAME_CANVAS} = 'javax::microedition::lcdui::Command'->new("Back to Game", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{CLOSE_AND_SHOW_GAME_CANVAS} = 'javax::microedition::lcdui::Command'->new("Back", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{QUIT_COMMAND} = 'javax::microedition::lcdui::Command'->new("Quit", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::STOP // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'STOP')), 1);
    $self->{RESTART_COMMAND} = 'javax::microedition::lcdui::Command'->new("Restart", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 0);
    $self->{DISPLAY_SAVE_FORM} = 'javax::microedition::lcdui::Command'->new("Save To", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 3);
    $self->{SAVE} = 'javax::microedition::lcdui::Command'->new("Save", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 3);
    $self->{DISPLAY_LOAD_FORM} = 'javax::microedition::lcdui::Command'->new("Load", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 3);
    $self->{LOAD_FILE} = 'javax::microedition::lcdui::Command'->new("Load File", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 3);
    $self->{DELETE_FILE} = 'javax::microedition::lcdui::Command'->new("Delete File", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{EXIT_COMMAND} = 'javax::microedition::lcdui::Command'->new("Exit", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::EXIT // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'EXIT')), 2);
    $self->{EXIT_WITHOUT_PROGRESS_COMMAND} = 'javax::microedition::lcdui::Command'->new("Exit Without Progress", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::EXIT // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'EXIT')), 2);
    $self->{START_COMMAND} = 'javax::microedition::lcdui::Command'->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{START}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{CONTINUE_COMMAND} = 'javax::microedition::lcdui::Command'->new("Continue", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{SELECT_COMMAND} = 'javax::microedition::lcdui::Command'->new("Select", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{FEATURE_UPDATE} = 'javax::microedition::lcdui::Command'->new("Feature Update", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{BUY_COMMAND} = 'javax::microedition::lcdui::Command'->new("BUY", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::commands::GameCommandsFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::commands::GameCommandsFactory::instance = 'org::allbinary::game::commands::GameCommandsFactory'->new();
        }
        return $org::allbinary::game::commands::GameCommandsFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Command ();
# lazy: use org::allbinary::graphics::displayable::CanvasStrings ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

