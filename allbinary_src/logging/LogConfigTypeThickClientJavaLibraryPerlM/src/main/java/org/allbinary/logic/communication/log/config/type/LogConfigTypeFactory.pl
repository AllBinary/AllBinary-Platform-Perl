# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NO_DESCRIPTION} = "No Description";
    $self->{OS} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Operating System", $self->{NO_DESCRIPTION});
    $self->{FACTORYERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Factory Error", $self->{NO_DESCRIPTION});
    $self->{FILE} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("File", $self->{NO_DESCRIPTION});
    $self->{FILEERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("File Error", $self->{NO_DESCRIPTION});
    $self->{IDLOGGING} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("ID Logging", $self->{NO_DESCRIPTION});
    $self->{REPLACE} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Replace", $self->{NO_DESCRIPTION});
    $self->{REPLACE_INFO} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Replace Info", $self->{NO_DESCRIPTION});
    $self->{REPLACEERROR} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigType'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigType'))->new("Replace Error", $self->{NO_DESCRIPTION});
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        ($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->add($self->{OS});
        ($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->add($self->{FACTORYERROR});
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigType ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

