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

package admin::taghelpers::PaymentGatewayHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::taghelpers::BasicTable';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{weblisketSession} = undef unless exists $self->{weblisketSession};
    $self->{httpServletRequest} = undef unless exists $self->{httpServletRequest};
    $self->{portion} = undef unless exists $self->{portion};
}


sub new {
    my ($class, $hashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        try {
            $self->{weblisketSession} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::session::WeblisketSession'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::session::WeblisketSession'))->new($hashMap, $pageContext);
            $self->{httpServletRequest} = $pageContext->getRequest();
            $self->{portion} = ($java::lang::Object::jloaded{'org::allbinary::business::installer::Portion'} // java::lang::Object::jload('org::allbinary::business::installer::Portion'))->new($hashMap);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PAYMENTERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CONSTRUCTOR}, $e);
            }
            die $e;
            } else { die $jexception; }}
    return $self;
}


sub insert {
    my ($self) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::insert');
        try {
            my $paymentGatewayInterface = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory'))->new()->getInstance($self->{httpServletRequest});
            $paymentGatewayInterface->setStoreName($self->{weblisketSession}->getStoreName());
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'))->getInstance()->add($paymentGatewayInterface);
            my $success = "Successfully Added New Payment Gateway";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "insert()");
            }
            return ($success // 'null') . "<br/>";
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to add";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "add()", $e);
            }
            return ($error // 'null') . "<br>" . "Exception: " . ($e // 'null') . "<br>";
            } else { die $jexception; }}
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        try {
            my $paymentGatewayInterface = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory'))->new()->getInstance($self->{httpServletRequest});
            $paymentGatewayInterface->setStoreName($self->{weblisketSession}->getStoreName());
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Gateway Name: ");
                $stringBuffer->append($paymentGatewayInterface->getName());
                $stringBuffer->append(" HashMap=");
                $stringBuffer->append(java::lang::Object::jstring($paymentGatewayInterface->toHashMap(1)));
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "update()");
            }
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'))->getInstance()->update($paymentGatewayInterface);
            my $success = "Successfully Updated Payment Gateway information";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "update()");
            }
            return ($success // 'null') . "<br/>";
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to update payment gateway information";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "update()", $e);
            }
            return ($error // 'null') . "<br/>" . "Exception: " . ($e // 'null') . "<br/>";
            } else { die $jexception; }}
}


sub delete {
    my ($self) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::delete');
        try {
            my $paymentGatewayInterface = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory'))->new()->getInstance($self->{httpServletRequest});
            $paymentGatewayInterface->setStoreName($self->{weblisketSession}->getStoreName());
            my $storeName = $paymentGatewayInterface->getStoreName();
            my $gatewayName = $paymentGatewayInterface->getName();
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'))->getInstance()->remove($storeName, ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil'))->getInstance()->get($gatewayName));
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Successfully Removed payment gateway where store name=");
            $stringBuffer->append($storeName);
            $stringBuffer->append(" and gateway name=");
            $stringBuffer->append($gatewayName);
            my $success = java::lang::Object::jstring($stringBuffer);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "delete()");
            }
            return ($success // 'null') . "<br/>";
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to remove payment gateway from table";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "remove()", $e);
            }
            return ($error // 'null') . "<br/>" . "Exception: " . ($e // 'null') . "<br>";
            } else { die $jexception; }}
}


sub drop {
    my ($self) = @_;
    return $self->SUPER::drop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::drop');
        try {
            my $success = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'))->getInstance()->dropTable();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, $self->{commonStrings}->{DROP});
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to drop payment transaction result table";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{DROP}, $e);
            }
            return $error;
            } else { die $jexception; }}
}


sub create {
    my ($self) = @_;
    return $self->SUPER::create(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::create');
        try {
            my $success = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'))->getInstance()->createTable();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "create()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to create payment transaction result table";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "create()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


sub restore {
    my ($self) = @_;
    return $self->SUPER::restore(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::restore');
        try {
            my $success = "Restore Successful";
            my $result = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::AbSqlTableUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::AbSqlTableUtil'))->getInstance()->restoreTable(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'))->getInstance(), $self->{portion});
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "restore()");
            }
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to restore backup";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "restore()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


sub backup {
    my ($self) = @_;
    return $self->SUPER::backup(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::backup');
        try {
            my $success = "Restore Successful";
            my $result = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::AbSqlTableUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::AbSqlTableUtil'))->getInstance()->backupTable(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'))->getInstance());
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "backup()");
            }
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to make backup";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "backup()", $e);
            }
            return $error;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::business::installer::Portion ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory ();
# lazy: use org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil ();
# lazy: use org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSession ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::sql::AbSqlTableUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::taghelpers::BasicTable ();

1;

