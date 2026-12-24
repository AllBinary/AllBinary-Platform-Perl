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

package org::allbinary::business::context::configuration::ContextConfiguration;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::context::configuration::ContextConfigurationInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{emailServerConfigurationInterface} = undef unless exists $self->{emailServerConfigurationInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of ContextConfiguration takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "ContextConfiguration");
        $self->setEmailServerConfigurationInterface(($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration'))->new());
    return $self;
}


sub _new1 {
    my ($class, $hashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "ContextConfiguration(HashMap)");
        $self->setEmailServerConfigurationInterface(($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration'))->new($hashMap));
    return $self;
}


sub getEmailServerConfigurationInterface {
    my ($self) = @_;
        return $self->{emailServerConfigurationInterface};
}


sub setEmailServerConfigurationInterface {
    my ($self, $emailServerConfigurationInterface) = @_;
        $self->{emailServerConfigurationInterface} = $emailServerConfigurationInterface;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::business::context::configuration::ContextConfigurationInterface ();

1;

