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

package org::allbinary::data::tables::transform::info::TransformInfoEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlBean','org::allbinary::data::tables::transform::info::TransformInfoEntityInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{tableName} = "transforminfo";
    $self->{abeClientInformation} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'))->getInstance();
    $self->{transformInfoFactoryInterface} = undef unless exists $self->{transformInfoFactoryInterface};
    $self->{transformInfoObjectConfigAndManipulatorFactoryInterface} = undef unless exists $self->{transformInfoObjectConfigAndManipulatorFactoryInterface};
    $self->{transformInfoObjectConfigGeneratorFactoryInterface} = undef unless exists $self->{transformInfoObjectConfigGeneratorFactoryInterface};
}


sub new {
    my ($class, $transformInfoObjectConfigGeneratorFactoryInterface, $transformInfoObjectConfigAndManipulatorFactoryInterface, $transformInfoFactoryInterface) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::business::init::db::UserDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::UserDbInitInfo'))->new());
    _init_fields($self);
        # super(...) made $self above
        $self->setTableName($self->{tableName});
        $self->{transformInfoObjectConfigGeneratorFactoryInterface} = $transformInfoObjectConfigGeneratorFactoryInterface;
        $self->{transformInfoObjectConfigAndManipulatorFactoryInterface} = $transformInfoObjectConfigAndManipulatorFactoryInterface;
        $self->{transformInfoFactoryInterface} = $transformInfoFactoryInterface;
    return $self;
}


sub insert {
    my ($self, $values) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::insert');
        try {
            $self->SUPER::insert($values);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::transform::info::TransformInfoEntity', 'INSERT'));
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::transform::info::TransformInfoEntity', 'INSERT'), $e);
            }
            } else { die $jexception; }}
}


sub delete {
    my ($self, $value) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::delete');
        try {
            $self->SUPER::deleteWhere(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{NAME}, $value);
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


# throws Exception
sub get {
    my ($self, $name, $propertiesHashMap, $pageContext) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::get');
        my $transformInfoData = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance();
        my $keysAndValues = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $keysAndValues->put($transformInfoData->{NAME}, $name);
        my $hashMap = $self->SUPER::getRow($keysAndValues);
        if (defined($hashMap)) {
            my $anyType = $hashMap->get($transformInfoData->{OBJECTCONFIG});
            if (defined($anyType)) {
                my $string = $anyType;
                $hashMap->put($transformInfoData->{OBJECTCONFIG}, pack("C*", @{($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::Encoder'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::Encoder'))->decode($string)}));
            }
            my $objectData = $hashMap->get($transformInfoData->{DATA});
            if (defined($objectData)) {
                my $string = $objectData;
                $hashMap->put($transformInfoData->{DATA}, pack("C*", @{($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::Encoder'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::Encoder'))->decode($string)}));
            }
            return $self->{transformInfoFactoryInterface}->getInstance($hashMap, $propertiesHashMap, $pageContext);
        } else {
            return undef;
        }
}


# throws Exception
sub getObjectConfigs {
    my ($self, $storeName) = @_;
    return $self->SUPER::getObjectConfigs(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getObjectConfigs');
        my $objectConfigVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $objectConfigColumnVector = $self->getColumnWhere(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{OBJECTCONFIG}, ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}, $storeName);
        my $size = $objectConfigColumnVector->size();
        for (my $i = 0; $i < $size; $i++) {
            my $objectConfigString = $objectConfigColumnVector->get($i);
            $objectConfigString = pack("C*", @{($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::Encoder'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::Encoder'))->decode($objectConfigString)});
            $objectConfigVector->add($self->{transformInfoObjectConfigAndManipulatorFactoryInterface}->getInstance(do { my $jc = $self->{abeClientInformation}; $jc }, $self, ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($objectConfigString)));
        }
        return $objectConfigVector;
}


# throws Exception
sub getNames {
    my ($self, $storeName) = @_;
    return $self->SUPER::getNames(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getNames');
        my $viewNameVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $columnVector = $self->getColumnWhere(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{NAME}, ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}, $storeName);
        my $size = $columnVector->size();
        for (my $i = 0; $i < $size; $i++) {
            my $viewNameString = $columnVector->get($i);
            $viewNameVector->add($viewNameString);
        }
        return $viewNameVector;
}


sub createTableStatement {
    my ($self) = @_;
    return $self->SUPER::createTableStatement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTableStatement');
        my $transformInfoData = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{CREATE_TABLE});
        $stringBuffer->append($self->{tableName});
        $stringBuffer->append($self->{sqlStrings}->{START});
        $stringBuffer->append($transformInfoData->{NAME});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($transformInfoData->{OBJECTFILENAME});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($transformInfoData->{OBJECT});
        $stringBuffer->append($self->{sqlTypeStrings}->{BLOB_NOT_NULL});
        $stringBuffer->append($transformInfoData->{OBJECTCONFIGFILENAME});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($transformInfoData->{OBJECTCONFIG});
        $stringBuffer->append($self->{sqlTypeStrings}->{BLOB_NOT_NULL});
        $stringBuffer->append($transformInfoData->{TEMPLATEFILENAME});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($transformInfoData->{TEMPLATE});
        $stringBuffer->append($self->{sqlTypeStrings}->{BLOB_NOT_NULL});
        $stringBuffer->append($transformInfoData->{DATAFILENAME});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($transformInfoData->{DATA});
        $stringBuffer->append($self->{sqlTypeStrings}->{BLOB_NOT_NULL});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL});
        $stringBuffer->append($self->{sqlStrings}->{PRIMARY_KEY});
        $stringBuffer->append($transformInfoData->{NAME});
        $stringBuffer->append($self->{sqlStrings}->{END});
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
        $self->SUPER::updateWhere(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{NAME}, $updatedValues->get(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{NAME}), $updatedValues);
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
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::business::init::db::UserDbInitInfo ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlBean ();
# lazy: use org::allbinary::logic::control::crypt::Encoder ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoFactoryInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactoryBase ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactoryInterface ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tables::transform::info::TransformInfoEntityInterface ();

1;

