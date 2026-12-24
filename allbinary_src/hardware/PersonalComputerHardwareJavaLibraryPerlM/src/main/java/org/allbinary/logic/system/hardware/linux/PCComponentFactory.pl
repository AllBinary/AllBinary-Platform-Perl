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

package org::allbinary::logic::system::hardware::linux::PCComponentFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::hardware::linux::PCComponentFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{componentFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::ComponentFactory'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::ComponentFactory'))->getInstance();
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::logic::system::hardware::linux::PCComponentFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance_j2 {
    my ($self, $component, $componentData) = @_;
        try {
            if (defined($component)) {
                if (($component cmp java::lang::Object::jstring($self->{componentFactory}->{ETHERNET})) == 0) {
                    return ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::linux::Ethernet'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::linux::Ethernet'))->new($componentData);
                } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{BRIDGE})) == 0) {
                    return ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::linux::Bridge'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::linux::Bridge'))->new($componentData);
                } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{IDE})) == 0) {
                    return ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::linux::HardDriveController'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::linux::HardDriveController'))->new($componentData);
                } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{MULTIMEDIA})) == 0) {
                    return ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::linux::Media'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::linux::Media'))->new($componentData);
                } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{SCSI})) == 0) {
                    return ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::linux::HardDriveController'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::linux::HardDriveController'))->new($componentData);
                } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{USB})) == 0) {
                    return ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::linux::Usb'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::linux::Usb'))->new($componentData);
                } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{VGA})) == 0) {
                    return ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::linux::Video'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::linux::Video'))->new($componentData);
                } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{PCI})) == 0) {
                    return ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::linux::PCI'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::linux::PCI'))->new($componentData);
                }
            }
            return ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::linux::Unknown'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::linux::Unknown'))->new($componentData);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{FACTORYERROR})) {
                $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{GET_INSTANCE}, $e);
            }
            return ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::linux::Unknown'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::linux::Unknown'))->new($commonStrings->{EXCEPTION});
            } else { die $jexception; }}
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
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
        } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{PCI})) == 0) {
            return java::lang::Object::jstring($self->{componentFactory}->{PCI});
        }
        return java::lang::Object::jstring($self->{componentFactory}->{UNKNOWN});
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::system::hardware::components::ComponentFactory ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::linux::Bridge ();
# lazy: use org::allbinary::logic::system::hardware::components::linux::Ethernet ();
# lazy: use org::allbinary::logic::system::hardware::components::linux::HardDriveController ();
# lazy: use org::allbinary::logic::system::hardware::components::linux::Media ();
# lazy: use org::allbinary::logic::system::hardware::components::linux::PCI ();
# lazy: use org::allbinary::logic::system::hardware::components::linux::Unknown ();
# lazy: use org::allbinary::logic::system::hardware::components::linux::Usb ();
# lazy: use org::allbinary::logic::system::hardware::components::linux::Video ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

