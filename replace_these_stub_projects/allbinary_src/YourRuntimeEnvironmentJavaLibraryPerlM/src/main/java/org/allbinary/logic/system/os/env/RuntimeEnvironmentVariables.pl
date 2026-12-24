# Generated Code Do Not Modify

package org::allbinary::logic::system::os::env::RuntimeEnvironmentVariables;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getTest1 {
    my ($self) = @_;
        return 'java::lang::System'->getProperty("java.java.home");
}


sub getVariable {
    my ($self, $var) = @_;
        my $environmentVariables = $self->get();
        return $environmentVariables->getProperty($var);
}


sub get {
    my ($self) = @_;
        try {
            my $process = undef;
            my $environmentVariables = 'java::util::Properties'->new();
            my $operatingSystemInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystemFactory'))->getInstance()->getOperatingSystemInstance();
            my $osName = $operatingSystemInterface->getName();
            my $linuxCommand = "env";
            my $windowsCommand = "cmd.exe /c set";
            my $solarisCommand = $linuxCommand;
            my $operatingSystems = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystems'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystems'))->getInstance();
            if (($osName cmp $operatingSystems->{LINUX}) == 0) {
                $process = 'java::lang::Runtime'->getRuntime()->exec($linuxCommand);
            } elsif (index($osName, $operatingSystems->{WINDOWS}) >= 0) {
                $process = 'java::lang::Runtime'->getRuntime()->exec($windowsCommand);
            } elsif (($osName cmp $operatingSystems->{SOLARIS}) == 0) {
                $process = 'java::lang::Runtime'->getRuntime()->exec($solarisCommand);
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception');
            }
            my $processInputStreamReader = 'java::io::InputStreamReader'->new($process->getInputStream());
            my $bufferedReader = 'java::io::BufferedReader'->new($processInputStreamReader);
            my $keyValuePair = undef;
            while (defined((($keyValuePair = $bufferedReader->readLine())))) {
                my $index = index($keyValuePair, "=");
                my $key = (($index) <= length($keyValuePair) && ($index) >= 0 ? substr($keyValuePair, 0, ($index)) : java::lang::Object::jsubstring($keyValuePair, 0, ($index)));
                my $value = (($index + 1) >= 0 && ($index + 1) <= length($keyValuePair) ? substr($keyValuePair, ($index + 1)) : java::lang::Object::jsubstring($keyValuePair, ($index + 1)));
                $environmentVariables->put($key, $value);
            }
            return $environmentVariables;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{OSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "get()", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub getTempDir {
    my ($self) = @_;
        try {
            return 'java::lang::System'->getProperty("java.io.tmpdir");
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{OSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getTempDir()", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub getLibraryPath {
    my ($self) = @_;
        try {
            return 'java::lang::System'->getProperty("java.library.path");
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{OSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getLibraryPath()", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub getClassPath {
    my ($self) = @_;
        try {
            return 'java::lang::System'->getProperty("java.class.path");
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{OSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getClassPath()", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub updateLibraryPath {
    my ($self, $libPath) = @_;
        try {
            my $existingPath = $self->getLibraryPath();
            'java::lang::System'->setProperty("java.library.path", ($libPath // 'null') . ":" . ($existingPath // 'null'));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{OSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "updateLibraryPath()", $e);
            }
            } else { die $jexception; }}
}


sub getUserHome {
    my ($self) = @_;
        try {
            return 'java::lang::System'->getProperty("user.home");
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{OSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getUserHome()", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub getUserDir {
    my ($self) = @_;
        try {
            return 'java::lang::System'->getProperty("user.dir");
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{OSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getUserDir()", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub set {
    my ($self) = @_;
        try {
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{OSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "get()", $e);
            }
            } else { die $jexception; }}
}


sub setVariable {
    my ($self, $var, $val) = @_;
        try {
            my $process = undef;
            my $operatingSystemInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystemFactory'))->getInstance()->getOperatingSystemInstance();
            my $operatingSystems = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystems'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystems'))->getInstance();
            my $osName = $operatingSystemInterface->getName();
            my $windowsCommand = "cmd.exe /c set" . ($var // 'null') . "=" . ($val // 'null');
            if (($osName cmp $operatingSystems->{LINUX}) == 0) {
                die java::lang::Throwable::jnew('java::lang::Exception');
            } elsif (index($osName, $operatingSystems->{WINDOWS}) >= 0) {
                $process = 'java::lang::Runtime'->getRuntime()->exec($windowsCommand);
            } elsif (($osName cmp $operatingSystems->{SOLARIS}) == 0) {
                die java::lang::Throwable::jnew('java::lang::Exception');
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception');
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{OSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "setVariable()", $e);
            }
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::io::BufferedReader ();
use java::io::InputStreamReader ();
use java::util::Properties ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::os::GenericOperatingSystem ();
# lazy: use org::allbinary::logic::system::os::OperatingSystemFactory ();
# lazy: use org::allbinary::logic::system::os::OperatingSystems ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use java::lang::System ();
use java::lang::Runtime ();

1;

