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

package org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlBean','org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{tableName} = "vtrans";
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::business::init::db::UserDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::UserDbInitInfo'))->new());
    _init_fields($self);
        # super(...) made $self above
        $self->setTableName($self->{tableName});
    return $self;
}


sub remove {
    my ($self, $userName, $orderNumber) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::remove');
        try {
            my $whereHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $whereHashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')), $orderNumber);
            $whereHashMap->put(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $userName);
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


sub add {
    my ($self, $userName, $orderNumber, $paymentTransactionInterface) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 4 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterface'))) && __PACKAGE__->can('SUPER::add');
        try {
            my $values = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $values->add($orderNumber);
            $values->add($userName);
            $values->addAllList($paymentTransactionInterface->toVector());
            my $calendar = 'java::util::Calendar'->getInstance();
            my $time = ("" . java::lang::Object::jstring($calendar->getTimeInMillis()));
            $values->add($time);
            $values->add($time);
            $self->SUPER::insert($values);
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


sub createTableStatement {
    my ($self) = @_;
    return $self->SUPER::createTableStatement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTableStatement');
        my $paymentTransactionKeysFactory = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{CREATE_TABLE});
        $stringBuffer->append($self->{tableName});
        $stringBuffer->append($self->{sqlStrings}->{START});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{TRXTYPE}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{TENDER}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{ACCT}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXPDATE}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{AMT}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{AUTHCODE}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{MICR}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{CHECKNUM}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{NAME}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{STREET}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{CITY}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{STATE}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{ZIP}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{DL}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{EMAIL}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{COMMENT1}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{COMMENT2}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{ORIGID}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{PONUM}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{DESC}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{DESC1TO4}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{INVNUM}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{SHIPTOZIP}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{SWIPE}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{TAXAMT}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{COMMCARD}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{DUTYAMT}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{FREIGHTAMT}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{ORDERDATE}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{TAXEXEMPT}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{COUNTRYCODE}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{CUSTCODE}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{CVV2}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{ABA}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{ACCTTYPE}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{DISCOUNT}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{FIRSTNAME}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{LASTNAME}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{SHIPFROMZIP}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{PRENOTE}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{CHKTYPE}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{DOB}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{PHONENUM}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{SS}))->append(" VARCHAR(30) NOT NULL,")->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{COMPANYNAME}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{COUNTRY}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{SHIPTOCITY}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{SHIPTOFIRSTNAME}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{SHIPTOLASTNAME}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{SHIPTOSTATE}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{SHIPTOSTREET}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{SPECIAL1}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{SPECIAL2}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{SPECIAL3}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append($self->{sqlStrings}->{PRIMARY_KEY})->append(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')))->append($self->{sqlStrings}->{END});
        return java::lang::Object::jstring($stringBuffer);
}


sub createTable {
    my ($self) = @_;
    return $self->SUPER::createTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTable');
        return $self->SUPER::createTable($self->createTableStatement());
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
use org::allbinary::business::user::commerce::inventory::order::OrderData ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterface ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlBean ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityInterface ();

1;

