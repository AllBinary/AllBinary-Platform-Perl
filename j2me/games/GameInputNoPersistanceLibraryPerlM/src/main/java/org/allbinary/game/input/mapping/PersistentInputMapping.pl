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

#GameInputNoPersistanceLibrary
package org::allbinary::game::input::mapping::PersistentInputMapping;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{enumerationUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::EnumerationUtil'} // java::lang::Object::jload('org::allbinary::util::EnumerationUtil'))->getInstance();
    $self->{inputMapping} = ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::InputToGameKeyMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::InputToGameKeyMapping'))->new();
    $self->{inputMappingEventListenerInterface} = ($org::allbinary::game::input::mapping::event::NullInputMappingEventListener::NULL_INPUT_MAPPING_EVENT_LISTENER // java::lang::Object::jstatic('org::allbinary::game::input::mapping::event::NullInputMappingEventListener', 'NULL_INPUT_MAPPING_EVENT_LISTENER'));
    $self->{inputPersistance} = undef unless exists $self->{inputPersistance};
    $self->{inputMappingEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::event::InputMappingEvent'} // java::lang::Object::jload('org::allbinary::game::input::mapping::event::InputMappingEvent'))->new($self);
}


sub getNullInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::input::mapping::PersistentInputMapping::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::input::mapping::PersistentInputMapping::instance = 'org::allbinary::game::input::mapping::PersistentInputMapping'->new(($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::GamePersistanceStrings'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::GamePersistanceStrings'))->getInstance()->{SAVED_INPUT_CONFIGURATION_RECORD_ID});
        }
        return $org::allbinary::game::input::mapping::PersistentInputMapping::instance;
}


sub new {
    my ($class, $name) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{inputPersistance} = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputPersistance'} // java::lang::Object::jload('org::allbinary::game::input::InputPersistance'))->new($name);
    return $self;
}


sub getTotalMapped {
    my ($self) = @_;
        return $self->getInputMapping()->getHashtable()->size();
}


sub isDefaultNew {
    my ($self) = @_;
        return 0;
}


sub getDefault {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::InputToGameKeyMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::InputToGameKeyMapping'))->getNullInstance();
}


# throws Exception
sub setDefault {
    my ($self, $abeClientInformation) = @_;
        $self->getInputMapping()->removeAll();
        $self->getInputMapping()->addMapping($self->getDefault());
        $self->save($abeClientInformation);
}


# throws Exception
sub update {
    my ($self, $abeClientInformation) = @_;
        $self->{inputPersistance}->deleteAll($abeClientInformation);
        $self->save($abeClientInformation);
}


# throws Exception
sub save {
    my ($self, $abeClientInformation) = @_;
        $self->{inputPersistance}->save($abeClientInformation, $self->getInputMapping()->getHashtable());
        $self->{inputMappingEvent}->setInputToGameKeyMapping($self->getInputMapping());
        if (defined($self->getInputMappingEventListenerInterface())) {
            $self->getInputMappingEventListenerInterface()->onInputMappingEvent($self->{inputMappingEvent});
        }
}


# throws Exception
sub init {
    my ($self, $abeClientInformation) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{INIT});
        try {
            $self->{inputPersistance}->loadAll($abeClientInformation);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{INIT}, $e);
            $self->{inputPersistance}->deleteRecoreStore($abeClientInformation);
            $self->setDefault($abeClientInformation);
            $self->{inputPersistance}->loadAll($abeClientInformation);
            } else { die $jexception; }}
        my $list = $self->{inputPersistance}->getList();
        my $totalMappedTo = 0;
        my $size = $list->size();
        my $hashtable = undef;
        my $enumeration = undef;
        my $mappedToInput = undef;
        my $gameActionInput = undef;
        for (my $index = 0; $index < $size; $index++) {
            $hashtable = $list->{objectArray}->[$index];
            $enumeration = $hashtable->keys();
            while ($self->{enumerationUtil}->hasMoreElements($enumeration)) {
                $mappedToInput = $self->{enumerationUtil}->nextElement($enumeration);
                $gameActionInput = $hashtable->get($mappedToInput);
                (++$totalMappedTo > 2147483647 && ($totalMappedTo = -2147483648));
                $self->getInputMapping()->add($gameActionInput, $mappedToInput);
            }
        }
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("End - Total Loaded Keys Mapped: ");
        $stringBuffer->appendint($self->getTotalMapped());
        $stringBuffer->append(" to: ");
        $stringBuffer->appendint($totalMappedTo);
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{INIT});
}


sub setInputMappingEventListenerInterface {
    my ($self, $inputMappingEventListenerInterface) = @_;
        $self->{inputMappingEventListenerInterface} = $inputMappingEventListenerInterface;
}


sub getInputMappingEventListenerInterface {
    my ($self) = @_;
        return $self->{inputMappingEventListenerInterface};
}


sub getInputMapping {
    my ($self) = @_;
        return $self->{inputMapping};
}


# throws Exception
sub isDelete {
    my ($self, $input) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub isSystemInput {
    my ($self, $input) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::Enumeration ();
# lazy: use org::allbinary::game::configuration::persistance::GamePersistanceStrings ();
# lazy: use org::allbinary::game::input::Input ();
# lazy: use org::allbinary::game::input::InputPersistance ();
# lazy: use org::allbinary::game::input::mapping::event::InputMappingEvent ();
# lazy: use org::allbinary::game::input::mapping::event::InputMappingEventListenerInterface ();
use org::allbinary::game::input::mapping::event::NullInputMappingEventListener ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::EnumerationUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::input::mapping::InputToGameKeyMapping ();

1;

