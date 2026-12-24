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

package org::allbinary::logic::system::loader::AbeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::loader::AbeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{useCustomLoader} = 0;
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::logic::system::loader::AbeFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws LicensingException
sub getInstance_j2 {
    my ($self, $abeClientInformation, $className) = @_;
        try {
            return $self->getClass($abeClientInformation, $className)->newInstance();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADERERROR})) {
                $self->{logUtil}->put("Failure for: " . ($className // 'null'), $self, "getInstance(classname)", $e);
            }
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADERERROR})) {
                $self->{logUtil}->put("Failure for: " . ($className // 'null'), $self, "getInstance(classname)", $e);
            }
            return undef;
            } else { die $jexception; }}
}


# throws LicensingException
sub getInstance_j4 {
    my ($self, $abeClientInformation, $className, $classes, $params) = @_;
        my $constructor = undef;
        try {
            my $parent = ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::WebappClassLoaderInfo'} // java::lang::Object::jload('org::allbinary::logic::system::loader::WebappClassLoaderInfo'))->getLoader();
            if ($self->{useCustomLoader}) {
                my $loader = ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::AbeClassLoader'} // java::lang::Object::jload('org::allbinary::logic::system::loader::AbeClassLoader'))->new($parent, ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::AbKeys'} // java::lang::Object::jload('org::allbinary::logic::system::security::AbKeys'))->getInstance()->getKey($abeClientInformation, $className));
                my $myClass = $loader->loadClass($className);
                $constructor = $myClass->getConstructor($classes);
                return $constructor->newInstance($params);
            } else {
                my $myClass = $parent->loadClass($className);
                $constructor = $myClass->getConstructor($classes);
                return $constructor->newInstance($params);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADERERROR})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Failure for: ");
                $stringBuffer->append($className);
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::java::anyType::ConstructorUtil'} // java::lang::Object::jload('org::allbinary::logic::java::anyType::ConstructorUtil'))->view($constructor, ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE}));
                $self->{logUtil}->put(java::lang::Object::jstring($stringBuffer), $self, "getInstance(className,params)", $e);
            }
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADERERROR})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Failure for: ");
                $stringBuffer->append($className);
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::java::anyType::ConstructorUtil'} // java::lang::Object::jload('org::allbinary::logic::java::anyType::ConstructorUtil'))->view($constructor, ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE}));
                $self->{logUtil}->put(java::lang::Object::jstring($stringBuffer), $self, "getInstance(className,params)", $e);
            }
            return undef;
            } else { die $jexception; }}
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return getInstance_j4($invocant, @arguments) if scalar(@arguments) == 4;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}


# throws LicensingException
sub getClass {
    my ($self, $abeClientInformation, $className) = @_;
        try {
            my $parent = ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::WebappClassLoaderInfo'} // java::lang::Object::jload('org::allbinary::logic::system::loader::WebappClassLoaderInfo'))->getLoader();
            if ($self->{useCustomLoader}) {
                my $loader = ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::AbeClassLoader'} // java::lang::Object::jload('org::allbinary::logic::system::loader::AbeClassLoader'))->new($parent, ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::AbKeys'} // java::lang::Object::jload('org::allbinary::logic::system::security::AbKeys'))->getInstance()->getKey($abeClientInformation, $className));
                my $c = $loader->loadClass($className);
                return $c;
            } else {
                my $c = $parent->loadClass($className);
                return $c;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADERERROR})) {
                $self->{logUtil}->put("Failure for: " . ($className // 'null'), $self, "getClass(className)", $e);
            }
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LOADERERROR})) {
                $self->{logUtil}->put("Failure for: " . ($className // 'null'), $self, "getClass(className)", $e);
            }
            return undef;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::lang::reflect::Constructor ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::java::anyType::ConstructorUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::AbKeys ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::system::loader::WebappClassLoaderInfo ();
# lazy: use org::allbinary::logic::system::loader::AbeClassLoader ();

1;

