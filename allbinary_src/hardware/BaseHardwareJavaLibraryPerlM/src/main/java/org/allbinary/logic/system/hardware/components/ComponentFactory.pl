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

package org::allbinary::logic::system::hardware::components::ComponentFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::hardware::components::ComponentFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{VGA} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::Component'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::Component'))->new("VGA");
    $self->{IDE} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::Component'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::Component'))->new("IDE");
    $self->{SCSI} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::Component'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::Component'))->new("SCSI");
    $self->{BRIDGE} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::Component'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::Component'))->new("bridge");
    $self->{ETHERNET} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::Component'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::Component'))->new("Ethernet");
    $self->{USB} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::Component'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::Component'))->new("USB");
    $self->{MULTIMEDIA} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::Component'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::Component'))->new("Multimedia");
    $self->{PCI} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::Component'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::Component'))->new("PCI");
    $self->{RAID} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::Component'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::Component'))->new("RAID");
    $self->{SMBUS} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::Component'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::Component'))->new("SMBus");
    $self->{PIC} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::Component'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::Component'))->new("PIC");
    $self->{Class} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::Component'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::Component'))->new("Class");
    $self->{UNKNOWN} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::Component'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::Component'))->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{UNKNOWN});
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::system::hardware::components::ComponentFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::system::hardware::components::Component ();

1;

