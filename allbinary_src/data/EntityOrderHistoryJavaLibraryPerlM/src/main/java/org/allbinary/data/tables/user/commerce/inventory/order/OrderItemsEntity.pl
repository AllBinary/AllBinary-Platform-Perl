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

package org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlBean','org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{basicItemData} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance();
    $self->{tableName} = "orderitems";
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::business::init::db::HistoryDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::HistoryDbInitInfo'))->new());
    _init_fields($self);
        # super(...) made $self above
        $self->setTableName($self->{tableName});
    return $self;
}


sub insert_j2 {
    my ($self, $userName, $order) = @_;
        my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        try {
            my $basket = $order->getBasket();
            my $items = $basket->getIds();
            my $ZERO_STRING = ($java::lang::Object::jloaded{'org::allbinary::data::tables::TableDataFactory'} // java::lang::Object::jload('org::allbinary::data::tables::TableDataFactory'))->getInstance()->{ZERO_STRING};
            my $EMPTY_STRING = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            my $inventoryEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'))->getInstance()->getInventoryEntityInstance();
            my $itemsArray = $items->toArray();
            my $itemsSize = scalar(@{$itemsArray});
            for (my $i = 0; $i < $itemsSize; $i++) {
                my $item = $itemsArray->[$i];
                my $itemInterface = $inventoryEntity->getItem($item);
                $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
                $vector->add(($java::lang::Object::jloaded{'org::allbinary::data::generator::OrderItemIdGenerator'} // java::lang::Object::jload('org::allbinary::data::generator::OrderItemIdGenerator'))->new()->getNext());
                $vector->add($order->getId());
                $vector->add(($java::lang::Object::jloaded{'org::allbinary::data::tables::TableDataFactory'} // java::lang::Object::jload('org::allbinary::data::tables::TableDataFactory'))->getInstance()->{INTEGER_MAX_VALUE_STRING});
                $vector->add($userName);
                $vector->add($order->getStoreName());
                $vector->add($itemInterface->getId());
                $vector->add(java::lang::Object::jstring($basket->getNumberOf($item)));
                $vector->add($itemInterface->getNewOrUsed());
                $vector->add($itemInterface->getSummary());
                $vector->add($itemInterface->getDistributor());
                $vector->add($itemInterface->getIdUsedByDistributor());
                $vector->add($itemInterface->getProducedBy());
                $vector->add($itemInterface->getProductionDate());
                $vector->add($itemInterface->getStartProductionDate());
                $vector->add($itemInterface->getDescription());
                $vector->add($itemInterface->getKeywords());
                $vector->add($itemInterface->getCategory());
                $vector->add($itemInterface->getType());
                $vector->add($itemInterface->getSmallImage());
                $vector->add($itemInterface->getMediumImage());
                $vector->add($itemInterface->getLargeImage());
                $vector->add($itemInterface->getWeight());
                $vector->add(java::lang::Object::jstring($itemInterface->getPrice()));
                $vector->add($itemInterface->getComment());
                $vector->add($itemInterface->getCustoms());
                $vector->add($itemInterface->getDownloads());
                $vector->add($EMPTY_STRING);
                $vector->add($EMPTY_STRING);
                $vector->add($EMPTY_STRING);
                $vector->add($EMPTY_STRING);
                $vector->add($EMPTY_STRING);
                $vector->add($EMPTY_STRING);
                $vector->add($EMPTY_STRING);
                $vector->add($EMPTY_STRING);
                $vector->add($EMPTY_STRING);
                $vector->add($EMPTY_STRING);
                $vector->add($EMPTY_STRING);
                $vector->add($EMPTY_STRING);
                $vector->add($EMPTY_STRING);
                $vector->add($ZERO_STRING);
                $vector->add($ZERO_STRING);
                $vector->add($ZERO_STRING);
                $vector->add($ZERO_STRING);
                $self->insert($vector);
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF("Command Success Added: " . $items->size(), $self, java::lang::Object::jstatic('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity', 'INSERT'));
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put("Command Failed: " . (java::lang::Object::jstring($vector) // 'null'), $self, java::lang::Object::jstatic('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity', 'INSERT'), $e);
            }
            } else { die $jexception; }}
}


sub setStatus {
    my ($self, $orderId, $groupId, $status) = @_;
    return $self->SUPER::setStatus(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::setStatus');
        try {
            my $whereHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            my $updateHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $whereHashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')), $orderId);
            $whereHashMap->put(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::GROUP // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'GROUP')), $groupId);
            $updateHashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::STATUS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'STATUS')), $status);
            $self->SUPER::updateWhere($whereHashMap, $updateHashMap);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "setStatus", $e);
            }
            } else { die $jexception; }}
}


sub isEverythingShipped {
    my ($self, $orderId) = @_;
    return $self->SUPER::isEverythingShipped(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isEverythingShipped');
        try {
            my $itemStatusVector = $self->SUPER::getColumnWhere(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::STATUS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'STATUS')), ($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')), $orderId);
            my $size = $itemStatusVector->size();
            for (my $index = 0; $index < $size; $index++) {
                my $status = $itemStatusVector->get($index);
                if (($status cmp ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPED'))) != 0) {
                    return 0;
                }
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "isEverythingShipped", $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub getBasketReview {
    my ($self, $orderId) = @_;
    return $self->SUPER::getBasketReview(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getBasketReview');
        try {
            my $basketReview = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::basket::BasketReview'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::basket::BasketReview'))->new();
            my $keyValues = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $keyValues->put(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')), $orderId);
            my $items = $self->SUPER::getRows($keyValues);
            my $entryData = ($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance();
            if (defined($items) && $items->size() > 0) {
                my $EMPTY_STRING = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
                my $itemsArray = $items->toArray();
                my $itemsSize = scalar(@{$itemsArray});
                for (my $i = 0; $i < $itemsSize; $i++) {
                    my $itemHashMap = $itemsArray->[$i];
                    $itemHashMap->put($self->{basicItemData}->{INBASKETS}, $EMPTY_STRING);
                    $itemHashMap->put($entryData->{ENABLE}, $EMPTY_STRING);
                    $itemHashMap->put($entryData->{TIMECREATED}, $EMPTY_STRING);
                    $itemHashMap->put($entryData->{LASTMODIFIED}, $EMPTY_STRING);
                    $itemHashMap->put($self->{basicItemData}->{GROUPS}, $EMPTY_STRING);
                    $itemHashMap->put($self->{basicItemData}->{OPTIONS}, $EMPTY_STRING);
                    $itemHashMap->put($self->{basicItemData}->{PERMISSIONS}, $EMPTY_STRING);
                    $itemHashMap->put($self->{basicItemData}->{SPECIALS}, $EMPTY_STRING);
                    my $item = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::Item'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::Item'))->new($itemHashMap);
                    $basketReview->addItem($item);
                }
                return $basketReview;
            } else {
                return undef;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "getBasketReview", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub createTableStatement {
    my ($self) = @_;
    return $self->SUPER::createTableStatement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTableStatement');
        my $entryData = ($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("CREATE TABLE ");
        $stringBuffer->append($self->{tableName});
        $stringBuffer->append(" (");
        $stringBuffer->append($entryData->{ID});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::GROUP // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'GROUP')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{ID});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{NUMBER});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{NEWORUSED});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{SUMMARY});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{DISTRIBUTOR});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{IDUSEDBYDISTRIBUTOR});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{PRODUCEDBY});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{PRODUCTIONDATE});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{STARTPRODUCTIONDATE});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{DESCRIPTION});
        $stringBuffer->append($self->{sqlTypeStrings}->{BLOB_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{KEYWORDS});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{CATEGORY});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{TYPE});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{SMALLIMAGE});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{MEDIUMIMAGE});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{LARGEIMAGE});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{WEIGHT});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{PRICE});
        $stringBuffer->append(" VARCHAR(20) NOT NULL,");
        $stringBuffer->append($self->{basicItemData}->{COMMENT});
        $stringBuffer->append($self->{sqlTypeStrings}->{BLOB_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{CUSTOMS});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL});
        $stringBuffer->append($self->{basicItemData}->{DOWNLOADS});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::COST // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'COST')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TAX // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TAX')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::ShippingAddressData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'NAME')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::ShippingAddressData::STREET // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'STREET')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::ShippingAddressData::CITY // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'CITY')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::ShippingAddressData::STATE // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'STATE')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::ShippingAddressData::CODE // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'CODE')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::ShippingAddressData::COUNTRY // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'COUNTRY')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'NAME')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($entryData->{SPECIAL});
        $stringBuffer->append(" VARCHAR(255) ,");
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::STATUS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'STATUS')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELINFO // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELINFO')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELTYPE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELTYPE')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPEDDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPEDDATE')));
        $stringBuffer->append(" BIGINT(19) UNSIGNED ,");
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::ORDERDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'ORDERDATE')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TRANSDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TRANSDATE')));
        $stringBuffer->append(" BIGINT(19) UNSIGNED ,");
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELDATE')));
        $stringBuffer->append(" BIGINT(19) UNSIGNED ,");
        $stringBuffer->append("PRIMARY KEY(");
        $stringBuffer->append($entryData->{ID});
        $stringBuffer->append(") )");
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


sub insert_j1 {
    my ($self, $values) = @_;
        $self->SUPER::insert($values);
}

sub insert {
    my ($invocant, @arguments) = @_;
    return insert_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return insert_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::insert(@arguments) if __PACKAGE__->can('SUPER::insert');
    die "No method insert takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::util::HashMap ();
# use java::util::ListIterator ();
use java::util::Set ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::business::init::db::HistoryDbInitInfo ();
# lazy: use org::allbinary::logic::StdUtil ();
use org::allbinary::business::user::UserData ();
use org::allbinary::business::user::address::ShippingAddressData ();
# lazy: use org::allbinary::business::user::commerce::inventory::basket::BasketInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::basket::BasketReview ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::Item ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::ItemInterface ();
use org::allbinary::business::user::commerce::inventory::order::OrderData ();
use org::allbinary::business::user::commerce::inventory::order::OrderHistoryData ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderInterface ();
use org::allbinary::business::user::commerce::shipping::ShippingMethodData ();
# lazy: use org::allbinary::data::generator::OrderItemIdGenerator ();
# lazy: use org::allbinary::data::tables::TableDataFactory ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlBean ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityInterface ();

1;

