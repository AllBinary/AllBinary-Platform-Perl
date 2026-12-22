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

#GameInputPersistanceLibrary
package org::allbinary::game::input::InputPersistance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::configuration::persistance::BasicPersitance';


sub _init_fields {
    my ($self) = @_;
    $self->{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
    $self->{hashtableUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::HashtableUtil'} // java::lang::Object::jload('org::allbinary::util::HashtableUtil'))->getInstance();
}


sub new {
    my ($class, $name) = @_;
    my $self = $class->SUPER::new($name);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub loadAll {
    my ($self, $abeClientInformation) = @_;
    return $self->SUPER::loadAll(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::loadAll');
        my $recordStore = ($org::allbinary::game::configuration::persistance::NullRecordStore::NULL_RECORD_STORE // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordStore', 'NULL_RECORD_STORE'));
        try {
            $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($abeClientInformation), 1);
            my $recordEnum = $recordStore->enumerateRecords(($org::allbinary::game::configuration::persistance::NullRecordFilter::NULL_RECORD_FILTER // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordFilter', 'NULL_RECORD_FILTER')), ($org::allbinary::game::configuration::persistance::NullRecordComparator::NULL_RECORD_COMPARATOR // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordComparator', 'NULL_RECORD_COMPARATOR')), 1);
            my $gameActionInputId = 0;
            my $inputId = 0;
            my $gameActionInput = undef;
            my $input = undef;
            my $hashtable = undef;
            my $gameKeyFactory = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKeyMappingFactory'} // java::lang::Object::jload('org::allbinary::game::input::GameKeyMappingFactory'))->getInstance();
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            my $inputFactory = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance();
            my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
            my $stdUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance();
            my $recordAsBytes = undef;
            my $byteArrayInputStream = undef;
            my $inputStream = undef;
            while ($recordEnum->hasNextElement()) {
                my $id = $recordEnum->nextRecordId();
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer->append($self->{persistanceStrings}->{LOADING_ID})->appendint($id)), $self, $self->{persistanceStrings}->{LOAD_ALL});
                $recordAsBytes = $self->{tsUtil}->getRecord($recordStore, $id);
                if (defined($recordAsBytes)) {
                    $byteArrayInputStream = 'java::io::ByteArrayInputStream'->new($recordAsBytes);
                    $inputStream = 'java::io::DataInputStream'->new($byteArrayInputStream);
                    $hashtable = $stdUtil->createHashtable();
                    my $value = 0;
                    while ($inputStream->available() > 0) {
                        my $gameActionInputIdAsString = $inputStream->readUTF();
                        $value = java::lang::Object::jparse_int($gameActionInputIdAsString);
                        $gameActionInputId = $value;
                        $inputStream->readUTF();
                        $value = java::lang::Object::jparse_int($inputStream->readUTF());
                        $inputId = $value;
                        $gameActionInput = $gameKeyFactory->getGameKey((((($gameActionInputId) & 4294967295) ^ 2147483648) - 2147483648));
                        $input = $inputFactory->getInstanceById((((($inputId) & 4294967295) ^ 2147483648) - 2147483648));
                        if (java::lang::Object::jsame($input, $inputFactory->{NO_INPUT})
             || !defined($gameActionInput)) {
                            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                            if (java::lang::Object::jsame($input, $inputFactory->{NO_INPUT})
            ) {
                                $stringBuffer->append($self->{persistanceStrings}->{ERROR_LOADING_ID});
                                $stringBuffer->appendlong($inputId);
                                $stringBuffer->append($self->{persistanceStrings}->{GAME_ACTION_INPUT});
                                $stringBuffer->appendlong($gameActionInputId);
                                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($stringBuffer), $self, $self->{persistanceStrings}->{LOAD_ALL});
                            }
                            if (!defined($gameActionInput)) {
                                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                                $stringBuffer->append($self->{persistanceStrings}->{ERROR_LOADING});
                                $stringBuffer->appendlong($gameActionInputId);
                                $stringBuffer->append($self->{persistanceStrings}->{ID});
                                $stringBuffer->appendlong($inputId);
                                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($stringBuffer), $self, $self->{persistanceStrings}->{LOAD_ALL});
                            }
                        } else {
                        }
                        $hashtable->put($input, $gameActionInput);
                    }
                    $self->{valueList}->add($hashtable);
                    $self->{idList}->add($smallIntegerSingletonFactory->getAt($id));
                } else {
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }} finally {
            if (defined($recordStore)) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($self->{persistanceStrings}->{CLOSING_RECORDSTORE}, $self, $self->{persistanceStrings}->{LOAD_ALL});
                $recordStore->closeRecordStore();
            }
        }
}


# throws Exception
sub save {
    my ($self, $abeClientInformation, $hashtable) = @_;
    return $self->SUPER::save(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::ABHashtable'))) && __PACKAGE__->can('SUPER::save');
        my $recordStore = ($org::allbinary::game::configuration::persistance::NullRecordStore::NULL_RECORD_STORE // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordStore', 'NULL_RECORD_STORE'));
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($stringBuffer->append($self->{persistanceStrings}->{SAVING})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($hashtable))), $self, $self->{commonStrings}->{SAVE});
            $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($abeClientInformation), 1);
            my $byteArrayOutputStream = 'java::io::ByteArrayOutputStream'->new();
            my $outputStream = 'java::io::DataOutputStream'->new($byteArrayOutputStream);
            my $gameActionInput = undef;
            my $list = undef;
            my $input = undef;
            my $savedGameBytes = undef;
            my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
            my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
            my $inputObjectArray = $self->{hashtableUtil}->getKeysAsArray($hashtable);
            my $size = scalar(@{$inputObjectArray});
            for (my $index = 0; $index < $size; $index++) {
                $gameActionInput = $inputObjectArray->[$index];
                $list = $hashtable->get($inputObjectArray->[$index]);
                for (my $index2 = 0; $index2 < $list->size(); $index2++) {
                    my $gameActionInputIdAsString = java::lang::Object::jstring($smallIntegerSingletonFactory->getAt($gameActionInput->getId()));
                    $outputStream->writeUTF($gameActionInputIdAsString);
                    $outputStream->writeUTF($commonSeps->{EQUALS});
                    $input = $list->{objectArray}->[$index2];
                    my $inputIdAsString = java::lang::Object::jstring($smallIntegerSingletonFactory->getAt($input->getId()));
                    $outputStream->writeUTF($inputIdAsString);
                }
            }
            $savedGameBytes = $byteArrayOutputStream->toByteArray();
            $recordStore->addRecord($savedGameBytes, 0, scalar(@{$savedGameBytes}));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }} finally {
            if (defined($recordStore)) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($self->{persistanceStrings}->{CLOSING_RECORDSTORE}, $self, $self->{commonStrings}->{SAVE});
                $recordStore->closeRecordStore();
            }
        }
}

use java::lang::Object ();
use java::io::ByteArrayInputStream ();
use java::io::ByteArrayOutputStream ();
use java::io::DataInputStream ();
use java::io::DataOutputStream ();
# lazy: use javax::microedition::rms::RecordEnumeration ();
# lazy: use javax::microedition::rms::RecordStore ();
# lazy: use org::allbinary::TsUtil ();
use org::allbinary::game::configuration::persistance::BasicPersitance ();
use org::allbinary::game::configuration::persistance::NullRecordComparator ();
use org::allbinary::game::configuration::persistance::NullRecordFilter ();
use org::allbinary::game::configuration::persistance::NullRecordStore ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::HashtableUtil ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::input::GameKeyMappingFactory ();
# lazy: use org::allbinary::game::input::InputFactory ();

1;

