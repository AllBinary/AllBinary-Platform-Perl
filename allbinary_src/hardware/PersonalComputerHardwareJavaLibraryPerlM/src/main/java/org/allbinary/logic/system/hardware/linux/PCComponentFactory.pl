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
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{componentFactory} = 'org::allbinary::logic::system::hardware::components::ComponentFactory'->getInstance();
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::logic::system::hardware::linux::PCComponentFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance_j2 {
    my ($self, $component, $componentData) = @_;
        try {
            if (defined($component)) {
                if (($component cmp java::lang::Object::jstring($self->{componentFactory}->{ETHERNET})) == 0) {
                    return 'org::allbinary::logic::system::hardware::components::linux::Ethernet'->new($componentData);
                } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{BRIDGE})) == 0) {
                    return 'org::allbinary::logic::system::hardware::components::linux::Bridge'->new($componentData);
                } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{IDE})) == 0) {
                    return 'org::allbinary::logic::system::hardware::components::linux::HardDriveController'->new($componentData);
                } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{MULTIMEDIA})) == 0) {
                    return 'org::allbinary::logic::system::hardware::components::linux::Media'->new($componentData);
                } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{SCSI})) == 0) {
                    return 'org::allbinary::logic::system::hardware::components::linux::HardDriveController'->new($componentData);
                } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{USB})) == 0) {
                    return 'org::allbinary::logic::system::hardware::components::linux::Usb'->new($componentData);
                } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{VGA})) == 0) {
                    return 'org::allbinary::logic::system::hardware::components::linux::Video'->new($componentData);
                } elsif (($component cmp java::lang::Object::jstring($self->{componentFactory}->{PCI})) == 0) {
                    return 'org::allbinary::logic::system::hardware::components::linux::PCI'->new($componentData);
                }
            }
            return 'org::allbinary::logic::system::hardware::components::linux::Unknown'->new($componentData);
        } catch ($e) {
            my $commonStrings = 'org::allbinary::string::CommonStrings'->getInstance();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{FACTORYERROR})) {
                $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{GET_INSTANCE}, $e);
            }
            return 'org::allbinary::logic::system::hardware::components::linux::Unknown'->new($commonStrings->{EXCEPTION});
        }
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
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::system::hardware::components::ComponentFactory ();
use org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface ();
use org::allbinary::logic::system::hardware::components::linux::Bridge ();
use org::allbinary::logic::system::hardware::components::linux::Ethernet ();
use org::allbinary::logic::system::hardware::components::linux::HardDriveController ();
use org::allbinary::logic::system::hardware::components::linux::Media ();
use org::allbinary::logic::system::hardware::components::linux::PCI ();
use org::allbinary::logic::system::hardware::components::linux::Unknown ();
use org::allbinary::logic::system::hardware::components::linux::Usb ();
use org::allbinary::logic::system::hardware::components::linux::Video ();
use org::allbinary::string::CommonStrings ();

1;

