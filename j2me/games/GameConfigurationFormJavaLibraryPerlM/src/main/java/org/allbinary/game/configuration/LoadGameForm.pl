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

package org::allbinary::game::configuration::LoadGameForm;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::displayable::screen::CommandForm';


sub _init_fields {
    my ($self) = @_;
    $self->{meUtil} = ($java::lang::Object::jloaded{'org::allbinary::MIDPUtil'} // java::lang::Object::jload('org::allbinary::MIDPUtil'))->getInstance();
    $self->{areChoices} = 0 unless exists $self->{areChoices};
}


sub new {
    my ($class, $commandListener, $title, $backgrounBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->update();
        $self->initCommands($commandListener);
    return $self;
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
        my $gameCommandsFactory = ($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance();
        $self->removeAllCommands();
        $self->addCommand($gameCommandsFactory->{LOAD_FILE});
        $self->addCommand($gameCommandsFactory->{DELETE_FILE});
        $self->addCommand($gameCommandsFactory->{CLOSE_AND_SHOW_GAME_CANVAS});
        $self->setCommandListener($cmdListener);
}


# throws Exception
sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        my $list = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::GamePersistanceSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::GamePersistanceSingleton'))->getInstance()->getIds();
        $self->deleteAll();
        if ($list->size() > 0) {
            $self->add($list, "Select A Saved Game", ($javax::microedition::lcdui::Choice::EXCLUSIVE // java::lang::Object::jstatic('javax::microedition::lcdui::Choice', 'EXCLUSIVE')));
            $self->{areChoices} = 1;
        } else {
            $self->{meUtil}->appendItem($self, ($java::lang::Object::jloaded{'javax::microedition::lcdui::StringItem'} // java::lang::Object::jload('javax::microedition::lcdui::StringItem'))->new("No Saved Games", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Item::PLAIN // java::lang::Object::jstatic('javax::microedition::lcdui::Item', 'PLAIN'))));
            $self->{areChoices} = 0;
        }
        $self->SUPER::update();
}


sub add {
    my ($self, $list, $name, $option) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::add');
        my $choiceGroup = $self->getChoiceGroup($list, $name, $option);
        if ($list->size() > 0) {
            $choiceGroup->setSelectedIndex(0, 1);
        }
        $self->{meUtil}->appendItem($self, $choiceGroup);
}


sub getChoiceGroup {
    my ($self, $list, $name, $option) = @_;
    return $self->SUPER::getChoiceGroup(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::getChoiceGroup');
        my $METHOD_NAME = "getChoiceGroup";
        my $ADDING_CHOICE = "Adding Choice: ";
        my $choiceGroup = ($java::lang::Object::jloaded{'javax::microedition::lcdui::ChoiceGroup'} // java::lang::Object::jload('javax::microedition::lcdui::ChoiceGroup'))->new($name, $option, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getArrayInstance(), ($javax::microedition::lcdui::NullImage::NULL_IMAGE_ARRAY // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE_ARRAY')));
        my $size = $list->size();
        for (my $index = 0; $index < $size; $index++) {
            my $anyType = $list->{objectArray}->[$index];
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($ADDING_CHOICE)->append(java::lang::Object::jstring($anyType))), $self, $METHOD_NAME);
            $choiceGroup->append(java::lang::Object::jstring($anyType), ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')));
        }
        return $choiceGroup;
}


sub getSelectedId {
    my ($self) = @_;
    return $self->SUPER::getSelectedId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedId');
        if ($self->{areChoices}) {
            my $choiceGroup = $self->get(0);
            return unpack('l', pack('L', ($choiceGroup->getSelectedIndex()) & 0xffffffff));
        } else {
            return unpack('l', pack('L', (-1) & 0xffffffff));
        }
}


sub getSelectedText {
    my ($self) = @_;
    return $self->SUPER::getSelectedText(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedText');
        if ($self->{areChoices}) {
            my $choiceGroup = $self->get(0);
            my $value = int(("" . ($choiceGroup->getString($choiceGroup->getSelectedIndex()))));
            return unpack('l', pack('L', ($value) & 0xffffffff));
        } else {
            return unpack('l', pack('L', (-1) & 0xffffffff));
        }
}

use java::lang::Object ();
use javax::microedition::lcdui::Choice ();
# lazy: use javax::microedition::lcdui::ChoiceGroup ();
# lazy: use javax::microedition::lcdui::CommandListener ();
use javax::microedition::lcdui::Item ();
use javax::microedition::lcdui::NullImage ();
# lazy: use javax::microedition::lcdui::StringItem ();
# lazy: use org::allbinary::MIDPUtil ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::game::configuration::persistance::GamePersistanceSingleton ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::graphics::displayable::screen::CommandForm ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

