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
package org::allbinary::game::input::InputPersistance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::configuration::persistance::BasicPersitance';


sub _init_fields {
    my ($self) = @_;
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
        my $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($abeClientInformation), 1);
        my $recordEnum = $recordStore->enumerateRecords(($org::allbinary::game::configuration::persistance::NullRecordFilter::NULL_RECORD_FILTER // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordFilter', 'NULL_RECORD_FILTER')), ($org::allbinary::game::configuration::persistance::NullRecordComparator::NULL_RECORD_COMPARATOR // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordComparator', 'NULL_RECORD_COMPARATOR')), 1);
        my $hashtable = undef;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        my $id = 0;
        while ($recordEnum->hasNextElement()) {
            $id = $recordEnum->nextRecordId();
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer->append($self->{persistanceStrings}->{LOADING_ID})->appendint($id)), $self, $self->{persistanceStrings}->{LOAD_ALL});
            $hashtable = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
            $self->{valueList}->add($hashtable);
            $self->{idList}->add($smallIntegerSingletonFactory->getAt($id));
        }
        $recordStore->closeRecordStore();
}


# throws Exception
sub save {
    my ($self, $abeClientInformation, $hashtable) = @_;
    return $self->SUPER::save(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::ABHashtable'))) && __PACKAGE__->can('SUPER::save');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{persistanceStrings}->{NOT_SAVING})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($hashtable))), $self, $self->{commonStrings}->{SAVE});
        my $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($abeClientInformation), 1);
        my $gameActionInput = undef;
        my $list = undef;
        my $input = undef;
        my $inputObjectArray = $self->{hashtableUtil}->getKeysAsArray($hashtable);
        my $size = scalar(@{$inputObjectArray});
        for (my $index = 0; $index < $size; $index++) {
            $gameActionInput = $inputObjectArray->[$index];
            $list = $hashtable->get($inputObjectArray->[$index]);
            for (my $index2 = 0; $index2 < $list->size(); $index2++) {
                $input = $list->get($index2);
            }
        }
        $recordStore->closeRecordStore();
}

use java::lang::Object ();
# lazy: use javax::microedition::rms::RecordEnumeration ();
# lazy: use javax::microedition::rms::RecordStore ();
use org::allbinary::game::configuration::persistance::BasicPersitance ();
use org::allbinary::game::configuration::persistance::NullRecordComparator ();
use org::allbinary::game::configuration::persistance::NullRecordFilter ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::HashtableUtil ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();

1;

