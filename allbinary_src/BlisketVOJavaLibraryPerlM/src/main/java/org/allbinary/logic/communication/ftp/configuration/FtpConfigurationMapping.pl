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

package org::allbinary::logic::communication::ftp::configuration::FtpConfigurationMapping;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tables::TableMappingInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{ftpConfigurationInterface} = undef unless exists $self->{ftpConfigurationInterface};
}


sub new {
    my ($class, $ftpConfigurationInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{ftpConfigurationInterface} = $ftpConfigurationInterface;
    return $self;
}


sub toHashMap {
    my ($self) = @_;
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData::SERVER // java::lang::Object::jstatic('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData', 'SERVER')), $self->{ftpConfigurationInterface}->getServer());
        $hashMap->put(($org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData::USERNAME // java::lang::Object::jstatic('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData', 'USERNAME')), $self->{ftpConfigurationInterface}->getUserName());
        $hashMap->put(($org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData::PASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData', 'PASSWORD')), $self->{ftpConfigurationInterface}->getPassword());
        $hashMap->put(($org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData::PATH // java::lang::Object::jstatic('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData', 'PATH')), $self->{ftpConfigurationInterface}->getPath());
        return $hashMap;
}


# throws Exception
sub getKey {
    my ($self) = @_;
        return ($org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData', 'NAME'));
}


# throws Exception
sub toVector {
    my ($self) = @_;
        my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $vector->add($self->{ftpConfigurationInterface}->getServer());
        $vector->add($self->{ftpConfigurationInterface}->getUserName());
        $vector->add($self->{ftpConfigurationInterface}->getPassword());
        $vector->add($self->{ftpConfigurationInterface}->getPath());
        return $vector;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::data::tables::TableMappingInterface ();
# lazy: use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData ();

1;

