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

package org::allbinary::logic::communication::smtp::event::modules::event::user::UserEmailEventListenerModule;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{userInterface} = undef unless exists $self->{userInterface};
}


sub new {
    my ($class, $userInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{userInterface} = $userInterface;
    return $self;
}


# throws Exception
sub onEmailSendFailure {
    my ($self, $emailEvent) = @_;
        my $to = $self->{userInterface}->getSecondaryEmail();
        my $email = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::BasicEmail'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::BasicEmail'))->new($emailEvent->getEmailInfo(), $to);
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::queue::EmailQueueFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::queue::EmailQueueFactory'))->getInstance()->offer($email->getEmail());
}


# throws Exception
sub onEmailSendRequest {
    my ($self, $emailEvent) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGING})) {
            $self->{logUtil}->putF("Add Email To Que For Sending: " . (java::lang::Object::jstring($emailEvent) // 'null'), $self, "onEmailSendRequest");
        }
        my $to = $self->{userInterface}->getMainEmail();
        my $email = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::BasicEmail'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::BasicEmail'))->new($emailEvent->getEmailInfo(), $to);
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::queue::EmailQueueFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::queue::EmailQueueFactory'))->getInstance()->offer($email->getEmail());
}

use java::lang::Object ();
# lazy: use org::allbinary::business::user::UserInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::smtp::BasicEmail ();
# lazy: use org::allbinary::logic::communication::smtp::EmailInterface ();
# lazy: use org::allbinary::logic::communication::smtp::event::EmailEvent ();
use org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface ();
# lazy: use org::allbinary::logic::communication::smtp::queue::EmailQueueFactory ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

