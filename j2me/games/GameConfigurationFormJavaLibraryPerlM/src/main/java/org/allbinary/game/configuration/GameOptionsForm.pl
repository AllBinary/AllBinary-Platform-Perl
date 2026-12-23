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

package org::allbinary::game::configuration::GameOptionsForm;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'org::allbinary::graphics::displayable::screen::CommandForm';


sub _init_fields {
    my ($self) = @_;
    $self->{meUtil} = ($java::lang::Object::jloaded{'org::allbinary::MIDPUtil'} // java::lang::Object::jload('org::allbinary::MIDPUtil'))->getInstance();
}


sub new {
    my ($class, $commandListener, $title, $backgrounBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->addConfiguration();
        my $gameFeatureFormUtil = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFormUtil'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFormUtil'))->getInstance();
        $gameFeatureFormUtil->addChoiceGroup($self, ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureChoiceGroups'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups'))->getExclusiveInstance()->get(), ($javax::microedition::lcdui::Choice::EXCLUSIVE // java::lang::Object::jstatic('javax::microedition::lcdui::Choice', 'EXCLUSIVE')));
        $gameFeatureFormUtil->addChoiceGroup($self, ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureChoiceGroups'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups'))->getMultipleInstance()->get(), ($javax::microedition::lcdui::Choice::MULTIPLE // java::lang::Object::jstatic('javax::microedition::lcdui::Choice', 'MULTIPLE')));
        $self->initCommands($commandListener);
        $self->setItemStateListener(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureItemStateListener'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureItemStateListener'))->new($self));
        $self->addTextFieldsIfSimulated();
    return $self;
}


# throws Exception
sub closeClientInformation {
    my ($self, $abeClientInformation) = @_;
    return $self->SUPER::closeClientInformation(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::closeClientInformation');
        $self->SUPER::close();
        $self->save($abeClientInformation);
}


sub addTextFieldsIfSimulated {
    my ($self) = @_;
    return $self->SUPER::addTextFieldsIfSimulated(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addTextFieldsIfSimulated');
        my $key = ($java::lang::Object::jloaded{'org::allbinary::input::gyro::OrientationData'} // java::lang::Object::jload('org::allbinary::input::gyro::OrientationData'))->getInstance()->{ORIENTATION_SENSOR_INPUT};
        my $hashtable = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureChoiceGroups'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups'))->getExclusiveInstance()->get();
        if (defined($hashtable)) {
            my $listCanBeNull = $hashtable->get($key);
            if (defined($listCanBeNull)) {
                my $list = $listCanBeNull;
                if ($list->contains(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeatureFactory'))->getInstance()->{SIMULATED_ORIENTATION_SENSORS})) {
                    $self->addTextFields();
                }
            }
        }
}


sub addTextFields {
    my ($self) = @_;
    return $self->SUPER::addTextFields(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addTextFields');
        my $hashtable = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationTextInput'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationTextInput'))->getHashtable();
        my $size = $hashtable->size();
        my $objectArray = ($java::lang::Object::jloaded{'org::allbinary::util::HashtableUtil'} // java::lang::Object::jload('org::allbinary::util::HashtableUtil'))->getInstance()->getKeysAsArray($hashtable);
        my $gameConfigurationTextInput = undef;
        my $textField = undef;
        for (my $index = 0; $index < $size; $index++) {
            $gameConfigurationTextInput = $hashtable->get($objectArray->[$index]);
            $textField = 'javax::microedition::lcdui::TextField'->new($gameConfigurationTextInput->getLabel(), $gameConfigurationTextInput->getText(), 30, ($javax::microedition::lcdui::TextField::ANY // java::lang::Object::jstatic('javax::microedition::lcdui::TextField', 'ANY')));
            $self->{meUtil}->appendItem($self, $textField);
        }
}


sub addConfiguration {
    my ($self) = @_;
    return $self->SUPER::addConfiguration(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addConfiguration');
        my $METHOD_NAME = "addConfiguration";
        my $NAME = "Name: ";
        my $list = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationSingleton'))->getInstance()->getOptionsBasicArrayList();
        my $GAUGE_CHANGE = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::command::MyCommandsFactory'} // java::lang::Object::jload('org::allbinary::graphics::displayable::command::MyCommandsFactory'))->getInstance()->{GAUGE_CHANGE};
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $size = $list->size();
        my $gameConfiguration = undef;
        my $gauge = undef;
        for (my $index = 0; $index < $size; $index++) {
            $gameConfiguration = $list->{objectArray}->[$index];
            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append($NAME)->append(java::lang::Object::jstring($gameConfiguration))), $self, $METHOD_NAME);
            $gauge = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationGauge'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationGauge'))->new($gameConfiguration);
            $gauge->setDefaultCommand($GAUGE_CHANGE);
            $gauge->setItemCommandListener(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureItemCommandListener'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureItemCommandListener'))->new($self));
            $self->{meUtil}->appendItem($self, $gauge);
        }
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
        my $gameCommandsFactory = ($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance();
        $self->removeAllCommands();
        $self->addCommand($gameCommandsFactory->{CLOSE_OPTIONS});
        $self->addCommand($gameCommandsFactory->{DEFAULT_OPTIONS});
        $self->setCommandListener($cmdListener);
}


# throws Exception
sub save {
    my ($self, $abeClientInformation) = @_;
    return $self->SUPER::save(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::save');
        my $size = $self->size();
        my $item = undef;
        for (my $index = 0; $index < $size; $index++) {
            $item = $self->get($index);
            if ((Scalar::Util::blessed($item) && $item->isa('org::allbinary::game::configuration::GameConfigurationGauge'))) {
                ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationUtil'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationUtil'))->getInstance()->update($item);
            } elsif ((Scalar::Util::blessed($item) && $item->isa('javax::microedition::lcdui::TextField'))) {
                ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationTextInput'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationTextInput'))->update($item);
            }
        }
        ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationUtil'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationUtil'))->getInstance()->updateCompetitionValue();
        my $hashtable = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
        my $SCALE = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()->{SCALE};
        $hashtable->put($SCALE->getName(), ("" . (int($SCALE->getValue() // java::lang::Object::jnpe()))));
        my $keyValuePersistance = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton'))->getInstance();
        $keyValuePersistance->clear();
        $keyValuePersistance->loadAll($abeClientInformation);
        my $list = $keyValuePersistance->getIds();
        $keyValuePersistance->save($abeClientInformation, $hashtable);
        my $size2 = $list->size();
        my $integer = undef;
        for (my $index = 0; $index < $size2; $index++) {
            $integer = $list->{objectArray}->[$index];
            $keyValuePersistance->delete($abeClientInformation, int($integer // java::lang::Object::jnpe()));
        }
}

use java::lang::Object ();
use javax::microedition::lcdui::Choice ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Item ();
use javax::microedition::lcdui::TextField ();
# lazy: use org::allbinary::MIDPUtil ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureChoiceGroups ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFormUtil ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureItemCommandListener ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureItemStateListener ();
# lazy: use org::allbinary::game::configuration::feature::SensorFeatureFactory ();
# lazy: use org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton ();
# lazy: use org::allbinary::game::configuration::persistance::KeyValuePersistance ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::displayable::command::MyCommandsFactory ();
use org::allbinary::graphics::displayable::screen::CommandForm ();
# lazy: use org::allbinary::input::gyro::OrientationData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::HashtableUtil ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::configuration::GameConfigurationTextInput ();
# lazy: use org::allbinary::game::configuration::GameConfigurationSingleton ();
# lazy: use org::allbinary::game::configuration::GameConfigurationGauge ();
# lazy: use org::allbinary::game::configuration::GameConfigurationUtil ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();

1;

