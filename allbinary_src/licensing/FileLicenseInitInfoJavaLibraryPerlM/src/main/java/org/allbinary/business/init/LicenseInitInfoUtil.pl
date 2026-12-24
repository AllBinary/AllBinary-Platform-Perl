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

package org::allbinary::business::init::LicenseInitInfoUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::init::LicenseInitInfoUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
    $self->{INITFILENAME} = "licenseinitdata.dat";
    $self->{ABOUT} = "about";
    $self->{PRIVACY_POLICY} = "privacy_policy";
    $self->{filePath} = $self->{stringUtil}->{EMPTY_STRING};
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::business::init::LicenseInitInfoUtil::instance;
}


sub setFilePath {
    my ($self, $filePath) = @_;
        $self->{filePath} = $filePath;
}


# throws Exception
sub write {
    my ($self, $initData) = @_;
        if (($self->{filePath} // "\x{110000}") eq ($self->{stringUtil}->{EMPTY_STRING} // "\x{110000}")) {
            $self->{filePath} = (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{INIT_PATH} // 'null');
        }
        try {
            my $tsUtil = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
            my $dataOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::DataOutputStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::DataOutputStreamFactory'))->getInstance()->getInstance($self->{filePath}, $self->{INITFILENAME});
            my $licenseIdCrypted = $tsUtil->getByteArray(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(1)->encrypt($initData->getLicenseId()));
            $dataOutputStream->writeUTF(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->encode($licenseIdCrypted));
            my $numberOfLicenseServers = $initData->getNumberOfServers();
            $dataOutputStream->writeInt($numberOfLicenseServers);
            my $licenseServerCrypted = undef;
            for (my $index = 0; $index < $numberOfLicenseServers; $index++) {
                $licenseServerCrypted = $tsUtil->getByteArray(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(3)->encrypt($initData->getServer($index)));
                $dataOutputStream->writeUTF(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->encode($licenseServerCrypted));
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Command Failed: " . ($self->{INITFILENAME} // 'null'), $self, "write", $e);
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::FileStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::FileStreamFactory'))->getInstance()->delete($self->{filePath}, $self->{INITFILENAME});
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub read {
    my ($self) = @_;
        return $self->readAgain(0);
}


# throws Exception
sub readAgain {
    my ($self, $initializeCounter) = @_;
        my $METHOD_NAME = "readAgain";
        if (($self->{filePath} // "\x{110000}") eq ($self->{stringUtil}->{EMPTY_STRING} // "\x{110000}")) {
            $self->{filePath} = (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{INIT_PATH} // 'null');
        }
        try {
            $self->{logUtil}->putF("LicenseInitInfo File: " . ($self->{INITFILENAME} // 'null'), $self, $METHOD_NAME);
            my $fileStreamFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::io::FileStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::FileStreamFactory'))->getInstance();
            my $iFile = $fileStreamFactory->getFileInputStreamInstance($self->{filePath}, $self->{INITFILENAME});
            if (defined($iFile)) {
                my $iData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbDataInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbDataInputStream'))->new($iFile);
                my $initInfo = ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfo'))->new();
                my $decodedByteArray = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->decode($iData->readUTF());
                my $licenseIdDecoded = pack("C*", @{$decodedByteArray});
                $initInfo->setLicenseId(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(1)->decrypt($licenseIdDecoded));
                my $numberOfLicenseServers = $iData->readInt();
                my $NEXT_FILE = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{NEXT})->append(" License Server From File: "));
                my $licenseServerDecoded = undef;
                for (my $index = 0; $index < $numberOfLicenseServers; $index++) {
                    $decodedByteArray = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::DatabaseEncoder'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::DatabaseEncoder'))->decode($iData->readUTF());
                    $licenseServerDecoded = pack("C*", @{$decodedByteArray});
                    $initInfo->setServer(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::WeakCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::WeakCrypt'))->new(3)->decrypt($licenseServerDecoded), $index);
                    $self->{logUtil}->putF(($NEXT_FILE // 'null') . ($initInfo->getServer($index) // 'null'), $self, $METHOD_NAME);
                }
                return $initInfo;
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "Could Not Load License InitInfo: " . ($self->{INITFILENAME} // 'null'));
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            try {
                $self->{logUtil}->put("Command Failed: " . ($self->{INITFILENAME} // 'null'), $self, $METHOD_NAME, $e);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e2 = $jexception;
                $self->{logUtil}->put("LicenseInitInfo Read Retry: " . ($self->{INITFILENAME} // 'null'), $self, "readAgain()", $e2);
                } else { die $jexception; }
        }
            die java::lang::Throwable::jnew('java::lang::Exception', "LicenseInitInfo Read Error: " . ($self->{INITFILENAME} // 'null'));
            } else { die $jexception; }}
}


sub getFilePath {
    my ($self) = @_;
        return $self->{filePath};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::globals::PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::AbDataInputStream ();
# lazy: use org::allbinary::logic::io::AbDataOutputStream ();
# lazy: use org::allbinary::logic::io::AbFileInputStream ();
# lazy: use org::allbinary::logic::io::DataOutputStreamFactory ();
# lazy: use org::allbinary::logic::io::FileStreamFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::crypt::DatabaseEncoder ();
# lazy: use org::allbinary::logic::system::security::crypt::WeakCrypt ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::business::init::LicenseInitInfo ();

1;

