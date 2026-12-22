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

package org::allbinary::game::displayable::screen::LicenseRegistrationTextBox;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::item::CustomTextBox';

tie our $DISPLAY_COMMAND, 'java::lang::LazyStatic', sub { 'javax::microedition::lcdui::Command'->new("Register", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 3) };
tie our $SUBMIT_COMMAND, 'java::lang::LazyStatic', sub { 'javax::microedition::lcdui::Command'->new("Submit", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 3) };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{pleaseWaitPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::SimpleTextPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::SimpleTextPaintable'))->new($self->{commonStrings}->{PLEASE_WAIT}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE});
    $self->{paintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
}


sub new {
    my ($class, $cmdListener, $backgrounBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new($cmdListener, "Enter Registration Code:", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, 60, ($javax::microedition::lcdui::TextField::ANY // java::lang::Object::jstatic('javax::microedition::lcdui::TextField', 'ANY')), ($java::lang::Object::jloaded{'javax::microedition::lcdui::Font'} // java::lang::Object::jload('javax::microedition::lcdui::Font'))->getDefaultFont(), $backgrounBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
        $self->removeAllCommands();
        $self->addCommand(($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance()->{CLOSE_AND_SHOW_GAME_CANVAS});
        $self->addCommand(($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance()->{TOGGLE_KEYBOARD});
        $self->addCommand($SUBMIT_COMMAND);
        $self->setCommandListener($cmdListener);
}


sub open {
    my ($self) = @_;
    return $self->SUPER::open(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::open');
        try {
            my $virtualKeyboardEventHandler = ($java::lang::Object::jloaded{'org::allbinary::input::event::VirtualKeyboardEventHandler'} // java::lang::Object::jload('org::allbinary::input::event::VirtualKeyboardEventHandler'))->getInstance();
            $virtualKeyboardEventHandler->fireEvent($virtualKeyboardEventHandler->{SHOW_EVENT});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "open", $e);
            } else { die $jexception; }}
        $self->SUPER::open();
        $self->{paintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
        $self->repaint();
}


# throws Exception
sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        try {
            my $virtualKeyboardEventHandler = ($java::lang::Object::jloaded{'org::allbinary::input::event::VirtualKeyboardEventHandler'} // java::lang::Object::jload('org::allbinary::input::event::VirtualKeyboardEventHandler'))->getInstance();
            $virtualKeyboardEventHandler->fireEvent($virtualKeyboardEventHandler->{HIDE_EVENT});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "open", $e);
            } else { die $jexception; }}
        $self->{paintable} = $self->{pleaseWaitPaintable};
        $self->repaint();
        $self->SUPER::close();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paint($graphics);
        $self->{paintable}->paint($graphics);
}


sub submit {
    my ($self) = @_;
    return $self->SUPER::submit(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::submit');
        my $commandListener = $self->getCustomCommandListener();
        $commandListener->commandAction($SUBMIT_COMMAND, $self);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
use javax::microedition::lcdui::TextField ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::graphics::form::item::CustomTextBox ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::graphics::paint::SimpleTextPaintable ();
# lazy: use org::allbinary::input::event::VirtualKeyboardEventHandler ();

1;

