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

package admin::taghelpers::QuoteHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::taghelpers::BasicTable';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{abeClientInformation} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'))->getInstance();
    $self->{weblisketSession} = undef unless exists $self->{weblisketSession};
    $self->{storeFrontInterface} = undef unless exists $self->{storeFrontInterface};
    $self->{portion} = undef unless exists $self->{portion};
}


sub new {
    my ($class, $hashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        my $storeName = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME});
        if (defined($storeName)) {
            $self->{storeFrontInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($storeName);
        } else {
            $self->{storeFrontInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFront'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFront'))->new();
        }
        $self->{weblisketSession} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::session::WeblisketSession'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::session::WeblisketSession'))->new($hashMap, $pageContext);
        $self->{portion} = ($java::lang::Object::jloaded{'org::allbinary::business::installer::Portion'} // java::lang::Object::jload('org::allbinary::business::installer::Portion'))->new($hashMap);
    return $self;
}


# throws Exception
sub emailUser {
    my ($self, $quoteRequest) = @_;
    return $self->SUPER::emailUser(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::quoterequest::QuoteRequest'))) && __PACKAGE__->can('SUPER::emailUser');
        my $user = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::UserEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::UserEntityFactory'))->getInstance()->getUser($quoteRequest->getUserName());
        my $userEmailSubject = "Quote Request Receipt";
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("This is just a verification email. ");
        $stringBuffer->append("We usually respond to quote request within 24 hours.");
        $stringBuffer->append("\n\nThank You For Your Business.");
        my $userEmailTextBody = java::lang::Object::jstring($stringBuffer);
        my $basicEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::StoreEmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::StoreEmailInfo'))->new($self->{storeFrontInterface}, $userEmailSubject, $userEmailTextBody);
        my $emailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::EmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::EmailInfo'))->new($basicEmailInfo);
        my $userEmailEventHandler = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons'))->getInstance()->getInstance($self->{abeClientInformation}, ($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::QUOTEREQUEST // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'QUOTEREQUEST')), $user);
        $userEmailEventHandler->receiveEmailInfo(($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::QUOTEREQUEST // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'QUOTEREQUEST')), $emailInfo);
}


# throws Exception
sub emailAdmins {
    my ($self, $quoteRequest) = @_;
    return $self->SUPER::emailAdmins(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::quoterequest::QuoteRequest'))) && __PACKAGE__->can('SUPER::emailAdmins');
        my $adminEmailSubject = "Quote Request";
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("\nUserName: ");
        $stringBuffer->append($quoteRequest->getUserName());
        $stringBuffer->append("\nProject Info: \n");
        $stringBuffer->append($quoteRequest->getProjectInfo());
        $stringBuffer->append("\nUser Comments: \n");
        $stringBuffer->append($quoteRequest->getUserComments());
        $stringBuffer->append("\nBudget: \n");
        $stringBuffer->append($quoteRequest->getBudget());
        $stringBuffer->append("\nTime Frame: \n");
        $stringBuffer->append($quoteRequest->getTimeFrame());
        $stringBuffer->append("\nComments: \n");
        $stringBuffer->append($quoteRequest->getComments());
        my $adminEmailTextBody = java::lang::Object::jstring($stringBuffer);
        my $basicEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::StoreEmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::StoreEmailInfo'))->new($self->{storeFrontInterface}, $adminEmailSubject, $adminEmailTextBody);
        my $emailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::EmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::EmailInfo'))->new($basicEmailInfo);
        my $storeAdminUserEmailEventHandler = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons'))->getInstance()->getInstance($self->{abeClientInformation}, ($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::QUOTEREQUEST // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'QUOTEREQUEST')));
        my $adminUserEmailEventHandler = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons'))->getInstance()->getInstance(($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::QUOTEREQUEST // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'QUOTEREQUEST')), $self->{abeClientInformation}, $self->{storeFrontInterface});
        $storeAdminUserEmailEventHandler->receiveEmailInfo(($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::QUOTEREQUEST // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'QUOTEREQUEST')), $emailInfo);
        $adminUserEmailEventHandler->receiveEmailInfo(($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::QUOTEREQUEST // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'QUOTEREQUEST')), $emailInfo);
}


# throws Exception
sub email {
    my ($self) = @_;
    return $self->SUPER::email(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::email');
        try {
            my $quoteRequestEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory'))->getInstance()->getQuoteRequestEntityInstance();
            my $userName = $self->{weblisketSession}->getUserName();
            my $vector = $quoteRequestEntity->getIds($userName);
            my $id = 0;
            my $size = $vector->size();
            for (my $index = 0; $index < $size; $index++) {
                my $nextId = int(($vector->get($index)) // java::lang::Object::jnpe());
                if ($id < $nextId) {
                    $id = $nextId;
                }
            }
            my $quoteRequest = $quoteRequestEntity->get($userName, $id);
            if (defined($quoteRequest)) {
                $self->emailUser($quoteRequest);
                $self->emailAdmins($quoteRequest);
                return "Thank You For Your Business.<p/>";
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "No Quote Request");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGINGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "email", $e);
            }
            return "Thank You For Your Business.<p>";
            } else { die $jexception; }}
}


sub drop {
    my ($self) = @_;
    return $self->SUPER::drop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::drop');
        try {
            my $success = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory'))->getInstance()->getQuoteRequestEntityInstance()->dropTable();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, $self->{commonStrings}->{DROP});
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to drop QuoteRequest table";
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
            my $success = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory'))->getInstance()->getQuoteRequestEntityInstance()->createTable();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "create()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to create new QuoteRequest table";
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
            my $result = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::AbSqlTableUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::AbSqlTableUtil'))->getInstance()->restoreTable(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory'))->getInstance()->getQuoteRequestEntityInstance(), $self->{portion});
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
            my $result = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::AbSqlTableUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::AbSqlTableUtil'))->getInstance()->backupTable(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory'))->getInstance()->getQuoteRequestEntityInstance());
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
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFront ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::installer::Portion ();
# lazy: use org::allbinary::business::user::UserInterface ();
# lazy: use org::allbinary::business::user::quoterequest::QuoteRequest ();
# lazy: use org::allbinary::data::tables::user::UserEntityFactory ();
# lazy: use org::allbinary::data::tables::user::quoterequest::QuoteRequestEntity ();
# lazy: use org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSession ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::smtp::event::UserEmailEventNameData ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons ();
# lazy: use org::allbinary::logic::communication::smtp::info::BasicEmailInfo ();
# lazy: use org::allbinary::logic::communication::smtp::info::EmailInfo ();
# lazy: use org::allbinary::logic::communication::smtp::info::StoreEmailInfo ();
# lazy: use org::allbinary::logic::communication::sql::AbSqlTableUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::taghelpers::BasicTable ();

1;

