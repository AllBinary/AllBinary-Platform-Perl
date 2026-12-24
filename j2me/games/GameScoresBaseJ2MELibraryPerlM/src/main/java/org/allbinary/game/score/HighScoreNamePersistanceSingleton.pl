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

package org::allbinary::game::score::HighScoreNamePersistanceSingleton;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::score::HighScoreNamePersistanceSingleton'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{platformRecordIdUtil} = ($java::lang::Object::jloaded{'org::allbinary::persistance::PlatformRecordIdUtil'} // java::lang::Object::jload('org::allbinary::persistance::PlatformRecordIdUtil'))->getInstance();
    $self->{RECORD_ID} = "_SN";
    $self->{name} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{nameBasicArrayList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::score::HighScoreNamePersistanceSingleton::SINGLETON;
}


sub clear {
    my ($self) = @_;
        $self->{name} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


# throws Exception
sub deleteAll {
    my ($self, $abeClientInformation, $gameInfo) = @_;
        my $size = $self->{nameBasicArrayList}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $integer = $self->{nameBasicArrayList}->{objectArray}->[$index];
            $self->delete($abeClientInformation, $gameInfo, int($integer // java::lang::Object::jnpe()));
        }
        $self->clear();
}


sub getRecordId {
    my ($self, $abeClientInformation) = @_;
        return $self->{platformRecordIdUtil}->getRecordId($abeClientInformation, $self->{RECORD_ID});
}


# throws Exception
sub delete {
    my ($self, $abeClientInformation, $gameInfo, $deleteId) = @_;
        my $recordStore = ($org::allbinary::game::configuration::persistance::NullRecordStore::NULL_RECORD_STORE // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordStore', 'NULL_RECORD_STORE'));
        try {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Deleting: ")->appendint($deleteId)), $self, $self->{commonStrings}->{delete});
            $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($abeClientInformation), 1);
            $recordStore->deleteRecord($deleteId);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }} finally {
            if (defined($recordStore)) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Closing RecordStore", $self, $self->{commonStrings}->{delete});
                $recordStore->closeRecordStore();
            }
        }
}


sub getIds {
    my ($self) = @_;
        return $self->{nameBasicArrayList};
}


sub load {
    my ($self, $abeClientInformation, $gameInfo) = @_;
        my $recordStore = ($org::allbinary::game::configuration::persistance::NullRecordStore::NULL_RECORD_STORE // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordStore', 'NULL_RECORD_STORE'));
        try {
            if ((do { my $jc = $self->{name}; $jc } // "\x{110000}") eq (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING} // "\x{110000}")) {
                my $LOADING_ID = "Loading id: ";
                $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($abeClientInformation), 1);
                my $recordEnum = $recordStore->enumerateRecords(($org::allbinary::game::configuration::persistance::NullRecordFilter::NULL_RECORD_FILTER // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordFilter', 'NULL_RECORD_FILTER')), ($org::allbinary::game::configuration::persistance::NullRecordComparator::NULL_RECORD_COMPARATOR // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordComparator', 'NULL_RECORD_COMPARATOR')), 1);
                my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
                my $recordAsBytes = undef;
                my $byteArrayInputStream = undef;
                my $inputStream = undef;
                while ($recordEnum->hasNextElement()) {
                    my $id = $recordEnum->nextRecordId();
                    $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($LOADING_ID)->appendint($id)), $self, $self->{commonStrings}->{LOAD});
                    $recordAsBytes = $self->{tsUtil}->getRecord($recordStore, $id);
                    $byteArrayInputStream = 'java::io::ByteArrayInputStream'->new($recordAsBytes);
                    $inputStream = 'java::io::DataInputStream'->new($byteArrayInputStream);
                    while ($inputStream->available() > 0) {
                        $self->{name} = $inputStream->readUTF();
                    }
                    $self->{nameBasicArrayList}->add($smallIntegerSingletonFactory->getAt($id));
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->save($abeClientInformation, $gameInfo, $self->{name});
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{commonStrings}->{EXCEPTION_LABEL})->append(($java::lang::Object::jloaded{'org::allbinary::logic::java::exception::ExceptionUtil'} // java::lang::Object::jload('org::allbinary::logic::java::exception::ExceptionUtil'))->getInstance()->getStackTrace($e))), $self, $self->{commonStrings}->{LOAD});
            } else { die $jexception; }} finally {
            try {
                if (defined($recordStore)) {
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Closing RecordStore", $self, $self->{commonStrings}->{LOAD});
                    $recordStore->closeRecordStore();
                }
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('javax::microedition::rms::RecordStoreException')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{LOAD}, $e);
                } else { die $jexception; }
        }
        }
        return $self->{name};
}


sub save {
    my ($self, $abeClientInformation, $gameInfo, $name) = @_;
        my $recordStore = ($org::allbinary::game::configuration::persistance::NullRecordStore::NULL_RECORD_STORE // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordStore', 'NULL_RECORD_STORE'));
        try {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Saving: ")->append($name)), $self, $self->{commonStrings}->{SAVE});
            $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($abeClientInformation), 1);
            my $byteArrayOutputStream = 'java::io::ByteArrayOutputStream'->new();
            my $outputStream = 'java::io::DataOutputStream'->new($byteArrayOutputStream);
            $outputStream->writeUTF($name);
            my $savedGameBytes = $byteArrayOutputStream->toByteArray();
            $recordStore->addRecord($savedGameBytes, 0, scalar(@{$savedGameBytes}));
            $self->{name} = $name;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{SAVE}, $e);
            } else { die $jexception; }} finally {
            try {
                if (defined($recordStore)) {
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Closing RecordStore", $self, $self->{commonStrings}->{SAVE});
                    $recordStore->closeRecordStore();
                }
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('javax::microedition::rms::RecordStoreException')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{SAVE}, $e);
                } else { die $jexception; }
        }
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::ByteArrayInputStream ();
use java::io::ByteArrayOutputStream ();
use java::io::DataInputStream ();
use java::io::DataOutputStream ();
# lazy: use javax::microedition::rms::RecordEnumeration ();
# lazy: use javax::microedition::rms::RecordStore ();
# lazy: use javax::microedition::rms::RecordStoreException ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::GameInfo ();
use org::allbinary::game::configuration::persistance::NullRecordComparator ();
use org::allbinary::game::configuration::persistance::NullRecordFilter ();
use org::allbinary::game::configuration::persistance::NullRecordStore ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::java::exception::ExceptionUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::persistance::PlatformRecordIdUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

