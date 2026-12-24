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

package org::allbinary::logic::system::hardware::SystemHardwareFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::hardware::SystemHardwareFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{hardwareInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::NoHardware'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::NoHardware'))->getInstance();
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::logic::system::hardware::SystemHardwareFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance_j1 {
    my ($self, $operatingSystemInterface) = @_;
        try {
            if (java::lang::Object::jsame(do { my $jc = $self->{hardwareInterface}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::NoHardware'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::NoHardware'))->getInstance())
            ) {
                $self->{hardwareInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::HardwareFactory'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::HardwareFactory'))->getInstance()->getInstance($operatingSystemInterface);
            }
            $self->{logUtil}->putF("Found Hardware", $self, $self->{commonStrings}->{CONSTRUCTOR});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        return $self->{hardwareInterface};
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}


sub static_toString {
    my ($class) = @_;
        my $systemHardwareFactory = 'org::allbinary::logic::system::hardware::SystemHardwareFactory'->getInstance();
        my $osBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $osBuffer->append("Hardware Info: \n");
        if (defined($systemHardwareFactory->{hardwareInterface})) {
            $osBuffer->append(java::lang::Object::jstring($systemHardwareFactory->{hardwareInterface}));
        } else {
            $osBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING});
        }
        return java::lang::Object::jstring($osBuffer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::os::GenericOperatingSystem ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::system::hardware::NoHardware ();
# lazy: use org::allbinary::logic::system::hardware::HardwareFactory ();

1;

