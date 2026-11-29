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

package org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlBean','org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{tableName} = "vresults";
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new('org::allbinary::business::init::db::UserDbInitInfo'->new());
    _init_fields($self);
        # super(...) made $self above
        $self->setTableName($self->{tableName});
    return $self;
}


sub remove {
    my ($self, $userName, $orderNumber) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::remove');
        try {
            my $whereHashMap = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
            $whereHashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')), $orderNumber);
            $whereHashMap->put(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $userName);
            $self->SUPER::deleteWhere($whereHashMap);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, "remove");
            }
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "remove", $e);
            }
        }
}


sub add {
    my ($self, $userName, $orderNumber, $transactionResultInterface) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 4 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResultInterface'))) && __PACKAGE__->can('SUPER::add');
        try {
            my $values = 'org::allbinary::util::BasicArrayListD'->new();
            $values->add($orderNumber);
            $values->add($userName);
            $values->addAllList($transactionResultInterface->getValues());
            my $calendar = 'java::util::Calendar'->getInstance();
            my $time = java::lang::Object::jstring($calendar->getTimeInMillis());
            $values->add($time);
            $values->add($time);
            $self->SUPER::insert($values);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, "add");
            }
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "add", $e);
            }
        }
}


sub getTransactionResultInterface {
    my ($self, $orderNumber) = @_;
    return $self->SUPER::getTransactionResultInterface(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getTransactionResultInterface');
        try {
            my $resultHashMap = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
            my $updateKeyAndValue = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
            $updateKeyAndValue->put(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')), $orderNumber);
            $resultHashMap = $self->SUPER::getRow($updateKeyAndValue);
            if (defined($resultHashMap)) {
                my $transactionResult = 'org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResult'->new($resultHashMap);
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{SQLLOGGING})) {
                    $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, "getTransactionResultInterface");
                }
                return $transactionResult;
            } else {
                return undef;
            }
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "getTransactionResultInterface", $e);
            }
            return undef;
        }
}


sub createTableStatement {
    my ($self) = @_;
    return $self->SUPER::createTableStatement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTableStatement');
        my $paymentTransactionKeysFactory = 'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'->getInstance();
        my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
        $stringBuffer->append($self->{sqlStrings}->{CREATE_TABLE})->append($self->{tableName})->append($self->{sqlStrings}->{START})->append(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{RESULT}))->append($self->{sqlTypeStrings}->{MAX_INT_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{PNREF}))->append($self->{sqlTypeStrings}->{TWELVE_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{RESPMSG}))->append($self->{sqlTypeStrings}->{BLOB_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{AUTHCODE}))->append($self->{sqlTypeStrings}->{SIX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{AVSADDR}))->append($self->{sqlTypeStrings}->{ONE_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{AVSZIP}))->append($self->{sqlTypeStrings}->{ONE_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{ORIGRESULT}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{STATUS}))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{FRAUDCODE}))->append($self->{sqlTypeStrings}->{TWO_INT_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{FRAUDMSG}))->append($self->{sqlTypeStrings}->{MAX_INT_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{ERRCODE}))->append($self->{sqlTypeStrings}->{MAX_INT_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{SCORE}))->append($self->{sqlTypeStrings}->{THREE_INT_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{REASON1}))->append($self->{sqlTypeStrings}->{FOUR_INT_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{REASON2}))->append($self->{sqlTypeStrings}->{FOUR_INT_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{REASON3}));
        $stringBuffer->append($self->{sqlTypeStrings}->{FOUR_INT_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXCEPTION1}))->append($self->{sqlTypeStrings}->{FOUR_INT_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXCEPTION2}))->append($self->{sqlTypeStrings}->{FOUR_INT_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXCEPTION3}))->append($self->{sqlTypeStrings}->{FOUR_INT_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXCEPTION4}))->append($self->{sqlTypeStrings}->{FOUR_INT_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXCEPTION5}))->append($self->{sqlTypeStrings}->{FOUR_INT_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXCEPTION6}))->append($self->{sqlTypeStrings}->{FOUR_INT_NOT_NULL})->append(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXCEPTION7}))->append($self->{sqlTypeStrings}->{FOUR_INT_NOT_NULL})->append('org::allbinary::business::entry::EntryData'->getInstance()->{LASTMODIFIED})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append('org::allbinary::business::entry::EntryData'->getInstance()->{TIMECREATED})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append($self->{sqlStrings}->{PRIMARY_KEY})->append(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')))->append($self->{sqlStrings}->{END});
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
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::business::entry::EntryData ();
use org::allbinary::business::init::db::UserDbInitInfo ();
use org::allbinary::business::user::UserData ();
use org::allbinary::business::user::commerce::inventory::order::OrderData ();
use org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory ();
use org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResult ();
use org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResultInterface ();
use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlBean ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityInterface ();

1;

