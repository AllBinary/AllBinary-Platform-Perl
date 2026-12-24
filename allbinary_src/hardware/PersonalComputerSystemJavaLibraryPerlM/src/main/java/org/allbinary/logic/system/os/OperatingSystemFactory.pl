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

package org::allbinary::logic::system::os::OperatingSystemFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::os::OperatingSystemFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{genericOperatingSystem} = ($org::allbinary::logic::system::os::NoOperatingSystem::NO_OPERATING_SYSTEM // java::lang::Object::jstatic('org::allbinary::logic::system::os::NoOperatingSystem', 'NO_OPERATING_SYSTEM'));
    $self->{hasDetected} = 0;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::system::os::OperatingSystemFactory::instance;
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
            my $systemProperties = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::SystemProperties'} // java::lang::Object::jload('org::allbinary::logic::system::os::SystemProperties'))->getInstance();
            my $osName = $systemProperties->getName();
            my $osArch = $systemProperties->getArch();
            my $osVersion = $systemProperties->getVersion();
            if (!($self->{hasDetected})) {
                $self->{logUtil}->putF("osName: " . ($osName // 'null'), $self, $self->{commonStrings}->{GET_INSTANCE});
                $self->{hasDetected} = 1;
                if (index($osName, $operatingSystems->{LINUX}) >= 0) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{FACTORYERROR})) {
                        $self->{logUtil}->putF("Found a Linux OS", $self, $self->{commonStrings}->{GET_INSTANCE});
                    }
                    $self->{genericOperatingSystem} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::linux::LinuxOperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::linux::LinuxOperatingSystemFactory'))->getInstance()->getOperatingSystemInstance();
                } elsif (index($osName, $operatingSystems->{WINDOWS}) >= 0) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{FACTORYERROR})) {
                        $self->{logUtil}->putF("Found a Windows OS", $self, $self->{commonStrings}->{GET_INSTANCE});
                    }
                    $self->{genericOperatingSystem} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory'))->getInstance()->getOperatingSystemInstance();
                } elsif (index($osName, $operatingSystems->{SOLARIS}) >= 0) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{FACTORYERROR})) {
                        $self->{logUtil}->putF("Found a Solaris OS", $self, $self->{commonStrings}->{GET_INSTANCE});
                    }
                    $self->{genericOperatingSystem} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::solaris::SolarisOperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::solaris::SolarisOperatingSystemFactory'))->getInstance()->getOperatingSystemInstance();
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("OS Not Supported: ")->append($osName)));
                }
                my $log = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogFactory'))->getInstanceF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("OperatingSystem Info: ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($self->{genericOperatingSystem}))), $self, $self->{commonStrings}->{GET_INSTANCE});
                print(java::lang::Object::jstring($log), "\n");
                $self->{logUtil}->putL($log);
            }
            return $self->{genericOperatingSystem};
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{FACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{GET_INSTANCE}, $e);
            }
            return ($org::allbinary::logic::system::os::NoOperatingSystem::NO_OPERATING_SYSTEM // java::lang::Object::jstatic('org::allbinary::logic::system::os::NoOperatingSystem', 'NO_OPERATING_SYSTEM'));
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::Log ();
# lazy: use org::allbinary::logic::communication::log::LogFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::os::linux::LinuxOperatingSystemFactory ();
# lazy: use org::allbinary::logic::system::os::solaris::SolarisOperatingSystemFactory ();
# lazy: use org::allbinary::logic::system::os::windows::WindowsOperatingSystemFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::logic::system::os::NoOperatingSystem ();
# lazy: use org::allbinary::logic::system::os::OperatingSystems ();
# lazy: use org::allbinary::logic::system::os::SystemProperties ();
use java::lang::System ();

1;

