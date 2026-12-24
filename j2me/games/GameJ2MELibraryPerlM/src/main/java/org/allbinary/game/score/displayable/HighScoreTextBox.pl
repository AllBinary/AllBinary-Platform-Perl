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

package org::allbinary::game::score::displayable::HighScoreTextBox;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::item::CustomTextBox';


sub _init_fields {
    my ($self) = @_;
    $self->{virtualKeyboardEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::input::event::VirtualKeyboardEventHandler'} // java::lang::Object::jload('org::allbinary::input::event::VirtualKeyboardEventHandler'))->getInstance();
    $self->{highScoreUtil} = undef unless exists $self->{highScoreUtil};
    $self->{pleaseWait} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::SimpleTextPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::SimpleTextPaintable'))->new($self->{commonStrings}->{PLEASE_WAIT}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE});
    $self->{paintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
    $self->{submitted} = 0;
}


sub new {
    my ($class, $highScoresFactoryInterface, $highScoresHelper, $abeClientInformation, $gameInfo, $cmdListener, $name, $highScore, $backgrounBasicColor, $foregroundBasicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'submitted'} = (0); my $self = $class->SUPER::new($cmdListener, "New High Score Enter Name:", $name, 12, ($javax::microedition::lcdui::TextField::ANY // java::lang::Object::jstatic('javax::microedition::lcdui::TextField', 'ANY')), ($java::lang::Object::jloaded{'javax::microedition::lcdui::Font'} // java::lang::Object::jload('javax::microedition::lcdui::Font'))->getDefaultFont(), $backgrounBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{highScoreUtil} = 'org::allbinary::game::score::displayable::HighScoreUtil'->new($highScoresFactoryInterface, $highScoresHelper, $abeClientInformation, $gameInfo, $cmdListener, $name, $highScore);
        my $operatingSystemInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystemFactory'))->getInstance()->getOperatingSystemInstance();
        if ($operatingSystemInterface->isOverScan()) {
            my $username = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory'))->getInstance()->getUserName();
            $self->getTextFieldItem()->setString($username);
        }
    return $self;
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
        $self->removeAllCommands();
        ($java::lang::Object::jloaded{'org::allbinary::PostGameCommandFactory'} // java::lang::Object::jload('org::allbinary::PostGameCommandFactory'))->getInstance()->addCommands($self);
        $self->addCommand(($org::allbinary::game::score::displayable::HighScoreUtil::SUBMIT_TEXTBOX_COMMAND // java::lang::Object::jstatic('org::allbinary::game::score::displayable::HighScoreUtil', 'SUBMIT_TEXTBOX_COMMAND')));
        $self->setCommandListener($cmdListener);
}


sub open {
    my ($self) = @_;
    return $self->SUPER::open(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::open');
        $self->{virtualKeyboardEventHandler}->open();
        $self->{paintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
        $self->SUPER::open();
}


# throws Exception
sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        $self->{virtualKeyboardEventHandler}->close();
        $self->{paintable} = $self->{pleaseWait};
        $self->{repaintBehavior}->onChangeRepaint($self);
        $self->SUPER::close();
        $self->removeCommand(($org::allbinary::game::score::displayable::HighScoreUtil::SUBMIT_TEXTBOX_COMMAND // java::lang::Object::jstatic('org::allbinary::game::score::displayable::HighScoreUtil', 'SUBMIT_TEXTBOX_COMMAND')));
        $self->update();
        if ($self->{submitted}) {
            $self->{highScoreUtil}->saveHighScore();
        } else {
        }
        $self->{paintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
        $self->{repaintBehavior}->onChangeRepaint($self);
}


# throws Exception
sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        my $name = $self->getTextFieldItem()->getString();
        $self->{highScoreUtil}->update($name);
        $self->SUPER::update();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paint($graphics);
        $self->{paintable}->paint($graphics);
}


sub saveHighScore {
    my ($self) = @_;
    return $self->SUPER::saveHighScore(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::saveHighScore');
        $self->{highScoreUtil}->saveHighScore();
}


sub submit {
    my ($self) = @_;
    return $self->SUPER::submit(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::submit');
        $self->{highScoreUtil}->submit($self);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
use javax::microedition::lcdui::TextField ();
# lazy: use org::allbinary::PostGameCommandFactory ();
# lazy: use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::game::score::HighScore ();
# lazy: use org::allbinary::game::score::HighScoresHelperBaseInterface ();
# lazy: use org::allbinary::game::score::HighScoresFactoryInterface ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::graphics::form::item::CustomTextBox ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::graphics::paint::SimpleTextPaintable ();
# lazy: use org::allbinary::input::event::VirtualKeyboardEventHandler ();
# lazy: use org::allbinary::logic::system::os::GenericOperatingSystem ();
# lazy: use org::allbinary::logic::system::os::OperatingSystemFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory ();
use org::allbinary::game::score::displayable::HighScoreUtil ();

1;

