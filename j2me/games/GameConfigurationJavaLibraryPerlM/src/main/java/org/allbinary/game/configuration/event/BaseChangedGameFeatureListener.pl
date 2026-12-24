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

package org::allbinary::game::configuration::event::BaseChangedGameFeatureListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::configuration::event::GameFeatureListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{gameFeatureUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureUtil'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureUtil'))->getInstance();
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{changed} = 1;
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub onEvent {
    my ($self, $eventObject) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{NOT_IMPLEMENTED}, $self);
}


sub onGameFeatureChange {
    my ($self, $gameFeatureEvent) = @_;
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{gameFeatureUtil}->{GAME_FEATURE_CHANGED})->append($gameFeatureEvent->getWhatChanged())), $self, $self->{gameFeatureUtil}->{ON_GAME_FEATURE_CHANGE});
        $self->{list}->add($gameFeatureEvent->getGameOption());
        $self->setChanged(1);
}


sub add {
    my ($self, $gameFeature) = @_;
        $self->{list}->add($gameFeature);
}


sub remove {
    my ($self, $gameFeature) = @_;
        $self->{list}->remove($gameFeature);
}


sub setChanged {
    my ($self, $initialized) = @_;
        $self->{changed} = $initialized;
        if (!($self->isChanged())) {
            $self->{list}->clear();
        }
}


sub isChangedFeature {
    my ($self, $gameFeature) = @_;
        my $isChanged = $self->{list}->contains($gameFeature);
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("GameFeature: ");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($gameFeature));
        $stringBuffer->append(" isFeature: ");
        $stringBuffer->appendboolean(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature($gameFeature));
        $stringBuffer->append(" isChanged: ");
        $stringBuffer->appendboolean($isChanged);
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "isChanged");
        return $isChanged;
}


sub isChanged {
    my ($self) = @_;
        return $self->{changed};
}

use java::lang::Object ();
# lazy: use org::allbinary::game::configuration::feature::Feature ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureUtil ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::game::configuration::event::GameFeatureListenerInterface ();

1;

