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

package org::allbinary::business::init::LicenseInitInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{id} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{serverVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getLicenseId {
    my ($self) = @_;
        return $self->{id};
}


sub getServer {
    my ($self, $index) = @_;
        return $self->{serverVector}->{objectArray}->[$index];
}


sub getNumberOfServers {
    my ($self) = @_;
        return $self->{serverVector}->size();
}


sub setLicenseId {
    my ($self, $value) = @_;
        $self->{id} = $value;
}


sub clearServers {
    my ($self) = @_;
        $self->{serverVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub setServer {
    my ($self, $value, $index) = @_;
        $self->{serverVector}->addAt($index, $value);
}


sub addServer {
    my ($self, $value) = @_;
        $self->{serverVector}->add($value);
}


sub getServerList {
    my ($self) = @_;
        return $self->{serverVector};
}


sub setServerList {
    my ($self, $servers) = @_;
        if (java::lang::Object::jsame(($java::lang::Object::jloaded{'org::allbinary::debug::DebugFactory'} // java::lang::Object::jload('org::allbinary::debug::DebugFactory'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::debug::NoDebug'} // java::lang::Object::jload('org::allbinary::debug::NoDebug'))->getInstance())
            ) {
            $self->{serverVector} = $servers;
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::debug::DebugFactory ();
# lazy: use org::allbinary::debug::NoDebug ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

