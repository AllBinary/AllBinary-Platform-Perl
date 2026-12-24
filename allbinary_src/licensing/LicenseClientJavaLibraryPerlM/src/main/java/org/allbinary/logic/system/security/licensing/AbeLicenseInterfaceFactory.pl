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

package org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{time} = 0;
    $self->{check} = 0;
    $self->{checkPeriod} = 36000000;
    $self->{abeLicenseInterface} = undef;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory::SINGLETON;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws LicensingException
sub getLicenseInstance {
    my ($self, $abeClientInformation) = @_;
        if ($self->isTimeToGetKey()) {
            return $self->get($abeClientInformation);
        } else {
            return $self->{abeLicenseInterface};
        }
}


# throws LicensingException
sub get {
    my ($self, $abeClientInformation) = @_;
        try {
            $self->{logUtil}->putF("Getting Keys", $self, $self->{commonStrings}->{GET});
            $self->{abeLicenseInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::AbeNoLicense'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::AbeNoLicense'))->getInstance();
            my $licenseClient = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::client::AbeLicenseClient'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::client::AbeLicenseClient'))->new();
            $self->{abeLicenseInterface} = $licenseClient->get($abeClientInformation);
            if (defined($self->{abeLicenseInterface})) {
                $self->{logUtil}->putF("Default Key: " . ($self->{abeLicenseInterface}->getKey(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::AbeClientInformationData'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::AbeClientInformationData'))->getInstance()->{KEY}) // 'null'), $self, $self->{commonStrings}->{GET});
            }
            return $self->{abeLicenseInterface};
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::io::IOException')) { my $e = $jexception;
            $self->{logUtil}->put("Licensing IO Error", $self, $self->{commonStrings}->{GET}, $e);
            die ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LicensingException'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LicensingException'))->new("License Server Connection Error");
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Licensing Failure", $self, $self->{commonStrings}->{GET}, $e);
            die ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LicensingException'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LicensingException'))->new("Unknown License Failure: " . (ref($self) // 'null'));
            } else { die $jexception; }}
}


sub isTimeToGetKey {
    my ($self) = @_;
        my $calendar = 'java::util::Calendar'->getInstance();
        my $currentTime = $calendar->getTimeInMillis();
        if (!defined($self->{abeLicenseInterface}) || java::lang::Object::jsame(do { my $jc = $self->{abeLicenseInterface}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::AbeNoLicense'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::AbeNoLicense'))->getInstance())
             || !($self->{abeLicenseInterface}->hasKey()) || $self->isCheck() || do { use integer; $currentTime - $self->{checkPeriod} } > $self->{time}) {
            $self->{abeLicenseInterface} = undef;
            $self->{time} = $currentTime;
            return 1;
        } else {
            return 0;
        }
}


sub setCheck {
    my ($self, $check) = @_;
        $self->{check} = $check;
}


sub isCheck {
    my ($self) = @_;
        return $self->{check};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::io::IOException ();
use java::util::Calendar ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::client::AbeLicenseClient ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeNoLicense ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationData ();

1;

