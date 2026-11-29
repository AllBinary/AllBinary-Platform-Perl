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

package org::allbinary::game::configuration::GameDifficultyOptions;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::displayable::screen::CommandForm';


sub _init_fields {
    my ($self) = @_;
    $self->{meUtil} = 'org::allbinary::MIDPUtil'->getInstance();
    $self->{list} = undef unless exists $self->{list};
}


sub new {
    my ($class, $commandListener, $title, $list, $backgrounBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->{list} = $list;
        $self->update();
        $self->initCommands($commandListener);
        my $gameDifficultyFactory = 'org::allbinary::game::configuration::persistance::GameDifficultyFactory'->getInstance();
        $self->setSelectedId($gameDifficultyFactory->getLevel());
    return $self;
}


sub open {
    my ($self) = @_;
    return $self->SUPER::open(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::open');
        $self->SUPER::open();
}


# throws Exception
sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        $self->SUPER::close();
        $self->save();
}


# throws Exception
sub save {
    my ($self) = @_;
    return $self->SUPER::save(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::save');
        my $gameDifficultyFactory = 'org::allbinary::game::configuration::persistance::GameDifficultyFactory'->getInstance();
        $gameDifficultyFactory->setLevel($self->getSelectedId());
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
        my $gameCommandsFactory = 'org::allbinary::game::commands::GameCommandsFactory'->getInstance();
        $self->removeAllCommands();
        $self->addCommand($gameCommandsFactory->{CLOSE_AND_SHOW_GAME_CANVAS});
        $self->setCommandListener($cmdListener);
}


# throws Exception
sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        $self->deleteAll();
        $self->add($self->{list}, "Difficulty", ($javax::microedition::lcdui::Choice::EXCLUSIVE // java::lang::Object::jstatic('javax::microedition::lcdui::Choice', 'EXCLUSIVE')));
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
        my $METHOD_NAME = "addChoiceGroup";
        my $NAME = "Adding Choice: ";
        my $choiceGroup = 'javax::microedition::lcdui::ChoiceGroup'->new($name, $option, 'org::allbinary::logic::string::StringUtil'->getInstance()->getArrayInstance(), ($javax::microedition::lcdui::NullImage::NULL_IMAGE_ARRAY // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE_ARRAY')));
        my $size = $list->size();
        my $anyType = undef;
        for (my $index = 0; $index < $size; $index++) {
            $anyType = $list->{objectArray}->[$index];
            $self->{logUtil}->putF(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append($NAME)->append(java::lang::Object::jstring($anyType))), $self, $METHOD_NAME);
            $choiceGroup->append(java::lang::Object::jstring($anyType), ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')));
        }
        return $choiceGroup;
}


sub setSelectedId {
    my ($self, $id) = @_;
    return $self->SUPER::setSelectedId(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSelectedId');
        my $choiceGroup = $self->get(0);
        $choiceGroup->setSelectedIndex($id, 1);
}


sub getSelectedId {
    my ($self) = @_;
    return $self->SUPER::getSelectedId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedId');
        my $choiceGroup = $self->get(0);
        return unpack('l', pack('L', ($choiceGroup->getSelectedIndex()) & 0xffffffff));
}


sub getSelectedText {
    my ($self) = @_;
    return $self->SUPER::getSelectedText(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedText');
        my $choiceGroup = $self->get(0);
        my $value = int(("" . ($choiceGroup->getString($choiceGroup->getSelectedIndex()))));
        return unpack('l', pack('L', ($value) & 0xffffffff));
}

use java::lang::Object ();
use javax::microedition::lcdui::Choice ();
use javax::microedition::lcdui::ChoiceGroup ();
use javax::microedition::lcdui::CommandListener ();
use javax::microedition::lcdui::NullImage ();
use org::allbinary::MIDPUtil ();
use org::allbinary::game::commands::GameCommandsFactory ();
use org::allbinary::game::configuration::persistance::GameDifficultyFactory ();
use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::graphics::displayable::screen::CommandForm ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::util::BasicArrayList ();

1;

