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

package org::allbinary::logic::system::hardware::windows::WindowsHardware;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::system::hardware::HardwareInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{componentInterfaceVector} = undef unless exists $self->{componentInterfaceVector};
    $self->{videoInterfaceVector} = undef unless exists $self->{videoInterfaceVector};
    $self->{hardDriveControllerInterfaceVector} = undef unless exists $self->{hardDriveControllerInterfaceVector};
    $self->{cpuInterfaceVector} = undef unless exists $self->{cpuInterfaceVector};
    $self->{usbInterfaceVector} = undef unless exists $self->{usbInterfaceVector};
    $self->{ethernetInterfaceVector} = undef unless exists $self->{ethernetInterfaceVector};
    $self->{multimediaInterfaceVector} = undef unless exists $self->{multimediaInterfaceVector};
    $self->{fireWireInterfaceVector} = undef unless exists $self->{fireWireInterfaceVector};
    $self->{bridgeInterfaceVector} = undef unless exists $self->{bridgeInterfaceVector};
    $self->{hardDriveInterfaceVector} = undef unless exists $self->{hardDriveInterfaceVector};
    $self->{macInterfaceVector} = undef unless exists $self->{macInterfaceVector};
    $self->{monitorInterfaceVector} = undef unless exists $self->{monitorInterfaceVector};
    $self->{NAME} = "Windows Hardware Profile";
    $self->{MINHARDWARE} = 0;
    $self->{componentFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::ComponentFactory'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::ComponentFactory'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        try {
            $self->{componentInterfaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $self->{videoInterfaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $self->{hardDriveControllerInterfaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $self->{cpuInterfaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $self->{usbInterfaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $self->{ethernetInterfaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $self->{multimediaInterfaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $self->{fireWireInterfaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $self->{bridgeInterfaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $self->{hardDriveInterfaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $self->{macInterfaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $self->{monitorInterfaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            if ($self->{componentInterfaceVector}->size() < $self->{MINHARDWARE}) {
                die java::lang::Throwable::jnew('java::lang::Exception', "Not Enough Data For A Valid License On Windows");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
    return $self;
}


sub getComponentType {
    my ($self, $component) = @_;
        if (index($component, java::lang::Object::jstring($self->{componentFactory}->{ETHERNET})) >= 0) {
            return java::lang::Object::jstring($self->{componentFactory}->{ETHERNET});
        } elsif (index($component, java::lang::Object::jstring($self->{componentFactory}->{BRIDGE})) >= 0) {
            return java::lang::Object::jstring($self->{componentFactory}->{BRIDGE});
        } elsif (index($component, java::lang::Object::jstring($self->{componentFactory}->{IDE})) >= 0) {
            return java::lang::Object::jstring($self->{componentFactory}->{IDE});
        } elsif (index($component, java::lang::Object::jstring($self->{componentFactory}->{MULTIMEDIA})) >= 0) {
            return java::lang::Object::jstring($self->{componentFactory}->{MULTIMEDIA});
        } elsif (index($component, java::lang::Object::jstring($self->{componentFactory}->{SCSI})) >= 0) {
            return java::lang::Object::jstring($self->{componentFactory}->{SCSI});
        } elsif (index($component, java::lang::Object::jstring($self->{componentFactory}->{USB})) >= 0) {
            return java::lang::Object::jstring($self->{componentFactory}->{USB});
        } elsif (index($component, java::lang::Object::jstring($self->{componentFactory}->{VGA})) >= 0) {
            return java::lang::Object::jstring($self->{componentFactory}->{VGA});
        } else {
            return undef;
        }
}


sub getMultimedia {
    my ($self, $index) = @_;
        return $self->{multimediaInterfaceVector}->get($index);
}


sub getBridge {
    my ($self, $index) = @_;
        return $self->{bridgeInterfaceVector}->get($index);
}


sub getCpu {
    my ($self, $index) = @_;
        return $self->{cpuInterfaceVector}->get($index);
}


sub getEthernet {
    my ($self, $index) = @_;
        return $self->{ethernetInterfaceVector}->get($index);
}


sub getFireWire {
    my ($self, $index) = @_;
        return $self->{fireWireInterfaceVector}->get($index);
}


sub getHardDriveController {
    my ($self, $index) = @_;
        return $self->{hardDriveControllerInterfaceVector}->get($index);
}


sub getHardDrive {
    my ($self, $index) = @_;
        return $self->{hardDriveInterfaceVector}->get($index);
}


sub getMachineAccessControlAddress {
    my ($self, $index) = @_;
        return $self->{macInterfaceVector}->get($index);
}


sub getMonitor {
    my ($self, $index) = @_;
        return $self->{monitorInterfaceVector}->get($index);
}


sub getUsb {
    my ($self, $index) = @_;
        return $self->{usbInterfaceVector}->get($index);
}


sub getVideo {
    my ($self, $index) = @_;
        return $self->{videoInterfaceVector}->get($index);
}


sub getComponent {
    my ($self, $index) = @_;
        return $self->{componentInterfaceVector}->get($index);
}


sub toString {
    my ($self) = @_;
        my $hardwareBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $size = $self->{componentInterfaceVector}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $componentInterface = $self->{componentInterfaceVector}->get($index);
            $hardwareBuffer->append(java::lang::Object::jstring($componentInterface));
            $hardwareBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE});
        }
        return java::lang::Object::jstring($hardwareBuffer);
}


sub compareTo {
    my ($self, $hardwareInterface) = @_;
        return 1;
}


sub difference {
    my ($self, $hardwareInterface) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->{NULL_TABLE};
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::system::hardware::HardwareInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::ComponentFactory ();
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
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::ABHashtable ();

1;

