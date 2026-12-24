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

package org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getOperatingSystemInstance {
    my ($self) = @_;
        try {
            my $operatingSystems = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystems'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystems'))->getInstance();
            my $osName = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::SystemProperties'} // java::lang::Object::jload('org::allbinary::logic::system::os::SystemProperties'))->getInstance()->getName();
            my $operatingSystemInterface = undef;
            if (($osName cmp $operatingSystems->{WINDOWS_NT}) == 0) {
                $operatingSystemInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::windows::WindowsOS'} // java::lang::Object::jload('org::allbinary::logic::system::os::windows::WindowsOS'))->new();
            } elsif (($osName cmp $operatingSystems->{WINDOWS_10}) == 0) {
                $operatingSystemInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::windows::WindowsOS'} // java::lang::Object::jload('org::allbinary::logic::system::os::windows::WindowsOS'))->new();
            } elsif (($osName cmp $operatingSystems->{WINDOWS_11}) == 0) {
                $operatingSystemInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::windows::WindowsOS'} // java::lang::Object::jload('org::allbinary::logic::system::os::windows::WindowsOS'))->new();
            } elsif (($osName cmp $operatingSystems->{WINDOWS2000}) == 0) {
                $operatingSystemInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::windows::WindowsOS'} // java::lang::Object::jload('org::allbinary::logic::system::os::windows::WindowsOS'))->new();
            } elsif (($osName cmp $operatingSystems->{WINDOWS_XP}) == 0) {
                $operatingSystemInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::windows::WindowsOS'} // java::lang::Object::jload('org::allbinary::logic::system::os::windows::WindowsOS'))->new();
            } elsif (($osName cmp $operatingSystems->{WINDOWS_VISTA}) == 0) {
                $operatingSystemInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::windows::WindowsOS'} // java::lang::Object::jload('org::allbinary::logic::system::os::windows::WindowsOS'))->new();
            } else {
                if ($operatingSystems->isUnknownSpecificOSAllowed()) {
                    $operatingSystemInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::windows::WindowsOS'} // java::lang::Object::jload('org::allbinary::logic::system::os::windows::WindowsOS'))->new();
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', "Specific Windows OS Not Supported: " . ($osName // 'null'));
                }
            }
            return $operatingSystemInterface;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{FACTORYERROR})) {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{GET_INSTANCE}, $e);
            }
            return ($org::allbinary::logic::system::os::NoOperatingSystem::NO_OPERATING_SYSTEM // java::lang::Object::jstatic('org::allbinary::logic::system::os::NoOperatingSystem', 'NO_OPERATING_SYSTEM'));
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::system::os::GenericOperatingSystem ();
use org::allbinary::logic::system::os::NoOperatingSystem ();
# lazy: use org::allbinary::logic::system::os::OperatingSystems ();
# lazy: use org::allbinary::logic::system::os::SystemProperties ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::system::os::windows::WindowsOS ();

1;

