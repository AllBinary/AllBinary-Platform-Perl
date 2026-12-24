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

package admin::taghelpers::HelperFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws LicensingException
sub getInstance_j5_1 {
    my ($class, $abeClientInformation, $factoryName, $className, $hashMap, $httpServletRequest) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        try {
            my $params = [(undef) x (2)];
            my $classes = [(undef) x (2)];
            my $abeFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::AbeFactory'} // java::lang::Object::jload('org::allbinary::logic::system::loader::AbeFactory'))->getInstance();
            $classes->[0] = ref($hashMap);
            $classes->[1] = $abeFactory->getClass($abeClientInformation, "javax.servlet.http.HttpServletRequest");
            $params->[0] = $hashMap;
            $params->[1] = $httpServletRequest;
            my $anyType = $abeFactory->getInstance($abeClientInformation, $className, $classes, $params);
            return $anyType;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            my $error = "Failed To Get Instance Args: HashMap=" . (java::lang::Object::jstring($hashMap) // 'null') . " HttpServletRequest=" . ($httpServletRequest // 'null');
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                $logUtil->put($error, ($factoryName // 'null') . "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", $e);
            }
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed To Get Instance";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                $logUtil->put($error, ($factoryName // 'null') . "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *getInstance_jsig_AbeClientInformationInterface_String_String_HashMap_HttpServletRequest = \&getInstance_j5_1; }


# throws LicensingException
sub getInstance_j5_2 {
    my ($class, $abeClientInformation, $factoryName, $className, $hashMap, $pageContext) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        try {
            my $params = [(undef) x (2)];
            my $classes = [(undef) x (2)];
            my $abeFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::AbeFactory'} // java::lang::Object::jload('org::allbinary::logic::system::loader::AbeFactory'))->getInstance();
            $classes->[0] = ref($hashMap);
            $classes->[1] = $abeFactory->getClass($abeClientInformation, "javax.servlet.jsp.PageContext");
            $params->[0] = $hashMap;
            $params->[1] = $pageContext;
            my $anyType = $abeFactory->getInstance($abeClientInformation, $className, $classes, $params);
            return $anyType;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                my $error = "Failed To Get Instance Args: HashMap=" . (java::lang::Object::jstring($hashMap) // 'null') . " PageContext=" . ($pageContext // 'null');
                $logUtil->put($error, ($factoryName // 'null') . "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", $e);
            }
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $logUtil->put($commonStrings->{EXCEPTION}, ($factoryName // 'null') . "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *getInstance_jsig_AbeClientInformationInterface_String_String_HashMap_PageContext = \&getInstance_j5_2; }


# throws LicensingException
sub getInstance_j6 {
    my ($class, $abeClientInformation, $factoryName, $className, $hashMap, $specialhashMap, $pageContext) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        try {
            my $params = [(undef) x (3)];
            my $classes = [(undef) x (3)];
            my $abeFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::AbeFactory'} // java::lang::Object::jload('org::allbinary::logic::system::loader::AbeFactory'))->getInstance();
            $classes->[0] = ref($hashMap);
            $classes->[1] = ref($specialhashMap);
            $classes->[2] = $abeFactory->getClass($abeClientInformation, "javax.servlet.jsp.PageContext");
            $params->[0] = $hashMap;
            $params->[1] = $specialhashMap;
            $params->[2] = $pageContext;
            my $anyType = $abeFactory->getInstance($abeClientInformation, $className, $classes, $params);
            return $anyType;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                my $error = "Failed To Get Instance Args: HashMap=" . (java::lang::Object::jstring($hashMap) // 'null') . " PageContext=" . ($pageContext // 'null');
                $logUtil->put($error, ($factoryName // 'null') . "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", $e);
            }
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $logUtil->put($commonStrings->{EXCEPTION}, ($factoryName // 'null') . "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", $e);
            }
            return undef;
            } else { die $jexception; }}
}


# throws LicensingException
sub getInstance_j3 {
    my ($class, $abeClientInformation, $factoryName, $className) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        try {
            my $anyType = ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::AbeFactory'} // java::lang::Object::jload('org::allbinary::logic::system::loader::AbeFactory'))->getInstance()->getInstance($abeClientInformation, $className);
            return $anyType;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $logUtil->put($commonStrings->{EXCEPTION}, ($factoryName // 'null') . "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", $e);
            }
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $logUtil->put($commonStrings->{EXCEPTION}, ($factoryName // 'null') . "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", $e);
            }
            return undef;
            } else { die $jexception; }}
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j5($invocant, @arguments) if scalar(@arguments) == 5;
    return getInstance_j6($invocant, @arguments) if scalar(@arguments) == 6;
    return getInstance_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

sub getInstance_j5 {
    my ($invocant, @arguments) = @_;
    return getInstance_j5_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) && !ref($arguments[1]) && !ref($arguments[2]) && (!defined($arguments[3]) || (ref($arguments[3]) && ref($arguments[3]) ne 'ARRAY')) && (!defined($arguments[4]) || (ref($arguments[4]) && ref($arguments[4]) ne 'ARRAY'));
    return getInstance_j5_2($invocant, @arguments);
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::loader::AbeFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

