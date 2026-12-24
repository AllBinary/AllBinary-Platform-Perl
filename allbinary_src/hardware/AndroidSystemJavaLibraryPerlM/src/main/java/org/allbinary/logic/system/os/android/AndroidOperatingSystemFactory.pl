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

package org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getOperatingSystemInstance {
    my ($self) = @_;
        try {
            my $GenericOperatingSystem = undef;
            my $systemProperties = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::SystemProperties'} // java::lang::Object::jload('org::allbinary::logic::system::os::SystemProperties'))->getInstance();
            my $osName = $systemProperties->getName();
            if ($self->{tsUtil}->compareTo($osName, ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystems'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystems'))->getInstance()->{ANDROID}) == 0) {
                $GenericOperatingSystem = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::android::AndroidOS'} // java::lang::Object::jload('org::allbinary::logic::system::os::android::AndroidOS'))->new();
            } else {
                if (($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystems'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystems'))->getInstance()->isUnknownSpecificOSAllowed()) {
                    $GenericOperatingSystem = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::android::AndroidOS'} // java::lang::Object::jload('org::allbinary::logic::system::os::android::AndroidOS'))->new();
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', "Specific Android OS Not Supported: " . ($osName // 'null'));
                }
            }
            return $GenericOperatingSystem;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put("Failed to get OperatingSystem returning NoOperatingSystem", $self, $commonStrings->{GET_INSTANCE}, $e);
            return ($org::allbinary::logic::system::os::NoOperatingSystem::NO_OPERATING_SYSTEM // java::lang::Object::jstatic('org::allbinary::logic::system::os::NoOperatingSystem', 'NO_OPERATING_SYSTEM'));
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::os::GenericOperatingSystem ();
use org::allbinary::logic::system::os::NoOperatingSystem ();
# lazy: use org::allbinary::logic::system::os::OperatingSystems ();
# lazy: use org::allbinary::logic::system::os::SystemProperties ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::system::os::android::AndroidOS ();

1;

