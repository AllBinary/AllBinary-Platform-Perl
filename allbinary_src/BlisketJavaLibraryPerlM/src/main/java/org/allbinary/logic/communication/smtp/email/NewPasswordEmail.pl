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

package org::allbinary::logic::communication::smtp::email::NewPasswordEmail;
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
    $self->{userInterface} = undef unless exists $self->{userInterface};
    $self->{newPassword} = undef unless exists $self->{newPassword};
}


sub new {
    my ($class, $abeClientInformation, $userInterface, $newPassword) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{abeClientInformation} = $abeClientInformation;
        $self->{userInterface} = $userInterface;
        $self->{newPassword} = $newPassword;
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
                $self->{logUtil}->putF("notifyStoreAdmin", $self, "notifyStoreAdmin");
            }
            my $emailSubject = "New Password For User: " . ($self->{userInterface}->getUserName() // 'null');
            my $emailBody = "New Password: " . ($self->{newPassword} // 'null');
            my $basicEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::AdminEmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::AdminEmailInfo'))->new($emailSubject, $emailBody);
            my $emailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::EmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::EmailInfo'))->new($basicEmailInfo);
            my $adminUserEmailEventHandler = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons'))->getInstance()->getInstance($self->{abeClientInformation}, ($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::NEWPASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'NEWPASSWORD')));
            $adminUserEmailEventHandler->receiveEmailInfo(($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::NEWPASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'NEWPASSWORD')), $emailInfo);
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
            my $subject = "New Password";
            my $body = "New Password: " . ($self->{newPassword} // 'null');
            my $basicEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::AdminEmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::AdminEmailInfo'))->new($subject, $body);
            my $emailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::EmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::EmailInfo'))->new($basicEmailInfo);
            my $userEmailEventHandler = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons'))->getInstance()->getInstance($self->{abeClientInformation}, ($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::NEWPASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'NEWPASSWORD')), $self->{userInterface});
            $userEmailEventHandler->receiveEmailInfo(($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::NEWPASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'NEWPASSWORD')), $emailInfo);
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
# lazy: use org::allbinary::business::user::UserInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::smtp::event::UserEmailEventNameData ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons ();
# lazy: use org::allbinary::logic::communication::smtp::info::AdminEmailInfo ();
# lazy: use org::allbinary::logic::communication::smtp::info::BasicEmailInfo ();
# lazy: use org::allbinary::logic::communication::smtp::info::EmailInfo ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

