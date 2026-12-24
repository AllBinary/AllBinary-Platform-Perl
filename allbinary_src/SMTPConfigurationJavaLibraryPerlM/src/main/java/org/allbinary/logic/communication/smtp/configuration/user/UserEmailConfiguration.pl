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

package org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{userEmailEventsConfigurationInterface} = undef unless exists $self->{userEmailEventsConfigurationInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of UserEmailConfiguration takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGING})) {
            $self->{logUtil}->putF($self->{commonStrings}->{CONSTRUCTOR}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
        $self->setUserEmailEventsConfigurationInterface(($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration'))->new());
    return $self;
}


sub _new1 {
    my ($class, $hashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGING})) {
            $self->{logUtil}->putF($self->{commonStrings}->{CONSTRUCTOR}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
        $self->setUserEmailEventsConfigurationInterface(($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration'))->new($hashMap));
    return $self;
}


sub getUserEmailEventsConfigurationInterface {
    my ($self) = @_;
        return $self->{userEmailEventsConfigurationInterface};
}


sub setUserEmailEventsConfigurationInterface {
    my ($self, $userEmailEventsConfigurationInterface) = @_;
        $self->{userEmailEventsConfigurationInterface} = $userEmailEventsConfigurationInterface;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface ();

1;

