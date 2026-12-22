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

package org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlBean','org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{basicItemData} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance();
    $self->{tableName} = "downloaditems";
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
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntity', 'INSERT'));
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntity', 'INSERT'), $e);
            }
            } else { die $jexception; }}
}


sub delete {
    my ($self, $value) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::delete');
        try {
            $self->SUPER::deleteWhere(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'ID')), $value);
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


sub update {
    my ($self, $updatedValues) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::update');
        $self->SUPER::updateWhere(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'ID')), $updatedValues->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'ID'))), $updatedValues);
}


sub getForItem_j1 {
    my ($self, $id) = @_;
        my $returnVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $keysAndValues = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $keysAndValues->put($self->{basicItemData}->{ID}, $id);
        my $vector = $self->SUPER::getRows($keysAndValues);
        my $size = $vector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $hashMap = $vector->get($index);
            $returnVector->add(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem'))->new($hashMap));
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
            $self->{logUtil}->putF("Found: " . $size, $self, "getForItem");
        }
        return $returnVector;
}


sub getForItem_j2 {
    my ($self, $id, $downloadItemId) = @_;
        my $returnVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $keysAndValues = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $keysAndValues->put($self->{basicItemData}->{ID}, $id);
        $keysAndValues->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'ID')), $downloadItemId);
        my $vector = $self->SUPER::getRows($keysAndValues);
        my $size = $vector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $hashMap = $vector->get($index);
            $returnVector->add(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem'))->new($hashMap));
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
            $self->{logUtil}->putF("Found: " . $size, $self, "getForItem");
        }
        return $returnVector;
}

sub getForItem {
    my ($invocant, @arguments) = @_;
    return getForItem_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return getForItem_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::getForItem(@arguments) if __PACKAGE__->can('SUPER::getForItem');
    die "No method getForItem takes " . scalar(@arguments) . " arguments";
}


sub createTableStatement {
    my ($self) = @_;
    return $self->SUPER::createTableStatement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTableStatement');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{CREATE_TABLE})->append($self->{tableName})->append($self->{sqlStrings}->{START})->append(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'ID')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append($self->{basicItemData}->{ID})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENABLE})->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::SPECIAL_NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'SPECIAL_NAME')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VERSION // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VERSION')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::CHANGES // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'CHANGES')))->append($self->{sqlTypeStrings}->{BLOB_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::SYSTEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'SYSTEM')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::PLATFORM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'PLATFORM')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::LICENSE_FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'LICENSE_FILE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'FILE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::SIZE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'SIZE')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::RETRIES // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'RETRIES')))->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append($self->{sqlStrings}->{PRIMARY_KEY})->append(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'ID')))->append($self->{sqlStrings}->{END});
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
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::business::init::db::InventoryDbInitInfo ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
use org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlBean ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityInterface ();

1;

