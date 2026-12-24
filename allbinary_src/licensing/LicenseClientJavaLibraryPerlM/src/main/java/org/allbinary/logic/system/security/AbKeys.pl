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

package org::allbinary::logic::system::security::AbKeys;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::security::AbKeys'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::system::security::AbKeys::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws LicensingException
sub getKey {
    my ($self, $abeClientInformation, $keyName) = @_;
        try {
            $self->{logUtil}->putF("Getting Key: " . ($keyName // 'null'), $self, "getKey");
            if (($keyName cmp "DirectX 8") == 0 || ($keyName cmp "DirectX") == 0 || ($keyName cmp "Low Level") == 0 || ($keyName cmp "System Drivers") == 0) {
                return "Temp For Input Library";
            }
            return ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory'))->getInstance()->getLicenseInstance($abeClientInformation)->getKey($keyName);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Licensing Failure", $self, "getKey()", $e);
            die ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LicensingException'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LicensingException'))->new("Unknown License Failure");
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();

1;

