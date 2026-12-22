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

package org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlBean','org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{basicItemData} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance();
    $self->{tableName} = "basicoptionitems";
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::business::init::db::InventoryDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::InventoryDbInitInfo'))->new());
    _init_fields($self);
        # super(...) made $self above
        $self->setTableName($self->{tableName});
    return $self;
}


sub insert {
    my ($self, $values) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::insert');
        try {
            $self->SUPER::insert($values);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntity', 'INSERT'));
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntity', 'INSERT'), $e);
            }
            } else { die $jexception; }}
}


sub delete {
    my ($self, $value) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::delete');
        try {
            $self->SUPER::deleteWhere($self->{basicItemData}->{ID}, $value);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, $self->{commonStrings}->{delete});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, $self->{commonStrings}->{delete}, $e);
            }
            } else { die $jexception; }}
}


sub createTableStatement {
    my ($self) = @_;
    return $self->SUPER::createTableStatement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTableStatement');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{CREATE_TABLE})->append($self->{tableName})->append($self->{sqlStrings}->{START})->append($self->{basicItemData}->{ID})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_TITLE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_TITLE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::DEFAULT_OPTION_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'DEFAULT_OPTION_ITEM')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::DEFAULT_OPTION_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'DEFAULT_OPTION_VALUE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_ONE_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_ONE_ITEM')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_ONE_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_ONE_VALUE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_TWO_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_TWO_ITEM')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_TWO_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_TWO_VALUE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_THREE_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_THREE_ITEM')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_THREE_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_THREE_VALUE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_FOUR_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_FOUR_ITEM')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_FOUR_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_FOUR_VALUE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_FIVE_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_FIVE_ITEM')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_FIVE_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_FIVE_VALUE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_SIX_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_SIX_ITEM')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_SIX_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_SIX_VALUE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_SEVEN_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_SEVEN_ITEM')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_SEVEN_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_SEVEN_VALUE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_EIGHT_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_EIGHT_ITEM')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_EIGHT_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_EIGHT_VALUE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_NINE_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_NINE_ITEM')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_NINE_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_NINE_VALUE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append($self->{sqlStrings}->{PRIMARY_KEY})->append($self->{basicItemData}->{ID})->append($self->{sqlStrings}->{END});
        return java::lang::Object::jstring($stringBuffer);
}


sub createTable {
    my ($self) = @_;
    return $self->SUPER::createTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTable');
        return $self->SUPER::createTable($self->createTableStatement());
}


sub update {
    my ($self, $updatedValues) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::update');
        $self->SUPER::updateWhere($self->{basicItemData}->{ID}, $updatedValues->get($self->{basicItemData}->{ID}), $updatedValues);
}


sub dropTable {
    my ($self) = @_;
    return $self->SUPER::dropTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::dropTable');
        return $self->SUPER::dropTable();
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::business::init::db::InventoryDbInitInfo ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
use org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlBean ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityInterface ();

1;

