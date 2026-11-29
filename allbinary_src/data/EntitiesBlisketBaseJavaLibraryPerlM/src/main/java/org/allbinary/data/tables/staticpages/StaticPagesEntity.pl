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
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{basicItemData} = 'org::allbinary::business::user::commerce::inventory::item::BasicItemData'->getInstance();
    $self->{TABLENAME} = "staticpages";
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new('org::allbinary::business::init::db::StaticPagesDbInitInfo'->new());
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
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::staticpages::StaticPagesEntity', 'INSERT'));
            }
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::staticpages::StaticPagesEntity', 'INSERT'), $e);
            }
        }
}


sub getFile {
    my ($self, $store, $keywords) = @_;
    return $self->SUPER::getFile(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getFile');
        my $whereHashMap = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
        $whereHashMap->put('org::allbinary::business::context::modules::storefront::StoreFrontData'->getInstance()->{NAME}, $store);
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
        my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
        $stringBuffer->append($self->{sqlStrings}->{CREATE_TABLE})->append($self->{TABLENAME})->append($self->{sqlStrings}->{START})->append('org::allbinary::business::context::modules::storefront::StoreFrontData'->getInstance()->{NAME})->append($self->{sqlTypeStrings}->{SIXTY_CHAR_COLUMN_NOT_NULL})->append($self->{basicItemData}->{KEYWORDS})->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::logic::control::search::SearchData::PAGE // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'PAGE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append($self->{sqlStrings}->{PRIMARY_KEY})->append('org::allbinary::business::context::modules::storefront::StoreFrontData'->getInstance()->{NAME})->append('org::allbinary::string::CommonSeps'->getInstance()->{COMMA_SEP})->append($self->{basicItemData}->{KEYWORDS})->append($self->{sqlStrings}->{END});
        return java::lang::Object::jstring($stringBuffer);
}


sub createTable {
    my ($self) = @_;
    return $self->SUPER::createTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTable');
        return $self->SUPER::createTable($self->createTableStatement());
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::business::context::modules::storefront::StoreFrontData ();
use org::allbinary::business::init::db::StaticPagesDbInitInfo ();
use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlBean ();
use org::allbinary::logic::control::search::SearchData ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::string::CommonSeps ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tables::staticpages::StaticPagesEntityInterface ();

1;

