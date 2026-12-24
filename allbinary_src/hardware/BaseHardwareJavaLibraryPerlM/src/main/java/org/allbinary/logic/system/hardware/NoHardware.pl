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

package org::allbinary::logic::system::hardware::NoHardware;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::system::hardware::HardwareInterface';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::hardware::NoHardware'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::system::hardware::NoHardware::instance;
}


sub getComponent {
    my ($self, $index) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::interfaces::NoHardwareComponent'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::interfaces::NoHardwareComponent'))->getInstance();
}


sub toString {
    my ($self) = @_;
        return "No Hardware";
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
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::NoHardwareComponent ();
# lazy: use org::allbinary::util::ABHashtable ();
use org::allbinary::logic::system::hardware::HardwareInterface ();

1;

