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

package org::allbinary::business::init::InstallerInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::init::InstallerInfo'->new() };
our $INITFILENAME = "installerdata.dat";
tie our $PACKAGE, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{INIT_PATH} };
tie our $userName, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING} };
tie our $password, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING} };
our $hasRead = 0;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub write {
    my ($self) = @_;
        my $FILEABPATH = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath() // 'null') . ($org::allbinary::business::init::InstallerInfo::PACKAGE // 'null'), $org::allbinary::business::init::InstallerInfo::INITFILENAME);
        try {
            my $newFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($FILEABPATH);
            $newFile->createNewFile();
            my $dataOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::DataOutputStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::DataOutputStreamFactory'))->getInstance()->getInstanceForAbFile($newFile);
            my $cryptedUserName = [unpack("C*", ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(1)->encrypt($self->getUserName()))];
            my $cryptedPassword = [unpack("C*", ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(2)->encrypt($self->getPassword()))];
            $dataOutputStream->writeUTF(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->encode($cryptedUserName));
            $dataOutputStream->writeUTF(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->encode($cryptedPassword));
            $org::allbinary::business::init::InstallerInfo::hasRead = 0;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADERERROR})) {
                $self->{logUtil}->putF("Failed", $self, "write");
            }
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub read {
    my ($self) = @_;
        my $FILEABPATH = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath() // 'null') . ($org::allbinary::business::init::InstallerInfo::PACKAGE // 'null'), $org::allbinary::business::init::InstallerInfo::INITFILENAME);
        try {
            my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($FILEABPATH);
            if ($file->isFile()) {
                my $iFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileLocalInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileLocalInputStream'))->new($file);
                my $iData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbDataInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbDataInputStream'))->new($iFile);
                my $decryptedUserName = pack("C*", @{($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->decode($iData->readUTF())});
                my $decryptedPassword = pack("C*", @{($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->decode($iData->readUTF())});
                $self->setUserName(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(1)->decrypt($decryptedUserName));
                $self->setPassword(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(2)->decrypt($decryptedPassword));
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADER})) {
                    $self->{logUtil}->putF("Not a File - Failed Loading: " . (java::lang::Object::jstring($FILEABPATH) // 'null'), $self, "read");
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADERERROR})) {
                $self->{logUtil}->putF("Failed", $self, "read");
            }
            } else { die $jexception; }}
}


sub setHasRead {
    my ($class, $value) = @_;
        $org::allbinary::business::init::InstallerInfo::hasRead = $value;
}


sub setUserName {
    my ($self, $userName) = @_;
        $org::allbinary::business::init::InstallerInfo::userName = $userName;
}


sub setPassword {
    my ($self, $password) = @_;
        $org::allbinary::business::init::InstallerInfo::password = $password;
}


# throws Exception
sub updateIfNeeded {
    my ($self) = @_;
        if (!($org::allbinary::business::init::InstallerInfo::hasRead)) {
            $org::allbinary::business::init::InstallerInfo::hasRead = 1;
            $self->read();
            if (!defined($org::allbinary::business::init::InstallerInfo::userName) || !defined($org::allbinary::business::init::InstallerInfo::password)) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADER})) {
                    $self->{logUtil}->putF("Failed", $self, "updateIfNeeded");
                }
            }
        }
}


# throws Exception
sub getUserName {
    my ($self) = @_;
        $self->updateIfNeeded();
        return $org::allbinary::business::init::InstallerInfo::userName;
}


# throws Exception
sub getPassword {
    my ($self) = @_;
        $self->updateIfNeeded();
        return $org::allbinary::business::init::InstallerInfo::password;
}


# throws Exception
sub isValid {
    my ($self, $userName, $password) = @_;
        $self->updateIfNeeded();
        if (defined($org::allbinary::business::init::InstallerInfo::userName) && ($org::allbinary::business::init::InstallerInfo::userName cmp $userName) == 0 && defined($org::allbinary::business::init::InstallerInfo::password) && ($org::allbinary::business::init::InstallerInfo::password cmp $password) == 0) {
            return 1;
        }
        return 0;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::globals::PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::AbDataInputStream ();
# lazy: use org::allbinary::logic::io::AbDataOutputStream ();
# lazy: use org::allbinary::logic::io::AbFileLocalInputStream ();
# lazy: use org::allbinary::logic::io::DataOutputStreamFactory ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::crypt::DatabaseEncoder ();
# lazy: use org::allbinary::logic::system::security::crypt::WeakCrypt ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

