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

package org::allbinary::logic::system::loader::AbeClassLoader;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::ClassLoader';

tie our $classes, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap() };
our $PATH = undef;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{abCryptUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::AbCryptUtil'} // java::lang::Object::jload('org::allbinary::logic::system::security::AbCryptUtil'))->getInstance();
    $self->{LOAD_CLASS} = "loadClass";
    $self->{ENCRYPTED_EXTENSION} = (($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP} // 'null') . "abc";
    $self->{key} = undef unless exists $self->{key};
}


sub new {
    my ($class, $parent, $key) = @_;
    my $self = $class->SUPER::new($parent);
    _init_fields($self);
        # super(...) made $self above
        $self->{key} = $key;
        $org::allbinary::logic::system::loader::AbeClassLoader::PATH = (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath() // 'null') . "WEB-INF/classes/";
    return $self;
}


sub findLoadedClass1 {
    my ($self, $name) = @_;
    return $self->SUPER::findLoadedClass1(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::findLoadedClass1');
        return $org::allbinary::logic::system::loader::AbeClassLoader::classes->get($name);
}


# throws ClassNotFoundException
sub loadClass_j1 {
    my ($self, $name) = @_;
        return $self->loadClass($name, 0);
}


# throws ClassNotFoundException
sub loadClass_j2 {
    my ($self, $name, $resolve) = @_;
        my $loadedWith = "findLoadedClass1";
        my $logBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogBuffer'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogBuffer'))->new();
        try {
            my $myClass = $self->findLoadedClass1($name);
            if (!defined($myClass)) {
                try {
                    $loadedWith = "super.loadClass";
                    my $normalClass = $self->SUPER::loadClass($name, $resolve);
                    if (defined($normalClass)) {
                        return $normalClass;
                    }
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::ClassNotFoundException')) { my $e = $jexception;
                    $logBuffer->add(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogFactory'))->getInstance("Failed to Load Class: " . ($name // 'null') . "\nwith: " . ($loadedWith // 'null'), $self, $self->{LOAD_CLASS}, $e));
                    }
                    elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    $logBuffer->add(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogFactory'))->getInstance("Failed to Load Class: " . ($name // 'null') . "\nwith: " . ($loadedWith // 'null'), $self, $self->{LOAD_CLASS}, $e));
                    }
                    elsif ($jexception->isa('java::lang::NoClassDefFoundError')) { my $e = $jexception;
                    $logBuffer->add(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogFactory'))->getInstanceF("NoClassDefFoundError Failed Loaded Class: " . ($name // 'null') . "\nwith: " . ($loadedWith // 'null'), $self, $self->{LOAD_CLASS}));
                    } else { die $jexception; }
            }
                my $classBytes = $self->loadClassBytesFromFile($name);
                if (!defined($classBytes)) {
                    die java::lang::Throwable::jnew('java::lang::ClassNotFoundException', "My Bytes not loaded for: " . ($name // 'null') . "\nwith: " . "loadClassBytes");
                }
                $myClass = $self->defineClass($name, $classBytes, 0, scalar(@{$classBytes}));
                if (!defined($myClass)) {
                    die java::lang::Throwable::jnew('java::lang::ClassNotFoundException', "My Class Not Defineable for: " . ($name // 'null') . "\nwith: " . "loadClassBytes");
                }
                $org::allbinary::logic::system::loader::AbeClassLoader::classes->put($name, $myClass);
            } else {
                $logBuffer->add(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogFactory'))->getInstanceF("Already Loaded: " . ($name // 'null') . "\nwith: " . ($loadedWith // 'null'), $self, $self->{LOAD_CLASS}));
            }
            $self->resolveClass($myClass);
            return $myClass;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADERERROR})) {
                $logBuffer->logAll();
                $self->{logUtil}->put("Failure loading: " . ($name // 'null') . "\nwith: " . ($loadedWith // 'null'), $self, $self->{LOAD_CLASS}, $e);
            }
            return undef;
            } else { die $jexception; }}
}

sub loadClass {
    my ($invocant, @arguments) = @_;
    return loadClass_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return loadClass_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::loadClass(@arguments) if __PACKAGE__->can('SUPER::loadClass');
    die "No method loadClass takes " . scalar(@arguments) . " arguments";
}


sub loadClassBytesFromFile {
    my ($self, $name) = @_;
    return $self->SUPER::loadClassBytesFromFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::loadClassBytesFromFile');
        my $in = undef;
        my $cname = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        try {
            $cname = ($org::allbinary::logic::system::loader::AbeClassLoader::PATH // 'null') . (join(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATORCHAR}, split(quotemeta("."), $name, -1)) // 'null') . ($self->{ENCRYPTED_EXTENSION} // 'null');
            $in = 'java::io::FileInputStream'->new($cname);
            my $decrypted = $self->{abCryptUtil}->decrypt($in, $self->{key});
            return $decrypted;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::io::IOException')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADERERROR})) {
                $self->{logUtil}->put("(Before LogBuffer Output) Failure loading Encrypted: " . ($name // 'null') . " File: " . ($cname // 'null'), "AbeClassLoader", "loadClassBytes", $e);
            }
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($in);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $loadedWith = "loadClassBytes";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADERERROR})) {
                $self->{logUtil}->put("(Before LogBuffer Output) Failed to Loaded Class: " . ($name // 'null') . " File: " . ($cname // 'null') . "\nwith: " . ($loadedWith // 'null'), $self, "loadClassBytes", $e);
            }
            }
            elsif ($jexception->isa('java::lang::NoClassDefFoundError')) { my $e = $jexception;
            my $loadedWith = "loadClassBytes";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADERERROR})) {
                $self->{logUtil}->putF("(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: " . ($name // 'null') . " File: " . ($cname // 'null') . "\nwith: " . ($loadedWith // 'null'), $self, "loadClassBytes");
            }
            } else { die $jexception; }}
        return undef;
}


# throws ClassNotFoundException
sub oldLoadClass {
    my ($self, $name, $resolve) = @_;
    return $self->SUPER::oldLoadClass(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::oldLoadClass');
        my $loadedWith = "findLoadedClass1";
        try {
            my $myClass = $self->findLoadedClass1($name);
            if (!defined($myClass)) {
                try {
                    $loadedWith = "super.loadClass";
                    my $normalClass = $self->SUPER::loadClass($name, $resolve);
                    if (defined($normalClass)) {
                        return $normalClass;
                    }
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::ClassNotFoundException')) { my $e = $jexception;
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADER})) {
                        $self->{logUtil}->putF("Failed Loaded Class: " . ($name // 'null') . " with: " . ($loadedWith // 'null'), $self, $self->{LOAD_CLASS});
                    }
                    }
                    elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADER})) {
                        $self->{logUtil}->putF("Failed Loaded Class: " . ($name // 'null') . " with: " . ($loadedWith // 'null'), $self, $self->{LOAD_CLASS});
                    }
                    }
                    elsif ($jexception->isa('java::lang::NoClassDefFoundError')) { my $e = $jexception;
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADER})) {
                        $self->{logUtil}->putF("Failed Loaded Class: " . ($name // 'null') . " with: " . ($loadedWith // 'null'), $self, $self->{LOAD_CLASS});
                    }
                    } else { die $jexception; }
            }
                $loadedWith = "loadClassBytes";
                my $classBytes = $self->loadClassBytesFromFile($name);
                if (!defined($classBytes)) {
                    die java::lang::Throwable::jnew('java::lang::ClassNotFoundException', "Bytes not loaded for: " . ($name // 'null'));
                }
                $myClass = $self->defineClass($name, $classBytes, 0, scalar(@{$classBytes}));
                if (!defined($myClass)) {
                    die java::lang::Throwable::jnew('java::lang::ClassNotFoundException', "Class Not Defineable for: " . ($name // 'null'));
                }
                $org::allbinary::logic::system::loader::AbeClassLoader::classes->put($name, $myClass);
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADER})) {
                    $self->{logUtil}->putF("Already Loaded: " . ($name // 'null') . " with: " . ($loadedWith // 'null'), $self, $self->{LOAD_CLASS});
                }
            }
            $self->resolveClass($myClass);
            return $myClass;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADERERROR})) {
                $self->{logUtil}->put("Failure loading: " . ($name // 'null'), "AbeClassLoader", $self->{LOAD_CLASS}, $e);
            }
            return undef;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::FileInputStream ();
# use java::io::IOException ();
# use java::util::Map ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogBuffer ();
# lazy: use org::allbinary::logic::communication::log::LogFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::StreamUtil ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::AbCryptUtil ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use java::lang::ClassLoader ();

1;

