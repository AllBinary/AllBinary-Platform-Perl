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

package org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationMapping;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tables::TableMappingInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{emailServerConfigurationInterface} = undef unless exists $self->{emailServerConfigurationInterface};
}


sub new {
    my ($class, $emailServerConfigurationInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{emailServerConfigurationInterface} = $emailServerConfigurationInterface;
    return $self;
}


sub toHashMap {
    my ($self) = @_;
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData::SERVER // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData', 'SERVER')), $self->{emailServerConfigurationInterface}->getSmtpServer());
        $hashMap->put(($org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData::ACCOUNT // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData', 'ACCOUNT')), $self->{emailServerConfigurationInterface}->getAccountName());
        $hashMap->put(($org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData::PASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData', 'PASSWORD')), $self->{emailServerConfigurationInterface}->getPassword());
        return $hashMap;
}


# throws Exception
sub getKey {
    my ($self) = @_;
        return ($org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData', 'NAME'));
}


# throws Exception
sub toVector {
    my ($self) = @_;
        my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $vector->add($self->{emailServerConfigurationInterface}->getSmtpServer());
        return $vector;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::data::tables::TableMappingInterface ();
# lazy: use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData ();

1;

