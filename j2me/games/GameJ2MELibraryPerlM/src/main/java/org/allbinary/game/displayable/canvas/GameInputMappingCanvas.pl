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

package org::allbinary::game::displayable::canvas::GameInputMappingCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::displayable::canvas::GameCommandCanvas','org::allbinary::game::input::mapping::InputMappingInterface';

our $NAME = "GameInputMappingCanvas";
tie our $DISPLAY, 'java::lang::LazyStatic', sub { 'javax::microedition::lcdui::Command'->new("Controls", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 2) };
tie our $DEFAULT, 'java::lang::LazyStatic', sub { 'javax::microedition::lcdui::Command'->new("Default", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 2) };

sub _init_fields {
    my ($self) = @_;
    $self->{paintable} = undef unless exists $self->{paintable};
    $self->{helpPaintable} = undef unless exists $self->{helpPaintable};
    $self->{colorFillPaintable} = undef unless exists $self->{colorFillPaintable};
    $self->{inputMapping} = undef unless exists $self->{inputMapping};
    $self->{NONE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::GameKeyFactory'))->getInstance()->{NONE};
    $self->{abeClientInformation} = undef unless exists $self->{abeClientInformation};
    $self->{selectedGameKey} = $self->{NONE};
    $self->{selectedInput} = $self->{NONE};
    $self->{inputFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance();
}


sub new {
    my ($class, $abeClientInformation, $commandListener, $allBinaryGameLayerManager, $helpPaintable) = @_;
    my $self = $class->SUPER::new($commandListener, $org::allbinary::game::displayable::canvas::GameInputMappingCanvas::NAME, $allBinaryGameLayerManager->getBackgroundBasicColor(), $allBinaryGameLayerManager->getForegroundBasicColor());
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        if (!defined($helpPaintable)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Help Paintable Exception");
        }
        $self->{abeClientInformation} = $abeClientInformation;
        $self->{helpPaintable} = $helpPaintable;
        $self->{inputMapping} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PlatformInputMappingFactory'} // java::lang::Object::jload('org::allbinary::game::input::PlatformInputMappingFactory'))->getInstance()->getPersistentInputMappingInstance();
        $self->{paintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::ProcessPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::ProcessPaintable'))->new();
        $self->{colorFillPaintable} = ($java::lang::Object::jloaded{'org::allbinary::game::paint::ColorFillPaintableFactory'} // java::lang::Object::jload('org::allbinary::game::paint::ColorFillPaintableFactory'))->getInstance()->getInstance($allBinaryGameLayerManager->getBackgroundBasicColor(), 0);
    return $self;
}


# throws Exception
sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        $self->SUPER::close();
        $self->{paintable}->process();
        $self->{selectedGameKey} = $self->{NONE};
        $self->{selectedInput} = $self->{NONE};
        $self->update();
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
        $self->removeAllCommands();
        $self->addCommand(($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance()->{CLOSE_AND_SHOW_GAME_CANVAS});
        $self->addCommand($org::allbinary::game::displayable::canvas::GameInputMappingCanvas::DEFAULT);
        $self->addCommand(($org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas::DISPLAY // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas', 'DISPLAY')));
        $self->setCommandListener($cmdListener);
}


sub keyPressed {
    my ($self, $keyCode) = @_;
    return $self->SUPER::keyPressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyPressed');
        $self->keyPressedByDevice($keyCode, 0);
}


sub keyReleased {
    my ($self, $keyCode) = @_;
    return $self->SUPER::keyReleased(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyReleased');
        $self->keyReleasedByDevice($keyCode, 0);
}


sub keyRepeated {
    my ($self, $keyCode) = @_;
    return $self->SUPER::keyRepeated(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyRepeated');
        $self->keyRepeatedByDevice($keyCode, 0);
}


sub keyPressedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
    return $self->SUPER::keyPressedByDevice(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::keyPressedByDevice');
        $self->addGameKey($keyCode, 0);
        $self->SUPER::keyPressedByDevice($keyCode, 0);
}


sub addGameKey {
    my ($self, $keyCode, $repeated) = @_;
    return $self->SUPER::addGameKey(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::addGameKey');
        try {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Raw Device Key Code: ")->append(sprintf("%x", ($keyCode) & 4294967295))), $self, $self->{gameInputStrings}->{ADD_KEY_EVENT});
            my $gameKey = $self->{inputToGameKeyMapping}->getInstanceForCanvas($self, $keyCode);
            my $input = $self->{inputFactory}->getInstanceById($keyCode);
            $self->processInputMapping($gameKey, $input);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Key Event Error", $self, $self->{gameInputStrings}->{ADD_KEY_EVENT}, $e);
            } else { die $jexception; }}
}


# throws Exception
sub processInputMapping {
    my ($self, $gameKey, $input) = @_;
    return $self->SUPER::processInputMapping(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::GameKey')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::Input'))) && __PACKAGE__->can('SUPER::processInputMapping');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Start Passed GameKey: ");
        $stringBuffer->append($self->{stringUtil}->toString($gameKey));
        $stringBuffer->append(" Input: ");
        $stringBuffer->append($self->{stringUtil}->toString($input));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{PROCESS});
        if (!java::lang::Object::jsame($self->{selectedGameKey}, $self->{NONE})
            ) {
            $self->gameActionCrud($gameKey, $input);
        } else {
            $self->setSelectedAction($gameKey);
        }
}


sub setSelectedAction {
    my ($self, $gameKey) = @_;
    return $self->SUPER::setSelectedAction(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::GameKey'))) && __PACKAGE__->can('SUPER::setSelectedAction');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Selected GameKey: ")->append($self->{stringUtil}->toString($gameKey))), $self, "setSelectedAction");
        $self->{selectedGameKey} = $gameKey;
        $self->{selectedInput} = $self->{NONE};
        $self->{helpPaintable}->update($self->{selectedGameKey}, $self->{selectedInput});
        $self->{repaintBehavior}->onChangeRepaint($self);
}


# throws Exception
sub gameActionCrud {
    my ($self, $gameKey, $input) = @_;
    return $self->SUPER::gameActionCrud(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::GameKey')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::Input'))) && __PACKAGE__->can('SUPER::gameActionCrud');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Start GameKey: ");
        $stringBuffer->append($self->{stringUtil}->toString($self->{selectedGameKey}));
        $stringBuffer->append(" Input: ");
        $stringBuffer->append($self->{stringUtil}->toString($self->{selectedInput}));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "gameActionCrud");
        if (java::lang::Object::jsame($self->{selectedInput}, $self->{NONE})
            ) {
            my $list = $self->{inputMapping}->getInputMapping()->getMappedInput($self->{selectedGameKey});
            my $isInputAlreadyMappedToSelectedAction = $list->contains($input);
            if ($isInputAlreadyMappedToSelectedAction) {
                $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Already Mapped Input: ")->append($self->{stringUtil}->toString($input))), $self, "gameActionCrud");
                $self->{selectedInput} = $input;
                $self->{helpPaintable}->update($self->{selectedGameKey}, $self->{selectedInput});
                $self->{repaintBehavior}->onChangeRepaint($self);
            } else {
                $self->addNewMapping($gameKey, $input);
            }
        } elsif ($self->{inputMapping}->isDelete($input)) {
            $self->deleteCurrentMapping();
        } else {
            $self->setSelectedAction($gameKey);
        }
}


# throws Exception
sub addNewMapping {
    my ($self, $gameKey, $input) = @_;
    return $self->SUPER::addNewMapping(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::GameKey')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::Input'))) && __PACKAGE__->can('SUPER::addNewMapping');
        my $METHOD_NAME = "addNewMapping";
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $METHOD_NAME);
        my $isInputAlreadyMapped = $self->{inputMapping}->getInputMapping()->isMapped($input);
        if (!($isInputAlreadyMapped) && !($self->{inputMapping}->isSystemInput($input))) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Add Key Mapping : GameKey: ");
            $stringBuffer->append($self->{stringUtil}->toString($self->{selectedGameKey}));
            $stringBuffer->append(" Input: ");
            $stringBuffer->append($self->{stringUtil}->toString($self->{selectedInput}));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $METHOD_NAME);
            $self->{inputMapping}->getInputMapping()->add($self->{selectedGameKey}, $input);
            $self->{selectedInput} = $input;
            $self->update();
        } else {
            $self->{logUtil}->putF("Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to", $self, $METHOD_NAME);
            $self->setSelectedAction($gameKey);
        }
}


# throws Exception
sub deleteCurrentMapping {
    my ($self) = @_;
    return $self->SUPER::deleteCurrentMapping(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::deleteCurrentMapping');
        my $METHOD_NAME = "deleteCurrentMapping";
        my $list = $self->{inputMapping}->getInputMapping()->getMappedInput($self->{selectedGameKey});
        if ($list->size() > 1) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Start GameKey: ");
            $stringBuffer->append("Remove Key Mapping: GameKey: ");
            $stringBuffer->append($self->{stringUtil}->toString($self->{selectedGameKey}));
            $stringBuffer->append(" Input: ");
            $stringBuffer->append($self->{stringUtil}->toString($self->{selectedInput}));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $METHOD_NAME);
            $self->{inputMapping}->getInputMapping()->remove($self->{selectedGameKey}, $self->{selectedInput});
            $self->{selectedInput} = $self->{NONE};
            $self->update();
        } else {
            $self->{logUtil}->putF("Can't Remove Last Key Mapping", $self, $METHOD_NAME);
        }
}


# throws Exception
sub setDefault {
    my ($self) = @_;
    return $self->SUPER::setDefault(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setDefault');
        $self->{inputMapping}->setDefault($self->{abeClientInformation});
        $self->{helpPaintable}->update($self->{NONE}, $self->{NONE});
        $self->{repaintBehavior}->onChangeRepaint($self);
}


# throws Exception
sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        $self->{inputMapping}->update($self->{abeClientInformation});
        $self->{helpPaintable}->update($self->{selectedGameKey}, $self->{selectedInput});
        $self->{repaintBehavior}->onChangeRepaint($self);
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{colorFillPaintable}->paint($graphics);
        $self->{helpPaintable}->paint($graphics);
        $self->{paintable}->paint($graphics);
        $self->SUPER::paint($graphics);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::game::input::GameKey ();
# lazy: use org::allbinary::game::input::GameKeyFactory ();
# lazy: use org::allbinary::game::input::Input ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::game::input::PlatformInputMappingFactory ();
use org::allbinary::game::input::mapping::InputMappingInterface ();
# lazy: use org::allbinary::game::input::mapping::PersistentInputMapping ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::paint::ColorFillBasePaintable ();
# lazy: use org::allbinary::game::paint::ColorFillPaintableFactory ();
# lazy: use org::allbinary::game::paint::help::HelpPaintable ();
# lazy: use org::allbinary::game::paint::help::InputMappingHelpPaintable ();
# lazy: use org::allbinary::graphics::paint::ProcessPaintable ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::displayable::canvas::GameCommandCanvas ();
use org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas ();

1;

