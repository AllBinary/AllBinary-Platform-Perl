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

package org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $PATH = "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\";


sub new {
    my ($class, $options) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfoUtil'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfoUtil'))->getInstance()->setFilePath(($org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo::PATH // 'null') . (($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{INIT_PATH} // 'null'));
    return $self;
}


# throws Exception
sub getLicenseInitInfo {
    my ($self) = @_;
        my $licenseInitInfoUtil = ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfoUtil'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfoUtil'))->getInstance();
        if (($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileFactory'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileFactory'))->getInstance()->isFile($licenseInitInfoUtil->getFilePath())) {
            return $licenseInitInfoUtil->read();
        } else {
            print("No Licence File at: " . ($licenseInitInfoUtil->getFilePath() // 'null'), "\n");
            return ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfo'))->new();
        }
}


sub printInitInfo {
    my ($self) = @_;
        try {
            my $licenseInitInfo = $self->getLicenseInitInfo();
            print("License ID: " . ($licenseInitInfo->getLicenseId() // 'null'), "\n");
            my $list = $licenseInitInfo->getServerList();
            my $size = $list->size();
            for (my $index = 0; $index < $size; $index++) {
                print("Lic Serv: " . ($list->get($index) // 'null'), "\n");
            }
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
        my $initInfo = 'org::allbinary::logic::system::security::licensing::PrintLicenseInitInfo'->new($args);
        $initInfo->printInitInfo();
}

use java::lang::Object ();
# lazy: use org::allbinary::business::init::LicenseInitInfo ();
# lazy: use org::allbinary::business::init::LicenseInitInfoUtil ();
# lazy: use org::allbinary::logic::io::file::FileFactory ();
# lazy: use org::allbinary::globals::PATH_GLOBALS ();
# lazy: use org::allbinary::util::BasicArrayList ();
use java::lang::System ();

1;

