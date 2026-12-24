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

package org::allbinary::logic::control::workflow::StoreTagWorkFlowFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::control::workflow::StoreTagWorkFlowFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::logic::control::workflow::StoreTagWorkFlowFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception, LicensingException
sub getInstance_j3 {
    my ($self, $abeClientInformation, $propertiesHashMap, $pageContext) = @_;
        try {
            my $workFlowClassName = $propertiesHashMap->get(($org::allbinary::business::DynamicObjectData::NAME // java::lang::Object::jstatic('org::allbinary::business::DynamicObjectData', 'NAME')));
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Creating WorkFlow: ");
                $stringBuffer->append($workFlowClassName);
                $stringBuffer->append("->");
                $stringBuffer->append(ref($org::allbinary::logic::control::workflow::StoreTagWorkFlowFactory::instance));
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $commonStrings->{GET_INSTANCE});
            }
            my $params = [(undef) x (2)];
            my $classes = [(undef) x (2)];
            $classes->[0] = ref($propertiesHashMap);
            $classes->[1] = ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::AbeFactory'} // java::lang::Object::jload('org::allbinary::logic::system::loader::AbeFactory'))->getInstance()->getClass($abeClientInformation, "javax.servlet.jsp.PageContext");
            $params->[0] = $propertiesHashMap;
            $params->[1] = $pageContext;
            return ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::AbeFactory'} // java::lang::Object::jload('org::allbinary::logic::system::loader::AbeFactory'))->getInstance()->getInstance($abeClientInformation, $workFlowClassName, $classes, $params);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                my $workFlowClassName = $propertiesHashMap->get(($org::allbinary::business::DynamicObjectData::NAME // java::lang::Object::jstatic('org::allbinary::business::DynamicObjectData', 'NAME')));
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Error Creating WorkFlow: ");
                $stringBuffer->append($workFlowClassName);
                $stringBuffer->append("->");
                $stringBuffer->append(ref($org::allbinary::logic::control::workflow::StoreTagWorkFlowFactory::instance));
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put(java::lang::Object::jstring($stringBuffer), $self, $commonStrings->{GET_INSTANCE}, $e);
            }
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                my $workFlowClassName = $propertiesHashMap->get(($org::allbinary::business::DynamicObjectData::NAME // java::lang::Object::jstatic('org::allbinary::business::DynamicObjectData', 'NAME')));
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Error Creating WorkFlow: ");
                $stringBuffer->append($workFlowClassName);
                $stringBuffer->append("->");
                $stringBuffer->append(ref($org::allbinary::logic::control::workflow::StoreTagWorkFlowFactory::instance));
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put(java::lang::Object::jstring($stringBuffer), $self, $commonStrings->{GET_INSTANCE}, $e);
            }
            die $e;
            } else { die $jexception; }}
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
# use javax::servlet::jsp::PageContext ();
use org::allbinary::business::DynamicObjectData ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::loader::AbeFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

