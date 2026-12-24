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

package org::allbinary::game::configuration::persistance::BasicPersitance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{persistanceStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::PersistanceStrings'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::PersistanceStrings'))->getInstance();
    $self->{platformRecordIdUtil} = ($java::lang::Object::jloaded{'org::allbinary::persistance::PlatformRecordIdUtil'} // java::lang::Object::jload('org::allbinary::persistance::PlatformRecordIdUtil'))->getInstance();
    $self->{recordId} = undef unless exists $self->{recordId};
    $self->{valueList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{idList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class, $recordId) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{recordId} = $recordId;
    return $self;
}


# throws Exception
sub deleteRecoreStore {
    my ($self, $abeClientInformation) = @_;
        ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->deleteRecordStore($self->getRecordId($abeClientInformation));
}


# throws Exception
sub deleteAll {
    my ($self, $abeClientInformation) = @_;
        my $size = $self->{idList}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $integer = $self->{idList}->{objectArray}->[$index];
            $self->delete($abeClientInformation, int($integer // java::lang::Object::jnpe()));
        }
        $self->clear();
}


# throws Exception
sub delete {
    my ($self, $abeClientInformation, $deleteId) = @_;
        my $recordStore = ($org::allbinary::game::configuration::persistance::NullRecordStore::NULL_RECORD_STORE // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordStore', 'NULL_RECORD_STORE'));
        try {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{persistanceStrings}->{DELETING_WITH_ID})->appendint($deleteId)), $self, $self->{commonStrings}->{delete});
            $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($abeClientInformation), 1);
            $recordStore->deleteRecord($deleteId);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }} finally {
            if (defined($recordStore)) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($self->{persistanceStrings}->{CLOSING_RECORDSTORE}, $self, $self->{commonStrings}->{delete});
                $recordStore->closeRecordStore();
            }
        }
}


sub getRecordId {
    my ($self, $abeClientInformation) = @_;
        return $self->{platformRecordIdUtil}->getRecordId($abeClientInformation, $self->{recordId});
}


sub getList {
    my ($self) = @_;
        return $self->{valueList};
}


sub getIds {
    my ($self) = @_;
        return $self->{idList};
}


sub clear {
    my ($self) = @_;
        $self->{valueList}->clear();
        $self->{idList}->clear();
}

use java::lang::Object ();
# lazy: use javax::microedition::rms::RecordStore ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::persistance::PlatformRecordIdUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::game::configuration::persistance::PersistanceStrings ();
use org::allbinary::game::configuration::persistance::NullRecordStore ();

1;

