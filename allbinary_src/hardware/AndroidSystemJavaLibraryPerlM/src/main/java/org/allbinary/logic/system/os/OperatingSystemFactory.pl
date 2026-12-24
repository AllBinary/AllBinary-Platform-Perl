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
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        try {
            my $systemProperties = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::SystemProperties'} // java::lang::Object::jload('org::allbinary::logic::system::os::SystemProperties'))->getInstance();
            my $osName = $systemProperties->getName();
            if (!($self->{hasDetected})) {
                $self->{hasDetected} = 1;
                if (index($osName, ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystems'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystems'))->getInstance()->{ANDROID}) >= 0) {
                    $self->{logUtil}->putF("Found a Android OS", $self, $commonStrings->{GET_INSTANCE});
                    $self->{genericOperatingSystem} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory'))->getInstance()->getOperatingSystemInstance();
                    $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Operating System Info: ")->append(java::lang::Object::jstring($self->{genericOperatingSystem}))), $self, $commonStrings->{GET_INSTANCE});
                } elsif (index($osName, ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystems'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystems'))->getInstance()->{HARMONY}) >= 0) {
                    $self->{logUtil}->putF("Found a Harmony OS", $self, $commonStrings->{GET_INSTANCE});
                    $self->{genericOperatingSystem} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory'))->getInstance()->getOperatingSystemInstance();
                    $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Operating System Info: ")->append(java::lang::Object::jstring($self->{genericOperatingSystem}))), $self, $commonStrings->{GET_INSTANCE});
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("OS Not Supported: ")->append($osName)));
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{genericOperatingSystem} = ($org::allbinary::logic::system::os::NoOperatingSystem::NO_OPERATING_SYSTEM // java::lang::Object::jstatic('org::allbinary::logic::system::os::NoOperatingSystem', 'NO_OPERATING_SYSTEM'));
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{GET_INSTANCE}, $e);
            } else { die $jexception; }}
        return $self->{genericOperatingSystem};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::system::os::android::AndroidOperatingSystemFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::logic::system::os::NoOperatingSystem ();
# lazy: use org::allbinary::logic::system::os::SystemProperties ();
# lazy: use org::allbinary::logic::system::os::OperatingSystems ();

1;

