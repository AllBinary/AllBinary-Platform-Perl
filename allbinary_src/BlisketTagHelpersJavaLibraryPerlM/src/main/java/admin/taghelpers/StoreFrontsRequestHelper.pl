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

package admin::taghelpers::StoreFrontsRequestHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::taghelpers::ModifyTable';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{abeClientInformation} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'))->getInstance();
    $self->{pageContext} = undef unless exists $self->{pageContext};
    $self->{request} = undef unless exists $self->{request};
    $self->{weblisketSession} = undef unless exists $self->{weblisketSession};
    $self->{storeName} = undef unless exists $self->{storeName};
    $self->{modifyingStoreFrontInterface} = undef unless exists $self->{modifyingStoreFrontInterface};
    $self->{portion} = undef unless exists $self->{portion};
}


sub new {
    my ($class, $hashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{pageContext} = $pageContext;
        $self->{request} = $pageContext->getRequest();
        $self->{weblisketSession} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::session::WeblisketSession'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::session::WeblisketSession'))->new($hashMap, $pageContext);
        $self->{portion} = ($java::lang::Object::jloaded{'org::allbinary::business::installer::Portion'} // java::lang::Object::jload('org::allbinary::business::installer::Portion'))->new($hashMap);
        $self->getFormData();
    return $self;
}


# throws Exception
sub getFormData {
    my ($self) = @_;
    return $self->SUPER::getFormData(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFormData');
        $self->{storeName} = $self->{weblisketSession}->getStoreName();
        $self->{modifyingStoreFrontInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFront'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFront'))->new($self->{request});
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        try {
            my $success = "Updated Successfully";
            my $hashMapData = $self->{modifyingStoreFrontInterface}->toHashMap();
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'))->getInstance()->getStoreFrontsEntityInstance()->update($hashMapData);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "update()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to update storefronts table";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "update()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws Exception
sub sendStoreCreatedEmails {
    my ($self) = @_;
    return $self->SUPER::sendStoreCreatedEmails(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::sendStoreCreatedEmails');
        my $storeManagerEmailSubject = "Store Manager Nofification For Store: " . ($self->{modifyingStoreFrontInterface}->getName() // 'null');
        my $adminEmailSubject = "Admin Notification For Store: " . ($self->{modifyingStoreFrontInterface}->getName() // 'null');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Store Created: ");
        $stringBuffer->append($self->{modifyingStoreFrontInterface}->getName());
        $stringBuffer->append("\n\n");
        $stringBuffer->append("Click here for the Admin Interface:\n");
        $stringBuffer->append($self->{modifyingStoreFrontInterface}->getCurrentHomeHostName());
        $stringBuffer->append("/admin/login.jsp\n\n");
        $stringBuffer->append("Goto Your Store:\n");
        $stringBuffer->append($self->{modifyingStoreFrontInterface}->getCurrentHomeHostName());
        $stringBuffer->append($self->{modifyingStoreFrontInterface}->getName());
        $stringBuffer->append("/index.jsp");
        $stringBuffer->append("\n\n");
        $stringBuffer->append("UserName: ");
        $stringBuffer->append($self->{weblisketSession}->getUserName());
        my $adminEmailTextBody = java::lang::Object::jstring($stringBuffer);
        my $adminBasicEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::AdminEmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::AdminEmailInfo'))->new($adminEmailSubject, $adminEmailTextBody);
        my $storeAdminBasicEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::StoreEmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::StoreEmailInfo'))->new($self->{modifyingStoreFrontInterface}, $storeManagerEmailSubject, $adminEmailTextBody);
        my $storeAdminEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::EmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::EmailInfo'))->new($storeAdminBasicEmailInfo);
        my $adminEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::EmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::EmailInfo'))->new($adminBasicEmailInfo);
        my $adminUserEmailEventHandler = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons'))->getInstance()->getInstance($self->{abeClientInformation}, ($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::STORECREATED // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'STORECREATED')));
        my $storeAdminUserEmailEventHandler = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons'))->getInstance()->getInstance(($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::STORECREATED // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'STORECREATED')), $self->{abeClientInformation}, $self->{modifyingStoreFrontInterface});
        $storeAdminUserEmailEventHandler->receiveEmailInfo(($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::STORECREATED // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'STORECREATED')), $storeAdminEmailInfo);
        $adminUserEmailEventHandler->receiveEmailInfo(($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::STORECREATED // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'STORECREATED')), $adminEmailInfo);
}


sub install {
    my ($self) = @_;
    return $self->SUPER::install(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::install');
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Intall StoreFront Successfully: ");
            $stringBuffer->appendint(int(int($self->{portion}->getCurrent() // java::lang::Object::jnpe())));
            $stringBuffer->append(" of ");
            $stringBuffer->appendint(int(int($self->{portion}->getTotal() // java::lang::Object::jnpe())));
            my $success = java::lang::Object::jstring($stringBuffer);
            $self->{modifyingStoreFrontInterface}->install(int($self->{portion}->getCurrent() // java::lang::Object::jnpe()), int($self->{portion}->getTotal() // java::lang::Object::jnpe()));
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "install()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to Install storefront";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "install()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


sub insert {
    my ($self) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::insert');
        try {
            my $success = "Added Successfully";
            my $values = $self->{modifyingStoreFrontInterface}->toVector();
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'))->getInstance()->getStoreFrontsEntityInstance()->insert($values);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "insert()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to add storefront";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "insert()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


sub delete {
    my ($self) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::delete');
        try {
            my $success = "Delete Successfully";
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'))->getInstance()->getStoreFrontsEntityInstance()->delete($self->{storeName});
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "delete()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to delete storefronts table";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "delete()", $e);
            }
            return $error;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFront ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::installer::Portion ();
# lazy: use org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSession ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::smtp::event::UserEmailEventNameData ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons ();
# lazy: use org::allbinary::logic::communication::smtp::info::AdminEmailInfo ();
# lazy: use org::allbinary::logic::communication::smtp::info::BasicEmailInfo ();
# lazy: use org::allbinary::logic::communication::smtp::info::EmailInfo ();
# lazy: use org::allbinary::logic::communication::smtp::info::StoreEmailInfo ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::taghelpers::ModifyTable ();

1;

