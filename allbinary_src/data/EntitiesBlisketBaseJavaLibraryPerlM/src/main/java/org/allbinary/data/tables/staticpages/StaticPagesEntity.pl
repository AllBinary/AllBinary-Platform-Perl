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

package org::allbinary::data::tables::staticpages::StaticPagesEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlBean','org::allbinary::data::tables::staticpages::StaticPagesEntityInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{basicItemData} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance();
    $self->{TABLENAME} = "staticpages";
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::business::init::db::StaticPagesDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::StaticPagesDbInitInfo'))->new());
    _init_fields($self);
        # super(...) made $self above
        $self->setTableName($self->{TABLENAME});
    return $self;
}


sub insert {
    my ($self, $values) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::insert');
        try {
            $self->SUPER::insert($values);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::staticpages::StaticPagesEntity', 'INSERT'));
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::staticpages::StaticPagesEntity', 'INSERT'), $e);
            }
            } else { die $jexception; }}
}


sub getFile {
    my ($self, $store, $keywords) = @_;
    return $self->SUPER::getFile(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getFile');
        my $whereHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $whereHashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}, $store);
        $whereHashMap->put($self->{basicItemData}->{KEYWORDS}, $keywords);
        my $file = $self->SUPER::getField($whereHashMap, ($org::allbinary::logic::control::search::SearchData::PAGE // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'PAGE')));
        return $file;
}


sub delete {
    my ($self, $keywords) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::delete');
        $self->SUPER::deleteWhere($self->{basicItemData}->{KEYWORDS}, $keywords);
}


sub dropTable {
    my ($self) = @_;
    return $self->SUPER::dropTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::dropTable');
        my $returnStr = $self->SUPER::dropTable();
        return $returnStr;
}


sub update {
    my ($self, $updatedValues) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::update');
        $self->SUPER::updateWhere($self->{basicItemData}->{KEYWORDS}, $updatedValues->get($self->{basicItemData}->{KEYWORDS}), $updatedValues);
}


sub createTableStatement {
    my ($self) = @_;
    return $self->SUPER::createTableStatement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTableStatement');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{CREATE_TABLE})->append($self->{TABLENAME})->append($self->{sqlStrings}->{START})->append(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME})->append($self->{sqlTypeStrings}->{SIXTY_CHAR_COLUMN_NOT_NULL})->append($self->{basicItemData}->{KEYWORDS})->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::logic::control::search::SearchData::PAGE // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'PAGE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append($self->{sqlStrings}->{PRIMARY_KEY})->append(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME})->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COMMA_SEP})->append($self->{basicItemData}->{KEYWORDS})->append($self->{sqlStrings}->{END});
        return java::lang::Object::jstring($stringBuffer);
}


sub createTable {
    my ($self) = @_;
    return $self->SUPER::createTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTable');
        return $self->SUPER::createTable($self->createTableStatement());
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::init::db::StaticPagesDbInitInfo ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlBean ();
use org::allbinary::logic::control::search::SearchData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tables::staticpages::StaticPagesEntityInterface ();

1;

