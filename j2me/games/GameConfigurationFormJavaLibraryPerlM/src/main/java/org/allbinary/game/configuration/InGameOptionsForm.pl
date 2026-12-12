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

package org::allbinary::game::configuration::InGameOptionsForm;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::displayable::screen::CommandForm';

tie our $DISPLAY, 'java::lang::LazyStatic', sub { 'javax::microedition::lcdui::Command'->new("Options In Game", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1) };
tie our $SAVE, 'java::lang::LazyStatic', sub { 'javax::microedition::lcdui::Command'->new("Save", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1) };
tie our $DEFAULT, 'java::lang::LazyStatic', sub { 'javax::microedition::lcdui::Command'->new("Default", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1) };


sub new {
    my ($class, $commandListener, $title, $backgrounBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
        # super(...) made $self above
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        my $gameFeatureFormUtil = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFormUtil'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFormUtil'))->getInstance();
        $gameFeatureFormUtil->addChoiceGroup($self, ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups'))->getExclusiveInstance()->get(), ($javax::microedition::lcdui::Choice::EXCLUSIVE // java::lang::Object::jstatic('javax::microedition::lcdui::Choice', 'EXCLUSIVE')));
        $gameFeatureFormUtil->addChoiceGroup($self, ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups'))->getMultipleInstance()->get(), ($javax::microedition::lcdui::Choice::MULTIPLE // java::lang::Object::jstatic('javax::microedition::lcdui::Choice', 'MULTIPLE')));
        $self->initCommands($commandListener);
    return $self;
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
        $self->removeAllCommands();
        $self->addCommand(($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance()->{CLOSE_AND_SHOW_GAME_CANVAS});
        $self->addCommand($org::allbinary::game::configuration::InGameOptionsForm::DEFAULT);
        $self->setCommandListener($cmdListener);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Choice ();
use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFormUtil ();
# lazy: use org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::graphics::displayable::screen::CommandForm ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

