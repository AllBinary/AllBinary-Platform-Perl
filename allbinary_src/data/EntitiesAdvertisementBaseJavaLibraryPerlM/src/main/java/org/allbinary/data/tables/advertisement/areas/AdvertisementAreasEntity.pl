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

package org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlBean','org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntityInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{tableName} = "advertisements";
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new('org::allbinary::business::init::db::UserDbInitInfo'->new());
    _init_fields($self);
        # super(...) made $self above
        $self->setTableName($self->{tableName});
    return $self;
}


sub delete {
    my ($self, $value) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::delete');
        try {
            $self->SUPER::deleteWhere('org::allbinary::business::entry::EntryData'->getInstance()->{ID}, $value);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, $self->{commonStrings}->{delete});
            }
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, $self->{commonStrings}->{delete}, $e);
            }
        }
}


# throws Exception
sub get_j1 {
    my ($self, $storeName) = @_;
        my $keysAndValues = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
        $keysAndValues->put('org::allbinary::business::context::modules::storefront::StoreFrontData'->getInstance()->{NAME}, $storeName);
        my $hashMapVector = $self->SUPER::getRows($keysAndValues);
        my $vector = 'org::allbinary::util::BasicArrayListD'->new();
        my $size = $hashMapVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $hashMap = $hashMapVector->get($index);
            if (defined($hashMap)) {
                $vector->add('org::allbinary::business::advertisement::area::AdvertisementArea'->new($hashMap));
            }
        }
        return $vector;
}


# throws Exception
sub get_j2 {
    my ($self, $storeName, $advertisementAreaName) = @_;
        my $keysAndValues = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
        $keysAndValues->put('org::allbinary::business::context::modules::storefront::StoreFrontData'->getInstance()->{NAME}, $storeName);
        $keysAndValues->put('org::allbinary::business::advertisement::area::AdvertisementAreaData'->getInstance()->{NAME}, $advertisementAreaName);
        my $hashMap = $self->SUPER::getRow($keysAndValues);
        if (defined($hashMap)) {
            return 'org::allbinary::business::advertisement::area::AdvertisementArea'->new($hashMap);
        } else {
            return undef;
        }
}

sub get {
    my ($invocant, @arguments) = @_;
    return get_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return get_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::get(@arguments) if __PACKAGE__->can('SUPER::get');
    die "No method get takes " . scalar(@arguments) . " arguments";
}


sub createTableStatement {
    my ($self) = @_;
    return $self->SUPER::createTableStatement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTableStatement');
        my $advertisementAreaData = 'org::allbinary::business::advertisement::area::AdvertisementAreaData'->getInstance();
        my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
        $stringBuffer->append($self->{sqlStrings}->{CREATE_TABLE});
        $stringBuffer->append($self->getTableName());
        $stringBuffer->append($self->{sqlStrings}->{START});
        $stringBuffer->append($advertisementAreaData->{NAME})->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append('org::allbinary::business::context::modules::storefront::StoreFrontData'->getInstance()->{NAME})->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append($advertisementAreaData->{DESCRIPTION})->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append($advertisementAreaData->{CONSTRAINTS})->append($self->{sqlTypeStrings}->{BLOB_NOT_NULL})->append('org::allbinary::business::advertisement::campaign::AdvertisementCampaignData'->getInstance()->{NAME})->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append('org::allbinary::business::entry::EntryData'->getInstance()->{TIMECREATED})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append('org::allbinary::business::entry::EntryData'->getInstance()->{LASTMODIFIED})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append($self->{sqlStrings}->{PRIMARY_KEY})->append($advertisementAreaData->{NAME})->append($self->{sqlStrings}->{END});
        return java::lang::Object::jstring($stringBuffer);
}


sub createTable {
    my ($self) = @_;
    return $self->SUPER::createTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTable');
        my $returnStr = $self->SUPER::createTable($self->createTableStatement());
        return $returnStr;
}


sub update {
    my ($self, $updatedValues) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::update');
        $self->SUPER::updateWhere('org::allbinary::business::advertisement::area::AdvertisementAreaData'->getInstance()->{NAME}, $updatedValues->get('org::allbinary::business::advertisement::area::AdvertisementAreaData'->getInstance()->{NAME}), $updatedValues);
}


sub dropTable {
    my ($self) = @_;
    return $self->SUPER::dropTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::dropTable');
        return $self->SUPER::dropTable();
}


sub insert {
    my ($self, $values) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::insert');
        $self->SUPER::insert($values);
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::business::advertisement::area::AdvertisementArea ();
use org::allbinary::business::advertisement::area::AdvertisementAreaData ();
use org::allbinary::business::advertisement::area::AdvertisementAreaInterface ();
use org::allbinary::business::advertisement::campaign::AdvertisementCampaignData ();
use org::allbinary::business::context::modules::storefront::StoreFrontData ();
use org::allbinary::business::entry::EntryData ();
use org::allbinary::business::init::db::UserDbInitInfo ();
use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlBean ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntityInterface ();

1;

