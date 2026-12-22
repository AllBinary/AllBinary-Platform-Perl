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

package org::allbinary::data::tables::user::address::StreetAddressesEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlBean','org::allbinary::data::tables::user::address::StreetAddressesEntityInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{userName} = undef unless exists $self->{userName};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of StreetAddressesEntity takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::business::init::db::UserDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::UserDbInitInfo'))->new());
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub _new1 {
    my ($class, $userName) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::business::init::db::UserDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::UserDbInitInfo'))->new());
    _init_fields($self);
        # super(...) made $self above
        $self->{userName} = $userName;
    return $self;
}


sub remove {
    my ($self, $index) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::remove');
        try {
            my $whereHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $whereHashMap->put(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $self->{userName});
            $whereHashMap->put(($org::allbinary::business::user::address::StreetAddressData::ID // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'ID')), ("" . ($index)));
            $self->SUPER::deleteWhere($whereHashMap);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, "remove");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "remove", $e);
            }
            } else { die $jexception; }}
}


sub add_j1 {
    my ($self, $address) = @_;
        $self->add($address, ($java::lang::Object::jloaded{'org::allbinary::data::tables::TableDataFactory'} // java::lang::Object::jload('org::allbinary::data::tables::TableDataFactory'))->getInstance()->{INTEGER_MAX_VALUE_STRING});
}


sub add_j2 {
    my ($self, $address, $index) = @_;
        try {
            my $values = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $values->add($index);
            $values->add($self->{userName});
            $values->add(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
            $values->add($address->getName());
            $values->add($address->getStreet());
            $values->add($address->getCity());
            $values->add($address->getState());
            $values->add($address->getCode());
            $values->add($address->getCountry());
            my $calendar = 'java::util::Calendar'->getInstance();
            my $time = ("" . java::lang::Object::jstring($calendar->getTimeInMillis()));
            $values->add($time);
            $self->SUPER::insert($values);
            $self->setDefault($self->getLastId());
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, "add");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "add", $e);
            }
            } else { die $jexception; }}
}

sub add {
    my ($invocant, @arguments) = @_;
    return add_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return add_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::add(@arguments) if __PACKAGE__->can('SUPER::add');
    die "No method add takes " . scalar(@arguments) . " arguments";
}


sub update {
    my ($self, $address) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::address::StreetAddress'))) && __PACKAGE__->can('SUPER::update');
        try {
            my $addressHashMap = $address->toHashMap();
            my $whereKeyValuePairs = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $whereKeyValuePairs->put(($org::allbinary::business::user::address::StreetAddressData::ID // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'ID')), $address->getId());
            $whereKeyValuePairs->put(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $self->{userName});
            $self->SUPER::updateWhere($whereKeyValuePairs, $addressHashMap);
            $self->setDefault($address->getId());
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, "update");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "add", $e);
            }
            } else { die $jexception; }}
}


sub getLastId {
    my ($self) = @_;
    return $self->SUPER::getLastId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLastId');
        return $self->SUPER::getLargestIntegerInColumnWhere(($org::allbinary::business::user::address::StreetAddressData::ID // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'ID')), ($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $self->{userName});
}


sub get_j0 {
    my ($self) = @_;
        try {
            my $streetAddressVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $keyAndValue = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $keyAndValue->put(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $self->{userName});
            my $addressList = $self->SUPER::getRows($keyAndValue);
            my $size = $addressList->size();
            for (my $index = 0; $index < $size; $index++) {
                my $addressHashMap = $addressList->get($index);
                my $streetAddress = ($java::lang::Object::jloaded{'org::allbinary::business::user::address::StreetAddress'} // java::lang::Object::jload('org::allbinary::business::user::address::StreetAddress'))->new($addressHashMap);
                if (defined($streetAddress)) {
                    $streetAddressVector->add($streetAddress);
                }
            }
            return $streetAddressVector;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, $self->{commonStrings}->{GET}, $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub get_j1 {
    my ($self, $index) = @_;
        try {
            my $keyAndValue = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $keyAndValue->put(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $self->{userName});
            $keyAndValue->put(($org::allbinary::business::user::address::StreetAddressData::ID // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'ID')), ("" . ($index)));
            my $addressHashMap = $self->SUPER::getRow($keyAndValue);
            if (defined($addressHashMap)) {
                return ($java::lang::Object::jloaded{'org::allbinary::business::user::address::StreetAddress'} // java::lang::Object::jload('org::allbinary::business::user::address::StreetAddress'))->new($addressHashMap);
            } else {
                return undef;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, $self->{commonStrings}->{GET}, $e);
            }
            return undef;
            } else { die $jexception; }}
}

sub get {
    my ($invocant, @arguments) = @_;
    return get_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return get_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::get(@arguments) if __PACKAGE__->can('SUPER::get');
    die "No method get takes " . scalar(@arguments) . " arguments";
}


sub getDefault {
    my ($self) = @_;
    return $self->SUPER::getDefault(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDefault');
        try {
            my $addressHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            my $updateKeyAndValue = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $updateKeyAndValue->put(($org::allbinary::business::user::address::StreetAddressData::DEFAULT // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'DEFAULT')), ($org::allbinary::business::user::address::StreetAddressData::DEFAULT // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'DEFAULT')));
            $updateKeyAndValue->put(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $self->{userName});
            $addressHashMap = $self->SUPER::getRow($updateKeyAndValue);
            if (defined($addressHashMap)) {
                my $streetAddress = ($java::lang::Object::jloaded{'org::allbinary::business::user::address::StreetAddress'} // java::lang::Object::jload('org::allbinary::business::user::address::StreetAddress'))->new($addressHashMap);
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, "getDefault");
                }
                return $streetAddress;
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $self->{logUtil}->putF("No Default Address Found", $self, "getDefault");
                }
                return undef;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "getDefault", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub setDefault {
    my ($self, $value) = @_;
    return $self->SUPER::setDefault(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDefault');
        try {
            my $updateKeyAndValue = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            my $whereKeyAndValue = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $whereKeyAndValue->put(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $self->{userName});
            my $streetAddress = $self->getDefault();
            if (defined($streetAddress)) {
                $updateKeyAndValue->put(($org::allbinary::business::user::address::StreetAddressData::DEFAULT // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'DEFAULT')), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
                $whereKeyAndValue->put(($org::allbinary::business::user::address::StreetAddressData::ID // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'ID')), $streetAddress->getId());
                $self->SUPER::updateWhere($whereKeyAndValue, $updateKeyAndValue);
            }
            $whereKeyAndValue->put(($org::allbinary::business::user::address::StreetAddressData::ID // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'ID')), $value);
            $updateKeyAndValue->put(($org::allbinary::business::user::address::StreetAddressData::DEFAULT // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'DEFAULT')), ($org::allbinary::business::user::address::StreetAddressData::DEFAULT // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'DEFAULT')));
            $self->SUPER::updateWhere($whereKeyAndValue, $updateKeyAndValue);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, "setDefault");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "setShippingAddress", $e);
            }
            } else { die $jexception; }}
}


sub getUserName {
    my ($self) = @_;
    return $self->SUPER::getUserName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getUserName');
        return $self->{userName};
}


sub createTableStatement {
    my ($self) = @_;
    return $self->SUPER::createTableStatement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTableStatement');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{CREATE_TABLE})->append($self->getTableName())->append($self->{sqlStrings}->{START})->append(($org::allbinary::business::user::address::StreetAddressData::ID // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'ID')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL})->append(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::address::StreetAddressData::DEFAULT // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'DEFAULT')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::address::StreetAddressData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'NAME')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::address::StreetAddressData::STREET // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'STREET')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::address::StreetAddressData::CITY // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'CITY')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::address::StreetAddressData::STATE // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'STATE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::address::StreetAddressData::CODE // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'CODE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::address::StreetAddressData::COUNTRY // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'COUNTRY')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append($self->{sqlStrings}->{PRIMARY_KEY})->append(($org::allbinary::business::user::address::StreetAddressData::ID // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'ID')))->append($self->{sqlStrings}->{END});
        return java::lang::Object::jstring($stringBuffer);
}


sub createTable {
    my ($self) = @_;
    return $self->SUPER::createTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTable');
        return $self->SUPER::createTable($self->createTableStatement());
}


sub drop {
    my ($self) = @_;
    return $self->SUPER::drop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::drop');
        return $self->SUPER::dropTable();
}


sub dropTable {
    my ($self) = @_;
    return $self->SUPER::dropTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::dropTable');
        return $self->SUPER::dropTable();
}

use java::lang::Object ();
use java::util::Calendar ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::business::init::db::UserDbInitInfo ();
use org::allbinary::business::user::UserData ();
# lazy: use org::allbinary::business::user::address::StreetAddress ();
use org::allbinary::business::user::address::StreetAddressData ();
# lazy: use org::allbinary::data::tables::TableDataFactory ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlBean ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tables::user::address::StreetAddressesEntityInterface ();

1;

