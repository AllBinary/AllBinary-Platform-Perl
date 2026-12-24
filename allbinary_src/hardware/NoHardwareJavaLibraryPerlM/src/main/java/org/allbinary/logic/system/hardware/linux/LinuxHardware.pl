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

package org::allbinary::logic::system::hardware::linux::LinuxHardware;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::system::hardware::HardwareInterface';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getMultimedia {
    my ($self, $index) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getBridge {
    my ($self, $index) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getCpu {
    my ($self, $index) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getEthernet {
    my ($self, $index) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getFireWire {
    my ($self, $index) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getHardDriveController {
    my ($self, $index) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getHardDrive {
    my ($self, $index) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getMachineAccessControlAddress {
    my ($self, $index) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getMonitor {
    my ($self, $index) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getUsb {
    my ($self, $index) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getVideo {
    my ($self, $index) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getComponent {
    my ($self, $index) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub toString {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub compareTo {
    my ($self, $hardwareInterface) = @_;
        return 1;
}


sub difference {
    my ($self, $hardwareInterface) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->{NULL_TABLE};
}


sub isNextHardware {
    my ($self, $nextLine) = @_;
        return 0;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::system::hardware::HardwareInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::BridgeInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::CpuInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::EthernetInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::FireWireInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::HardDriveControllerInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::HardDriveInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::MachineAccessControlAddressInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::MediaInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::MonitorInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::UsbInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::VideoInterface ();
# lazy: use org::allbinary::util::ABHashtable ();

1;

