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
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub getOperatingSystemInstance {
    my ($self) = @_;
        try {
            my $operatingSystems = 'org::allbinary::logic::system::os::OperatingSystems'->getInstance();
            my $osName = 'org::allbinary::logic::system::os::SystemProperties'->getInstance()->getName();
            my $operatingSystemInterface = undef;
            if (($osName cmp $operatingSystems->{WINDOWS_NT}) == 0) {
                $operatingSystemInterface = 'org::allbinary::logic::system::os::windows::WindowsOS'->new();
            } elsif (($osName cmp $operatingSystems->{WINDOWS_10}) == 0) {
                $operatingSystemInterface = 'org::allbinary::logic::system::os::windows::WindowsOS'->new();
            } elsif (($osName cmp $operatingSystems->{WINDOWS_11}) == 0) {
                $operatingSystemInterface = 'org::allbinary::logic::system::os::windows::WindowsOS'->new();
            } elsif (($osName cmp $operatingSystems->{WINDOWS2000}) == 0) {
                $operatingSystemInterface = 'org::allbinary::logic::system::os::windows::WindowsOS'->new();
            } elsif (($osName cmp $operatingSystems->{WINDOWS_XP}) == 0) {
                $operatingSystemInterface = 'org::allbinary::logic::system::os::windows::WindowsOS'->new();
            } elsif (($osName cmp $operatingSystems->{WINDOWS_VISTA}) == 0) {
                $operatingSystemInterface = 'org::allbinary::logic::system::os::windows::WindowsOS'->new();
            } else {
                if ($operatingSystems->isUnknownSpecificOSAllowed()) {
                    $operatingSystemInterface = 'org::allbinary::logic::system::os::windows::WindowsOS'->new();
                } else {
                    die ("Specific Windows OS Not Supported: " . $osName);
                }
            }
            return $operatingSystemInterface;
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{FACTORYERROR})) {
                my $commonStrings = 'org::allbinary::string::CommonStrings'->getInstance();
                $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{GET_INSTANCE}, $e);
            }
            return ($org::allbinary::logic::system::os::NoOperatingSystem::NO_OPERATING_SYSTEM // java::lang::Object::jstatic('org::allbinary::logic::system::os::NoOperatingSystem', 'NO_OPERATING_SYSTEM'));
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::system::os::GenericOperatingSystem ();
use org::allbinary::logic::system::os::NoOperatingSystem ();
use org::allbinary::logic::system::os::OperatingSystems ();
use org::allbinary::logic::system::os::SystemProperties ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::logic::system::os::windows::WindowsOS ();

1;

