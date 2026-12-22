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

package org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlBean','org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{tableName} = "paymentgateways";
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::business::init::db::UserDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::UserDbInitInfo'))->new());
    _init_fields($self);
        # super(...) made $self above
        $self->setTableName($self->{tableName});
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
            $self->{logUtil}->putF($self->{commonStrings}->{CONSTRUCTOR}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
    return $self;
}


sub add {
    my ($self, $paymentGatewayInterface) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface'))) && __PACKAGE__->can('SUPER::add');
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "add");
            }
            my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $vector->add(($java::lang::Object::jloaded{'org::allbinary::data::generator::PaymentGatewayIdGenerator'} // java::lang::Object::jload('org::allbinary::data::generator::PaymentGatewayIdGenerator'))->new()->getNext());
            $vector->addAllList(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayEncryptedMapping'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayEncryptedMapping'))->new($paymentGatewayInterface)->toVector());
            my $calendar = 'java::util::Calendar'->getInstance();
            my $time = ("" . java::lang::Object::jstring($calendar->getTimeInMillis()));
            $vector->add($time);
            $vector->add($time);
            $self->SUPER::insert($vector);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{END}, $self, "add");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "add", $e);
            }
            } else { die $jexception; }}
}


sub update {
    my ($self, $paymentGatewayInterface) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface'))) && __PACKAGE__->can('SUPER::update');
        try {
            my $calendar = 'java::util::Calendar'->getInstance();
            my $time = ("" . java::lang::Object::jstring($calendar->getTimeInMillis()));
            $paymentGatewayInterface->setLastModified($time);
            my $whereKeyValuePairs = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $whereKeyValuePairs->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}), $paymentGatewayInterface->getStoreName());
            $whereKeyValuePairs->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'NAME'))), $paymentGatewayInterface->getName());
            if (defined($whereKeyValuePairs->get(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED}))) {
                die java::lang::Throwable::jnew('java::lang::Exception', "Don't update TimeCreated for update");
            }
            my $updateHashMap = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayEncryptedMapping'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayEncryptedMapping'))->new($paymentGatewayInterface)->toHashMap();
            $self->SUPER::updateWhere($whereKeyValuePairs, $updateHashMap);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, "update");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "update", $e);
            }
            } else { die $jexception; }}
}


sub getPaymentGatewayInterface {
    my ($self, $storeName, $paymentType) = @_;
    return $self->SUPER::getPaymentGatewayInterface(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::business::user::commerce::money::payment::types::BasicPaymentType'))) && __PACKAGE__->can('SUPER::getPaymentGatewayInterface');
        try {
            my $paymentGatewayHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            my $whereKeyAndValue = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $whereKeyAndValue->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}), $storeName);
            $whereKeyAndValue->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'NAME'))), $paymentType->getName());
            $paymentGatewayHashMap = $self->SUPER::getRow($whereKeyAndValue);
            if (defined($paymentGatewayHashMap)) {
                my $userName = $paymentGatewayHashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME'))));
                my $password = $paymentGatewayHashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::UserData::PASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PASSWORD'))));
                my $special1 = $paymentGatewayHashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL1 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL1'))));
                my $special2 = $paymentGatewayHashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL2 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL2'))));
                my $special3 = $paymentGatewayHashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL3 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL3'))));
                my $special4 = $paymentGatewayHashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL4 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL4'))));
                my $special5 = $paymentGatewayHashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL5 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL5'))));
                my $special6 = $paymentGatewayHashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL6 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL6'))));
                my $special7 = $paymentGatewayHashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL7 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL7'))));
                my $special8 = $paymentGatewayHashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL8 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL8'))));
                my $special9 = $paymentGatewayHashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL9 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL9'))));
                my $superCrypt = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::SuperCrypt'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::SuperCrypt'))->new(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::CRYPTNUM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'CRYPTNUM')));
                $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME'))), $superCrypt->decrypt($userName));
                $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::UserData::PASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PASSWORD'))), $superCrypt->decrypt($password));
                $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL1 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL1'))), $superCrypt->decrypt($special1));
                $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL2 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL2'))), $superCrypt->decrypt($special2));
                $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL3 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL3'))), $superCrypt->decrypt($special3));
                $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL4 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL4'))), $superCrypt->decrypt($special4));
                $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL5 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL5'))), $superCrypt->decrypt($special5));
                $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL6 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL6'))), $superCrypt->decrypt($special6));
                $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL7 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL7'))), $superCrypt->decrypt($special7));
                $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL8 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL8'))), $superCrypt->decrypt($special8));
                $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL9 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL9'))), $superCrypt->decrypt($special9));
                my $paymentGatewayInterface = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory'))->new()->getInstance($paymentGatewayHashMap);
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, "getPaymentGatewayInterface()");
                }
                return $paymentGatewayInterface;
            } else {
                return ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory'))->new()->getInstance($paymentType);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put("Command Failed for paymentType: " . ($paymentType->getName() // 'null'), $self, "getPaymentGatewayInterface", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub findPaymentTypeVectorByStore {
    my ($self, $storeName) = @_;
    return $self->SUPER::findPaymentTypeVectorByStore(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::findPaymentTypeVectorByStore');
        try {
            my $paymentGatewayNameVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $paymentGatewayNameVector = $self->SUPER::getColumnWhere(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'NAME'))), java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}), $storeName);
            if (defined($paymentGatewayNameVector)) {
                my $paymentGatewayVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
                my $size = $paymentGatewayNameVector->size();
                for (my $i = 0; $i < $size; $i++) {
                    my $paymentTypeString = $paymentGatewayNameVector->get($i);
                    my $paymentType = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil'))->getInstance()->get($paymentTypeString);
                    $paymentGatewayVector->add($paymentType);
                }
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, "findPaymentTypeVectorByStore()");
                }
                return $paymentGatewayVector;
            } else {
                return ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "findPaymentTypeVectorByStore", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub remove {
    my ($self, $storeName, $paymentType) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::business::user::commerce::money::payment::types::BasicPaymentType'))) && __PACKAGE__->can('SUPER::remove');
        try {
            my $whereHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $whereHashMap->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}), $storeName);
            $whereHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'NAME'))), $paymentType->getName());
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


sub createTableStatement {
    my ($self) = @_;
    return $self->SUPER::createTableStatement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTableStatement');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{CREATE_TABLE});
        $stringBuffer->append($self->{tableName});
        $stringBuffer->append($self->{sqlStrings}->{START});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'ID'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENABLE});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'NAME'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::money::payment::PaymentData::METHOD // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'METHOD')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::MODE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'MODE'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TESTPROTOCOL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TESTPROTOCOL'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TESTSERVER // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TESTSERVER'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TESTPORT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TESTPORT'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TESTPATH // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TESTPATH'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SERVERPROTOCOL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SERVERPROTOCOL'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SERVER // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SERVER'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SERVERPORT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SERVERPORT'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SERVERPATH // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SERVERPATH'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::UserData::PASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PASSWORD')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TIMEOUT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TIMEOUT'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYPROTOCOL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYPROTOCOL'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYSERVER // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYSERVER'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYPORT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYPORT'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYPATH // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYPATH'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYUSERNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYUSERNAME'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYPASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYPASSWORD'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYTIMEOUT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYTIMEOUT'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL1 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL1'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL2 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL2'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL3 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL3'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL4 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL4'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL5 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL5'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL6 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL6'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL7 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL7'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL8 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL8'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL9 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL9'))));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL});
        $stringBuffer->append($self->{sqlStrings}->{PRIMARY_KEY});
        $stringBuffer->append(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'ID'))));
        $stringBuffer->append($self->{sqlStrings}->{END});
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
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::business::init::db::UserDbInitInfo ();
use org::allbinary::business::user::UserData ();
use org::allbinary::business::user::commerce::money::payment::PaymentData ();
use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayEncryptedMapping ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory ();
# lazy: use org::allbinary::business::user::commerce::money::payment::types::BasicPaymentType ();
# lazy: use org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil ();
# lazy: use org::allbinary::data::generator::PaymentGatewayIdGenerator ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlBean ();
# lazy: use org::allbinary::logic::control::crypt::SuperCrypt ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityInterface ();

1;

