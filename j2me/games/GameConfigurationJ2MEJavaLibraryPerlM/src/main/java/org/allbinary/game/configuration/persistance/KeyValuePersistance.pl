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

package org::allbinary::game::configuration::persistance::KeyValuePersistance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::configuration::persistance::BasicPersitance';


sub _init_fields {
    my ($self) = @_;
    $self->{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
}


sub new {
    my ($class, $recordId) = @_;
    my $self = $class->SUPER::new($recordId);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub loadAll {
    my ($self, $abeClientInformation) = @_;
    return $self->SUPER::loadAll(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::loadAll');
        $self->loadAllSize($abeClientInformation, 1);
}


# throws Exception
sub loadAllSize {
    my ($self, $abeClientInformation, $size) = @_;
    return $self->SUPER::loadAllSize(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::loadAllSize');
        my $recordStore = ($org::allbinary::game::configuration::persistance::NullRecordStore::NULL_RECORD_STORE // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordStore', 'NULL_RECORD_STORE'));
        try {
            $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($abeClientInformation), 1);
            my $recordEnum = $recordStore->enumerateRecords(($org::allbinary::game::configuration::persistance::NullRecordFilter::NULL_RECORD_FILTER // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordFilter', 'NULL_RECORD_FILTER')), ($org::allbinary::game::configuration::persistance::NullRecordComparator::NULL_RECORD_COMPARATOR // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordComparator', 'NULL_RECORD_COMPARATOR')), 1);
            my $hashtable = undef;
            my $name = undef;
            my $value = undef;
            my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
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
                    $hashtable = ($java::lang::Object::jloaded{'org::allbinary::util::ABHashtable'} // java::lang::Object::jload('org::allbinary::util::ABHashtable'))->new();
                    for (my $index = 0; $index < $size; $index++) {
                        $name = $inputStream->readUTF();
                        $inputStream->readUTF();
                        $value = $inputStream->readUTF();
                        $hashtable->put($name, $value);
                    }
                    $self->{valueList}->add($hashtable);
                    $self->{idList}->add($smallIntegerSingletonFactory->getAt($id));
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
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{persistanceStrings}->{SAVING})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($hashtable))), $self, $self->{commonStrings}->{SAVE});
            $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($abeClientInformation), 1);
            my $byteArrayOutputStream = 'java::io::ByteArrayOutputStream'->new();
            my $outputStream = 'java::io::DataOutputStream'->new($byteArrayOutputStream);
            my $value = undef;
            my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
            my $objectArray = ($java::lang::Object::jloaded{'org::allbinary::util::HashtableUtil'} // java::lang::Object::jload('org::allbinary::util::HashtableUtil'))->getInstance()->getKeysAsArray($hashtable);
            my $anyType = undef;
            my $size = scalar(@{$objectArray});
            for (my $index = 0; $index < $size; $index++) {
                $outputStream->writeUTF($objectArray->[$index]);
                $outputStream->writeUTF($commonSeps->{EQUALS});
                $anyType = $objectArray->[$index];
                $value = $hashtable->get($anyType);
                $outputStream->writeUTF($value);
            }
            my $tsUtil = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
            my $savedGameBytes = $tsUtil->getByteArray(java::lang::Object::jstring($byteArrayOutputStream));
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


sub get {
    my ($self, $index) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::get');
        my $hashtable = $self->{valueList}->{objectArray}->[$index];
        return $hashtable;
}

use java::lang::Object ();
use java::io::ByteArrayInputStream ();
use java::io::ByteArrayOutputStream ();
use java::io::DataInputStream ();
use java::io::DataOutputStream ();
# lazy: use javax::microedition::rms::RecordEnumeration ();
# lazy: use javax::microedition::rms::RecordStore ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::HashtableUtil ();
use org::allbinary::game::configuration::persistance::BasicPersitance ();
use org::allbinary::game::configuration::persistance::NullRecordStore ();
use org::allbinary::game::configuration::persistance::NullRecordFilter ();
use org::allbinary::game::configuration::persistance::NullRecordComparator ();

1;

