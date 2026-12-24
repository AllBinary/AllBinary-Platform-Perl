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

package org::allbinary::business::init::db::DbInitInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::init::db::DbConnectionInfo';


sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{directory} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::Directory'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::Directory'))->getInstance();
    $self->{httpData} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::HttpData'} // java::lang::Object::jload('org::allbinary::logic::communication::http::HttpData'))->getInstance();
    $self->{GET_URL} = "getUrl";
    $self->{PACKAGE} = ($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{DBINITPATH};
    $self->{initFileName} = undef unless exists $self->{initFileName};
    $self->{hasRead} = 0;
}


sub new {
    my ($class, $initFileName, $read) = @_;
    @{$java::lang::Object::jpre{$class}}{'hasRead'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->{initFileName} = $initFileName;
        if ($read) {
            $self->updateIfNeeded();
        } else {
            $self->setHasRead(1);
        }
    return $self;
}


sub getUrl {
    my ($self) = @_;
    return $self->SUPER::getUrl(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getUrl');
        my $url = $self->SUPER::getUrl();
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADER})) {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(($self->{httpData}->{URL_LABEL} // 'null') . ($url // 'null'), $self, $self->{GET_URL});
        }
        return $url;
}


# throws Exception
sub write {
    my ($self) = @_;
    return $self->SUPER::write(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::write');
        my $PATH = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath() // 'null') . ($self->{PACKAGE} // 'null'), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        $self->{directory}->create($PATH);
        my $FILEABPATH = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath() // 'null') . ($self->{PACKAGE} // 'null'), $self->{initFileName});
        try {
            my $newFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($FILEABPATH);
            $newFile->createNewFile();
            my $dataOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::DataOutputStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::DataOutputStreamFactory'))->getInstance()->getInstanceForAbFile($newFile);
            try {
                my $cryptedJdbcDriver = [unpack("C*", ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(1)->encrypt($self->getJdbcDriver()))];
                my $cryptedName = [unpack("C*", ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(2)->encrypt($self->getName()))];
                my $cryptedUserName = [unpack("C*", ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(3)->encrypt($self->getUserName()))];
                my $cryptedPassword = [unpack("C*", ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(4)->encrypt($self->getPassword()))];
                my $cryptedSchema = [unpack("C*", ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(5)->encrypt($self->getSchema()))];
                my $cryptedServer = [unpack("C*", ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(6)->encrypt($self->getServer()))];
                my $cryptedPort = [unpack("C*", ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(7)->encrypt($self->getPort()))];
                $dataOutputStream->writeUTF(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->encode($cryptedJdbcDriver));
                $dataOutputStream->writeUTF(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->encode($cryptedName));
                $dataOutputStream->writeUTF(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->encode($cryptedUserName));
                $dataOutputStream->writeUTF(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->encode($cryptedPassword));
                $dataOutputStream->writeUTF(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->encode($cryptedSchema));
                $dataOutputStream->writeUTF(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->encode($cryptedServer));
                $dataOutputStream->writeUTF(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->encode($cryptedPort));
                $self->{hasRead} = 0;
            } catch ($exception) { die $exception; } finally {
                ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($dataOutputStream);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADERERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE("Failed Write: " . (java::lang::Object::jstring($FILEABPATH) // 'null'), $self, "write", $e);
            }
            } else { die $jexception; }}
}


# throws Exception
sub load {
    my ($self) = @_;
    return $self->SUPER::load(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::load');
        my $FILEABPATH = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath() // 'null') . ($self->{PACKAGE} // 'null'), $self->{initFileName});
        try {
            my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($FILEABPATH);
            if ($file->isFile()) {
                my $iFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileInputStream'))->createFromAbFile($file);
                my $iData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbDataInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbDataInputStream'))->new($iFile);
                try {
                    my $decryptedJdbcDriver = pack("C*", @{($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->decode($iData->readUTF())});
                    my $decryptedName = pack("C*", @{($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->decode($iData->readUTF())});
                    my $decryptedUserName = pack("C*", @{($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->decode($iData->readUTF())});
                    my $decryptedPassword = pack("C*", @{($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->decode($iData->readUTF())});
                    my $decryptedSchema = pack("C*", @{($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->decode($iData->readUTF())});
                    my $decryptedServer = pack("C*", @{($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->decode($iData->readUTF())});
                    my $decryptedPort = pack("C*", @{($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->decode($iData->readUTF())});
                    $self->setJdbcDriver(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(1)->decrypt($decryptedJdbcDriver));
                    $self->setName(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(2)->decrypt($decryptedName));
                    $self->setUserName(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(3)->decrypt($decryptedUserName));
                    $self->setPassword(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(4)->decrypt($decryptedPassword));
                    $self->setSchema(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(5)->decrypt($decryptedSchema));
                    $self->setServer(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(6)->decrypt($decryptedServer));
                    $self->setPort(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(7)->decrypt($decryptedPort));
                    my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
                } catch ($exception) { die $exception; } finally {
                    ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($iData);
                }
            } else {
                $self->{hasRead} = 0;
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADER})) {
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Not a File - Failed Loading: " . (java::lang::Object::jstring($FILEABPATH) // 'null'), $self, $self->{commonStrings}->{LOAD});
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADERERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE("Failed Loading: " . (java::lang::Object::jstring($FILEABPATH) // 'null'), $self, $self->{commonStrings}->{LOAD}, $e);
            }
            } else { die $jexception; }}
}


sub setHasRead {
    my ($self, $value) = @_;
    return $self->SUPER::setHasRead(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHasRead');
        $self->{hasRead} = $value;
}


sub updateIfNeeded {
    my ($self) = @_;
    return $self->SUPER::updateIfNeeded(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateIfNeeded');
        try {
            if (!($self->{hasRead})) {
                $self->{hasRead} = 1;
                $self->load();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADERERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self, "updateIfNeeded", $e);
            }
            } else { die $jexception; }}
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        $self->updateIfNeeded();
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADER})) {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Name: " . ($self->SUPER::getName() // 'null'), $self, "getName");
        }
        return $self->SUPER::getName();
}


sub getUserName {
    my ($self) = @_;
    return $self->SUPER::getUserName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getUserName');
        $self->updateIfNeeded();
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADER})) {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Name: " . ($self->SUPER::getUserName() // 'null'), $self, "getUserName");
        }
        return $self->SUPER::getUserName();
}


sub getPassword {
    my ($self) = @_;
    return $self->SUPER::getPassword(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPassword');
        $self->updateIfNeeded();
        return $self->SUPER::getPassword();
}


sub getSchema {
    my ($self) = @_;
    return $self->SUPER::getSchema(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSchema');
        $self->updateIfNeeded();
        return $self->SUPER::getSchema();
}


sub getServer {
    my ($self) = @_;
    return $self->SUPER::getServer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getServer');
        $self->updateIfNeeded();
        return $self->SUPER::getServer();
}


sub getPort {
    my ($self) = @_;
    return $self->SUPER::getPort(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPort');
        $self->updateIfNeeded();
        return $self->SUPER::getPort();
}

use java::lang::Object ();
# lazy: use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::http::HttpData ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::io::AbDataInputStream ();
# lazy: use org::allbinary::logic::io::AbDataOutputStream ();
# lazy: use org::allbinary::logic::io::AbFileInputStream ();
# lazy: use org::allbinary::logic::io::DataOutputStreamFactory ();
# lazy: use org::allbinary::logic::io::StreamUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::directory::Directory ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::crypt::DatabaseEncoder ();
# lazy: use org::allbinary::logic::system::security::crypt::WeakCrypt ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::business::init::db::DbConnectionInfo ();

1;

