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

package org::allbinary::logic::visual::transform::TransformFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::visual::transform::TransformFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::logic::visual::transform::TransformFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getInstance_j3_1 {
    my ($self, $abeClientInformation, $viewName, $ownerTransformInfoInterface) = @_;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                $self->{logUtil}->putF("Creating Transform: " . ($viewName // 'null'), $self, $self->{commonStrings}->{GET_INSTANCE});
            }
            my $ownerTransformInfoHttpInterface = $ownerTransformInfoInterface;
            my $transformInfoEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'} // java::lang::Object::jload('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'))->getInstance();
            my $transformInfoInterface = $transformInfoEntity->get($viewName, $ownerTransformInfoHttpInterface->getPropertiesHashMap(), $ownerTransformInfoHttpInterface->getPageContext());
            if (!defined($transformInfoInterface)) {
                die java::lang::Throwable::jnew('java::lang::Exception', "No Such View In DB: " . ($viewName // 'null'));
            }
            $transformInfoInterface->setChild();
            my $anyType = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory'))->getInstance()->getInstance($abeClientInformation, $transformInfoInterface);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                $self->{logUtil}->putF("Created Transform: " . ($viewName // 'null'), $self, $self->{commonStrings}->{GET_INSTANCE});
            }
            return $anyType;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{GET_INSTANCE}, $e);
            }
            die $e;
            } else { die $jexception; }}
}
BEGIN { *getInstance_jsig_AbeClientInformationInterface_String_TransformInfoInterface = \&getInstance_j3_1; }


# throws Exception
sub getInstance_j3_2 {
    my ($self, $abeClientInformation, $propertiesHashMap, $pageContext) = @_;
        try {
            my $transformInfoData = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                $self->{logUtil}->putF("Creating Transform: " . ($propertiesHashMap->get($transformInfoData->{NAME}) // 'null'), $self, $self->{commonStrings}->{GET_INSTANCE});
            }
            my $transformInfoEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'} // java::lang::Object::jload('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'))->getInstance();
            my $transformInfoInterface = $transformInfoEntity->get($propertiesHashMap->get($transformInfoData->{NAME}), $propertiesHashMap, $pageContext);
            if (defined($transformInfoInterface)) {
                $transformInfoInterface->override($propertiesHashMap);
            } else {
                $transformInfoInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoHttpFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoHttpFactory'))->getInstance($propertiesHashMap, $pageContext);
            }
            my $anyType = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory'))->getInstance()->getInstance($abeClientInformation, $transformInfoInterface);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                $self->{logUtil}->putF("Created Transform: " . ($propertiesHashMap->get($transformInfoData->{NAME}) // 'null'), $self, $self->{commonStrings}->{GET_INSTANCE});
            }
            return $anyType;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Failed To Get Instance: ");
                $stringBuffer->append($propertiesHashMap->get(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{NAME}));
                $stringBuffer->append("->TransformFactory");
                $self->{logUtil}->put(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{GET_INSTANCE}, $e);
            }
            die $e;
            } else { die $jexception; }}
}
BEGIN { *getInstance_jsig_AbeClientInformationInterface_HashMap_PageContext = \&getInstance_j3_2; }


# throws Exception
sub getInstance_j2 {
    my ($self, $abeClientInformation, $transformInfoInterface) = @_;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                $self->{logUtil}->putF("Creating Transform: " . ($transformInfoInterface->getName() // 'null'), $self, "getInstance(TransformInfoInterface)");
            }
            my $anyType = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory'))->getInstance()->getInstance($abeClientInformation, $transformInfoInterface);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                $self->{logUtil}->putF("Created Transform: " . ($transformInfoInterface->getName() // 'null'), $self, "getInstance(TransformInfoInterface)");
            }
            return $anyType;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getInstance(TransformInfoInterface)", $e);
            }
            die $e;
            } else { die $jexception; }}
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

sub getInstance_j3 {
    my ($invocant, @arguments) = @_;
    return getInstance_j3_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) && !ref($arguments[1]) && (!defined($arguments[2]) || UNIVERSAL::isa($arguments[2], 'org::allbinary::logic::visual::transform::info::TransformInfoInterface'));
    return getInstance_j3_2($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::data::tables::transform::info::TransformInfoEntity ();
# lazy: use org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoHttpFactory ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

