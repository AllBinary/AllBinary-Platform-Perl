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

package org::allbinary::game::configuration::feature::GameFeatureFormUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::configuration::feature::GameFeatureFormUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{meUtil} = ($java::lang::Object::jloaded{'org::allbinary::MIDPUtil'} // java::lang::Object::jload('org::allbinary::MIDPUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::configuration::feature::GameFeatureFormUtil::instance;
}


sub getChoiceGroup {
    my ($self, $hashtable, $name, $option) = @_;
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $choiceGroup = ($java::lang::Object::jloaded{'javax::microedition::lcdui::ChoiceGroup'} // java::lang::Object::jload('javax::microedition::lcdui::ChoiceGroup'))->new($name, $option, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getArrayInstance(), ($javax::microedition::lcdui::NullImage::NULL_IMAGE_ARRAY // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE_ARRAY')));
        my $list = $hashtable->get($name);
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $ADD_CHOICE = ": Adding Choice: ";
        my $GET_CHOICE_GROUP = "getChoiceGroup";
        my $size = $list->size();
        for (my $index = 0; $index < $size; $index++) {
            my $gameFeature = $list->{objectArray}->[$index];
            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append($name)->append($ADD_CHOICE)->append(java::lang::Object::jstring($gameFeature))), $self, $GET_CHOICE_GROUP);
            $choiceGroup->append(java::lang::Object::jstring($gameFeature), ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')));
            if ($features->isFeature($gameFeature)) {
                $choiceGroup->setSelectedIndex($index, 1);
            }
        }
        return $choiceGroup;
}


sub addChoiceGroup {
    my ($self, $form, $hashtable, $option) = @_;
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $ADDING_CHOICE_GROUP = "Adding Choice Group: ";
        my $ADD_CHOICE_GROUP = "addChoiceGroup";
        my $size = $hashtable->size();
        my $objectArray = ($java::lang::Object::jloaded{'org::allbinary::util::HashtableUtil'} // java::lang::Object::jload('org::allbinary::util::HashtableUtil'))->getInstance()->getKeysAsArray($hashtable);
        my $name = undef;
        for (my $index = 0; $index < $size; $index++) {
            $name = $objectArray->[$index];
            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append($ADDING_CHOICE_GROUP)->append($name)), $self, $ADD_CHOICE_GROUP);
            $self->{meUtil}->appendItem($form, $self->getChoiceGroup($hashtable, $name, $option));
        }
}


# throws Exception
sub setDefault {
    my ($self, $form) = @_;
        my $size = $form->size();
        for (my $index = 0; $index < $size; $index++) {
            my $item = $form->get($index);
            if ((Scalar::Util::blessed($item) && $item->isa('org::allbinary::game::configuration::GameConfigurationGauge'))) {
                ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationUtil'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationUtil'))->getInstance()->setDefault($item);
            } elsif ((Scalar::Util::blessed($item) && $item->isa('javax::microedition::lcdui::ChoiceGroup'))) {
                ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureUtil'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureUtil'))->getInstance()->setDefault($item);
            }
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::ChoiceGroup ();
# lazy: use javax::microedition::lcdui::Item ();
use javax::microedition::lcdui::NullImage ();
# lazy: use org::allbinary::MIDPUtil ();
# lazy: use org::allbinary::game::configuration::GameConfigurationGauge ();
# lazy: use org::allbinary::game::configuration::GameConfigurationUtil ();
# lazy: use org::allbinary::graphics::displayable::screen::CommandForm ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::HashtableUtil ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureUtil ();

1;

