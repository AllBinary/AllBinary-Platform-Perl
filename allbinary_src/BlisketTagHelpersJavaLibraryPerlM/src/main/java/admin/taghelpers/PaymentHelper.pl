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

package admin::taghelpers::PaymentHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::taghelpers::Table';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{weblisketSession} = undef unless exists $self->{weblisketSession};
    $self->{request} = undef unless exists $self->{request};
    $self->{value} = undef unless exists $self->{value};
    $self->{portion} = undef unless exists $self->{portion};
}


sub new {
    my ($class, $hashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{request} = $pageContext->getRequest();
        $self->{weblisketSession} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::session::WeblisketSession'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::session::WeblisketSession'))->new($hashMap, $pageContext);
        $self->{portion} = ($java::lang::Object::jloaded{'org::allbinary::business::installer::Portion'} // java::lang::Object::jload('org::allbinary::business::installer::Portion'))->new($hashMap);
        $self->getFormData();
    return $self;
}


sub getFormData {
    my ($self) = @_;
    return $self->SUPER::getFormData(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFormData');
        $self->{value} = $self->{request}->getParameter("VALUE");
}


sub insert {
    my ($self) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::insert');
        try {
            my $success = "Successfully Added Payment";
            my $paymentEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'))->getInstance()->getPaymentEntityInstance();
            my $paymentInterface = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::PaymentFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::PaymentFactory'))->getInstance($self->{request});
            $paymentEntity->add($self->{weblisketSession}->getUserName(), $paymentInterface);
            $paymentEntity->setDefault($self->{weblisketSession}->getUserName(), $paymentEntity->getLastId($self->{weblisketSession}->getUserName()));
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "addPayment()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to add Payment";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "addPayment()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


sub select {
    my ($self) = @_;
    return $self->SUPER::select(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::select');
        try {
            my $success = "Successfully Selected Payment";
            my $paymentEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'))->getInstance()->getPaymentEntityInstance();
            $paymentEntity->setDefault($self->{weblisketSession}->getUserName(), $self->{value});
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "selectPayment()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to select Payment";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "selectPayment()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


sub delete {
    my ($self) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::delete');
        try {
            my $success = "Successfully Removed Payment";
            my $paymentEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'))->getInstance()->getPaymentEntityInstance();
            $paymentEntity->remove($self->{weblisketSession}->getUserName(), $self->{value});
            my $paymentInterface = $paymentEntity->getDefault($self->{weblisketSession}->getUserName());
            if (!defined($paymentInterface)) {
                $paymentEntity->setDefault($self->{weblisketSession}->getUserName(), $paymentEntity->getLastId($self->{weblisketSession}->getUserName()));
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "removePayment()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to remove Payment";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "removePayment()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


sub drop {
    my ($self) = @_;
    return $self->SUPER::drop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::drop');
        try {
            my $paymentEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'))->getInstance()->getPaymentEntityInstance();
            my $success = $paymentEntity->dropTable();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, $self->{commonStrings}->{DROP});
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to drop Admin table";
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
            my $paymentEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'))->getInstance()->getPaymentEntityInstance();
            my $success = $paymentEntity->createTable();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "create()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to create user table";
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
            my $result = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::AbSqlTableUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::AbSqlTableUtil'))->getInstance()->restoreTable(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'))->getInstance()->getPaymentEntityInstance(), $self->{portion});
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
            my $success = "Backup Successful";
            my $result = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::AbSqlTableUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::AbSqlTableUtil'))->getInstance()->backupTable(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory'))->getInstance()->getPaymentEntityInstance());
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


# throws LicensingException
sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        return $self->{commonStrings}->{NOT_IMPLEMENTED};
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::business::installer::Portion ();
# lazy: use org::allbinary::business::user::commerce::money::payment::PaymentFactory ();
# lazy: use org::allbinary::business::user::commerce::money::payment::PaymentInterface ();
# lazy: use org::allbinary::data::tables::user::commerce::money::payment::PaymentEntity ();
# lazy: use org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSession ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::sql::AbSqlTableUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::taghelpers::Table ();

1;

