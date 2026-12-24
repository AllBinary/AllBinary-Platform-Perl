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

package org::allbinary::logic::system::security::licensing::SetLicenseInitInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $stdinput, 'java::lang::LazyStatic', sub { 'java::io::BufferedReader'->new('java::io::InputStreamReader'->new(($java::lang::System::in // java::lang::Object::jstatic('java::lang::System', 'in')))) };

sub _init_fields {
    my ($self) = @_;
    $self->{vector} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::BasicArrayListD'))->new();
}


sub new {
    my ($class, $options) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfoUtil'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfoUtil'))->getInstance()->setFilePath((($org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo::PATH // java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo', 'PATH')) // 'null') . (($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{INIT_PATH} // 'null'));
        for (my $index = 1; $index < scalar(@{$options}); $index++) {
            $self->{vector}->add($options->[$index]);
        }
    return $self;
}


# throws Exception
sub getLicenseInitInfo {
    my ($self) = @_;
        my $licenseInitInfoUtil = ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfoUtil'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfoUtil'))->getInstance();
        if (($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileFactory'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileFactory'))->getInstance()->isFile($licenseInitInfoUtil->{INITFILENAME})) {
            return $licenseInitInfoUtil->read();
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfo'))->new();
        }
}


sub createNewLicenseInitInfo {
    my ($self, $licenceServerVector) = @_;
        try {
            if (!defined($licenceServerVector)) {
                die java::lang::Throwable::jnew('java::lang::Exception', "null BasicArrayList Passed - Just Make Empty if you want");
            }
            my $licenseInitInfo = $self->getLicenseInitInfo();
            print("License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php", "\n");
            $licenseInitInfo->clearServers();
            my $file = 'java::io::File'->new((($org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo::PATH // java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo', 'PATH')) // 'null') . "licenseservers.txt");
            my $reader = 'java::io::FileReader'->new($file);
            my $lineNumberReader = 'java::io::LineNumberReader'->new($reader);
            while ($lineNumberReader->ready()) {
                $licenseInitInfo->addServer($lineNumberReader->readLine());
            }
            ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfoUtil'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfoUtil'))->getInstance()->write($licenseInitInfo);
            ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfoUtil'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfoUtil'))->getInstance()->read();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            print("Error: " . ($e // 'null'));
            java::lang::Throwable::jwrap($e)->printStackTrace();
            } else { die $jexception; }}
}


# throws Exception
sub main {
    my ($class, $args) = @_;
        my $initInfo = 'org::allbinary::logic::system::security::licensing::SetLicenseInitInfo'->new($args);
        $initInfo->createNewLicenseInitInfo(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::BasicArrayListD'))->new());
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::BufferedReader ();
use java::io::InputStreamReader ();
# lazy: use org::allbinary::business::init::LicenseInitInfo ();
# lazy: use org::allbinary::business::init::LicenseInitInfoUtil ();
# lazy: use org::allbinary::logic::io::file::FileFactory ();
# lazy: use org::allbinary::globals::PATH_GLOBALS ();
use java::io::File ();
# use java::io::FileReader ();
# use java::io::LineNumberReader ();
# lazy: use org::allbinary::util::BasicArrayList ();
use java::lang::System ();
use org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo ();

1;

