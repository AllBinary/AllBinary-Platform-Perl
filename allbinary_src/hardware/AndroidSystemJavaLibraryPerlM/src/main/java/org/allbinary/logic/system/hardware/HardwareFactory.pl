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

package org::allbinary::logic::system::hardware::HardwareFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::hardware::HardwareFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::logic::system::hardware::HardwareFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getInstance_j1 {
    my ($self, $os) = @_;
        try {
            my $operatingSystems = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystems'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystems'))->getInstance();
            if ($self->{tsUtil}->compareTo($os->getName(), $operatingSystems->{ANDROID}) == 0) {
                return ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::android::AndroidHardware'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::android::AndroidHardware'))->new();
            } elsif ($self->{tsUtil}->compareTo($os->getName(), $operatingSystems->{HARMONY}) == 0) {
                return ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::android::AndroidHardware'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::android::AndroidHardware'))->new();
            }
            die java::lang::Throwable::jnew('java::lang::Exception', "No Hardware Imp for: " . ($os->getName() // 'null'));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put("Ignoring Exception Returning NoHardware", $self, $commonStrings->{GET_INSTANCE}, $e);
            return ($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::NoHardware'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::NoHardware'))->new();
            } else { die $jexception; }}
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::hardware::android::AndroidHardware ();
# lazy: use org::allbinary::logic::system::os::GenericOperatingSystem ();
# lazy: use org::allbinary::logic::system::os::OperatingSystems ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::system::hardware::NoHardware ();

1;

