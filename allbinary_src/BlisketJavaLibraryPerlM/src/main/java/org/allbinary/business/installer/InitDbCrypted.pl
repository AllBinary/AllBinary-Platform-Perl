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

#Warning you must have sql root access
package org::allbinary::business::installer::InitDbCrypted;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbDatabaseManagement';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{userDbInitInfo} = undef unless exists $self->{userDbInitInfo};
    $self->{inventoryDbInitInfo} = undef unless exists $self->{inventoryDbInitInfo};
    $self->{historyDbInitInfo} = undef unless exists $self->{historyDbInitInfo};
    $self->{staticpagesDbInitInfo} = undef unless exists $self->{staticpagesDbInitInfo};
    $self->{logDbInitInfo} = undef unless exists $self->{logDbInitInfo};
    $self->{SQL_FILE} = "initWeblisket.sql";
}


sub new {
    my ($class, $databaseConnectionInfoInterface) = @_;
    my $self = $class->SUPER::new($databaseConnectionInfoInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub addUsers {
    my ($self) = @_;
    return $self->SUPER::addUsers(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addUsers');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{METHOD_ADD_USERS});
            $self->{userDbInitInfo} = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::UserDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::UserDbInitInfo'))->new();
            $self->{inventoryDbInitInfo} = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::InventoryDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::InventoryDbInitInfo'))->new();
            $self->{historyDbInitInfo} = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::HistoryDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::HistoryDbInitInfo'))->new();
            $self->{staticpagesDbInitInfo} = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::StaticPagesDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::StaticPagesDbInitInfo'))->new();
            $self->{logDbInitInfo} = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::LogDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::LogDbInitInfo'))->new();
            my $CUSTOMERDB = $self->{userDbInitInfo}->getName();
            my $CUSTOMERDBUSER = $self->{userDbInitInfo}->getUserName();
            my $CUSTOMERDBPASSWORD = $self->{userDbInitInfo}->getPassword();
            if (!($self->addDbUser($CUSTOMERDB, $CUSTOMERDBUSER, $CUSTOMERDBPASSWORD))) {
                $self->{logUtil}->putF(($self->{UNABLE_TO_CREATE_USER} // 'null') . ($CUSTOMERDBUSER // 'null'), $self, $self->{METHOD_ADD_USERS});
                return 0;
            }
            my $INVENTORYDB = $self->{inventoryDbInitInfo}->getName();
            my $INVENTORYDBUSER = $self->{inventoryDbInitInfo}->getUserName();
            my $INVENTORYDBPASSWORD = $self->{inventoryDbInitInfo}->getPassword();
            if (!($self->addDbUser($INVENTORYDB, $INVENTORYDBUSER, $INVENTORYDBPASSWORD))) {
                $self->{logUtil}->putF(($self->{UNABLE_TO_CREATE_USER} // 'null') . ($INVENTORYDBUSER // 'null'), $self, $self->{METHOD_ADD_USERS});
                return 0;
            }
            my $HISTORYDB = $self->{historyDbInitInfo}->getName();
            my $HISTORYDBUSER = $self->{historyDbInitInfo}->getUserName();
            my $HISTORYDBPASSWORD = $self->{historyDbInitInfo}->getPassword();
            if (!($self->addDbUser($HISTORYDB, $HISTORYDBUSER, $HISTORYDBPASSWORD))) {
                $self->{logUtil}->putF(($self->{UNABLE_TO_CREATE_USER} // 'null') . ($HISTORYDBUSER // 'null'), $self, $self->{METHOD_ADD_USERS});
                return 0;
            }
            my $STATICPAGESDB = $self->{staticpagesDbInitInfo}->getName();
            my $STATICPAGESDBUSER = $self->{staticpagesDbInitInfo}->getUserName();
            my $STATICPAGESDBPASSWORD = $self->{staticpagesDbInitInfo}->getPassword();
            if (!($self->addDbUser($STATICPAGESDB, $STATICPAGESDBUSER, $STATICPAGESDBPASSWORD))) {
                $self->{logUtil}->putF(($self->{UNABLE_TO_CREATE_USER} // 'null') . ($STATICPAGESDBUSER // 'null'), $self, $self->{METHOD_ADD_USERS});
                return 0;
            }
            my $LOGDB = $self->{logDbInitInfo}->getName();
            my $LOGDBUSER = $self->{logDbInitInfo}->getUserName();
            my $LOGDBPASSWORD = $self->{logDbInitInfo}->getPassword();
            if (!($self->addDbUser($LOGDB, $LOGDBUSER, $LOGDBPASSWORD))) {
                $self->{logUtil}->putF(($self->{UNABLE_TO_CREATE_USER} // 'null') . ($LOGDBUSER // 'null'), $self, $self->{METHOD_ADD_USERS});
                return 0;
            }
            $self->{logUtil}->putF($self->{commonStrings}->{END}, $self, $self->{METHOD_ADD_USERS});
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{METHOD_ADD_USERS}, $e);
            return 1;
            } else { die $jexception; }}
}


sub addDatabases {
    my ($self) = @_;
    return $self->SUPER::addDatabases(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addDatabases');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{METHOD_ADD_DATABASES});
            $self->{userDbInitInfo} = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::UserDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::UserDbInitInfo'))->new();
            $self->{inventoryDbInitInfo} = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::InventoryDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::InventoryDbInitInfo'))->new();
            $self->{historyDbInitInfo} = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::HistoryDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::HistoryDbInitInfo'))->new();
            $self->{staticpagesDbInitInfo} = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::StaticPagesDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::StaticPagesDbInitInfo'))->new();
            $self->{logDbInitInfo} = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::LogDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::LogDbInitInfo'))->new();
            my $CUSTOMERDB = $self->{userDbInitInfo}->getName();
            if (!($self->addDb($CUSTOMERDB))) {
                $self->{logUtil}->putF(($self->{UNABLE_TO_CREATE_DATABASE} // 'null') . ($CUSTOMERDB // 'null'), $self, $self->{METHOD_ADD_DATABASES});
                return 0;
            }
            my $INVENTORYDB = $self->{inventoryDbInitInfo}->getName();
            if (!($self->addDb($INVENTORYDB))) {
                $self->{logUtil}->putF(($self->{UNABLE_TO_CREATE_DATABASE} // 'null') . ($INVENTORYDB // 'null'), $self, $self->{METHOD_ADD_DATABASES});
                return 0;
            }
            my $HISTORYDB = $self->{historyDbInitInfo}->getName();
            if (!($self->addDb($HISTORYDB))) {
                $self->{logUtil}->putF(($self->{UNABLE_TO_CREATE_DATABASE} // 'null') . ($HISTORYDB // 'null'), $self, $self->{METHOD_ADD_DATABASES});
                return 0;
            }
            my $STATICPAGESDB = $self->{staticpagesDbInitInfo}->getName();
            if (!($self->addDb($STATICPAGESDB))) {
                $self->{logUtil}->putF(($self->{UNABLE_TO_CREATE_DATABASE} // 'null') . ($STATICPAGESDB // 'null'), $self, $self->{METHOD_ADD_DATABASES});
                return 0;
            }
            my $LOGDB = $self->{logDbInitInfo}->getName();
            if (!($self->addDb($LOGDB))) {
                $self->{logUtil}->putF(($self->{UNABLE_TO_CREATE_DATABASE} // 'null') . ($LOGDB // 'null'), $self, $self->{METHOD_ADD_DATABASES});
                return 0;
            }
            my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileFactory'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileFactory'))->getInstance()->getInstance($self->{SQL_FILE});
            $file->createNewFile();
            my $idOutData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::DataOutputStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::DataOutputStreamFactory'))->getInstance()->getInstanceForAbFile($file);
            $idOutData->writeBytes(java::lang::Object::jstring($self->{sqlCommandLog}));
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{METHOD_ADD_DATABASES}, $e);
            return 1;
            } else { die $jexception; }}
}


sub addTables {
    my ($self) = @_;
    return $self->SUPER::addTables(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addTables');
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{METHOD_ADD_TABLES});
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::UserEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::UserEntityFactory'))->getInstance()->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'))->getInstance()->getStoreFrontsEntityInstance()->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory'))->getInstance()->getInstance($self->{stringUtil}->{EMPTY_STRING})->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory'))->getInstance()->getInstance($self->{stringUtil}->{EMPTY_STRING})->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'))->getInstance()->getPaymentEntityInstance()->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory'))->getInstance()->getQuoteRequestEntityInstance()->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'))->getInstance()->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityFactory'))->getInstance()->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityFactory'))->getInstance()->getTransactionEntityInstance()->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityFactory'))->getInstance()->getTransactionResultEntityInstance()->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'))->getInstance()->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'))->getInstance()->getInventoryEntityInstance()->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::init::InitInfoEntity'} // java::lang::Object::jload('org::allbinary::business::init::InitInfoEntity'))->new()->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::log::LogTableEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::log::LogTableEntityFactory'))->getInstance()->getLogTableEntityInstance()->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::staticpages::StaticPagesEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::staticpages::StaticPagesEntityFactory'))->getInstance()->getStaticPagesEntityInstance()->createTable());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'} // java::lang::Object::jload('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'))->getInstance()->createTable());
            $self->{logUtil}->putF((java::lang::Object::jstatic('org::allbinary::business::installer::InitDbCrypted', 'ADD_TABLES_RESULTS_LABEL') // 'null') . (java::lang::Object::jstring($stringBuffer) // 'null'), $self, $self->{METHOD_ADD_TABLES});
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{METHOD_ADD_TABLES}, $e);
            return 0;
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::business::init::InitInfoEntity ();
# lazy: use org::allbinary::business::init::db::DatabaseConnectionInfoInterface ();
# lazy: use org::allbinary::business::init::db::DbConnectionInfo ();
# lazy: use org::allbinary::business::init::db::HistoryDbInitInfo ();
# lazy: use org::allbinary::business::init::db::InventoryDbInitInfo ();
# lazy: use org::allbinary::business::init::db::LogDbInitInfo ();
# lazy: use org::allbinary::business::init::db::StaticPagesDbInitInfo ();
# lazy: use org::allbinary::business::init::db::UserDbInitInfo ();
# lazy: use org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory ();
# lazy: use org::allbinary::data::tables::log::LogTableEntityFactory ();
# lazy: use org::allbinary::data::tables::staticpages::StaticPagesEntityFactory ();
# lazy: use org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder ();
# lazy: use org::allbinary::data::tables::user::UserEntityFactory ();
# lazy: use org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory ();
# lazy: use org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityFactory ();
# lazy: use org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory ();
# lazy: use org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory ();
# lazy: use org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityFactory ();
# lazy: use org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityFactory ();
# lazy: use org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbDatabaseManagement ();
# lazy: use org::allbinary::logic::io::AbDataOutputStream ();
# lazy: use org::allbinary::logic::io::DataOutputStreamFactory ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::FileFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();

1;

