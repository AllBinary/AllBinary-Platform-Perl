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

package org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getEventHandler {
    my ($self, $abeClientInformation, $userEmailEventNameData, $userVector) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGING})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Returning UserEmailEventHandler for ");
            $stringBuffer->appendint($userVector->size());
            $stringBuffer->append(" users.");
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "getEventHandler");
        }
        my $userEmailEventHandler = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler'))->new();
        $userEmailEventHandler->addListener_jsig_UserEmailEventListenerInterface(($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::modules::log::LogUserEmailEventListenerModule'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::modules::log::LogUserEmailEventListenerModule'))->new());
        my $size = $userVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $userInterface = $userVector->get($index);
            my $vector = 'org::allbinary::logic::communication::smtp::event::handler::EmailEventHandlerUtil'->getUserEmailEventListenerVector($abeClientInformation, $userEmailEventNameData, $userInterface);
            $userEmailEventHandler->addListener_jsig_BasicArrayList($vector);
        }
        return $userEmailEventHandler;
}


# throws Exception
sub getUserEmailEventListenerVector {
    my ($class, $abeClientInformation, $userEmailEventNameData, $userInterface) = @_;
        my $userConfigurationInterface = $userInterface->getUserConfigurationInterface();
        my $userEmailConfigurationInterface = $userConfigurationInterface->getUserEmailConfigurationInterface();
        my $userEmailEventsConfigurationInterface = $userEmailConfigurationInterface->getUserEmailEventsConfigurationInterface();
        my $userEmailEventListenerInterface = $userEmailEventsConfigurationInterface->getEventListener($abeClientInformation, $userEmailEventNameData, $userInterface);
        my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $vector->add($userEmailEventListenerInterface);
        return $vector;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::user::UserInterface ();
# lazy: use org::allbinary::business::user::modules::configuration::UserConfigurationInterface ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationInterface ();
# lazy: use org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface ();
# lazy: use org::allbinary::logic::communication::smtp::event::UserEmailEventNameData ();
# lazy: use org::allbinary::logic::communication::smtp::event::modules::log::LogUserEmailEventListenerModule ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler ();

1;

