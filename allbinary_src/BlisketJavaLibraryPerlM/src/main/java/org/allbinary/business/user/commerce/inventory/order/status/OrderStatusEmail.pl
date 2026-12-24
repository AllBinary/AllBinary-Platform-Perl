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

package org::allbinary::business::user::commerce::inventory::order::status::OrderStatusEmail;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{abeClientInformation} = undef unless exists $self->{abeClientInformation};
    $self->{orderHistory} = undef unless exists $self->{orderHistory};
    $self->{storeFrontInterface} = undef unless exists $self->{storeFrontInterface};
    $self->{user} = undef unless exists $self->{user};
}


sub new {
    my ($class, $abeClientInformation, $orderHistory) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{abeClientInformation} = $abeClientInformation;
        $self->{orderHistory} = $orderHistory;
        my $storeName = $orderHistory->getStoreName();
        $self->{storeFrontInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($storeName);
        $self->{user} = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::UserEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::UserEntityFactory'))->getInstance()->getUser($orderHistory->getUserName());
    return $self;
}


# throws Exception
sub process {
    my ($self) = @_;
        $self->notifyStoreAdmin();
        $self->notifyUser();
}


# throws Exception
sub notifyStoreAdmin {
    my ($self) = @_;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGING})) {
                $self->{logUtil}->putF("Order Email", $self, "emailStoreAdmin");
            }
            my $adminEmailSubject = "Order " . ($self->{orderHistory}->getStatus() // 'null') . " Attempt";
            my $adminEmailTextBody = "Order attempt: " . ($self->{orderHistory}->getId() // 'null') . " Preprocessing by: " . ($self->{user}->getUserName() // 'null');
            my $adminBasicEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::AdminEmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::AdminEmailInfo'))->new($adminEmailSubject, $adminEmailTextBody);
            my $storeAdminBasicEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::StoreEmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::StoreEmailInfo'))->new($self->{storeFrontInterface}, $adminEmailSubject, $adminEmailTextBody);
            my $storeAdminEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::EmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::EmailInfo'))->new($storeAdminBasicEmailInfo);
            my $adminEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::EmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::EmailInfo'))->new($adminBasicEmailInfo);
            my $userEmailEventNameData = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::UserEmailEventNameData'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData'))->getInstance($self->{orderHistory}->getStatus());
            my $adminUserEmailEventHandler = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons'))->getInstance()->getInstance($self->{abeClientInformation}, $userEmailEventNameData);
            my $storeAdminUserEmailEventHandler = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons'))->getInstance()->getInstance($userEmailEventNameData, $self->{abeClientInformation}, $self->{storeFrontInterface});
            $storeAdminUserEmailEventHandler->receiveEmailInfo($userEmailEventNameData, $storeAdminEmailInfo);
            $adminUserEmailEventHandler->receiveEmailInfo($userEmailEventNameData, $adminEmailInfo);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGINGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "emailAdmin", $e);
            }
            } else { die $jexception; }}
}


# throws Exception
sub notifyUser {
    my ($self) = @_;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGING})) {
                $self->{logUtil}->putF("Email User", $self, "notifyUser()");
            }
            my $subject = "Order " . ($self->{orderHistory}->getStatus() // 'null') . " Attempt";
            my $textBody = "Order attempt: " . ($self->{orderHistory}->getId() // 'null') . " Preprocessing by: " . ($self->{user}->getUserName() // 'null');
            my $basicEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::StoreEmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::StoreEmailInfo'))->new($self->{storeFrontInterface}, $subject, $textBody);
            my $emailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::EmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::EmailInfo'))->new($basicEmailInfo);
            my $userEmailEventNameData = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::UserEmailEventNameData'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData'))->getInstance($self->{orderHistory}->getStatus());
            my $userEmailEventHandler = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons'))->getInstance()->getInstance($self->{abeClientInformation}, $userEmailEventNameData, $self->{user});
            $userEmailEventHandler->receiveEmailInfo($userEmailEventNameData, $emailInfo);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGINGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "notifyUser", $e);
            }
            die $e;
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::UserInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderHistory ();
# lazy: use org::allbinary::data::tables::user::UserEntityFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::smtp::event::UserEmailEventNameData ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons ();
# lazy: use org::allbinary::logic::communication::smtp::info::AdminEmailInfo ();
# lazy: use org::allbinary::logic::communication::smtp::info::BasicEmailInfo ();
# lazy: use org::allbinary::logic::communication::smtp::info::EmailInfo ();
# lazy: use org::allbinary::logic::communication::smtp::info::StoreEmailInfo ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

