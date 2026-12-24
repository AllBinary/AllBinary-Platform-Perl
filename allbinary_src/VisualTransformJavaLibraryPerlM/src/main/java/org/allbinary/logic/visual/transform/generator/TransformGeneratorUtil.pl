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

package org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub generate_j3_1 {
    my ($self, $abeClientInformation, $transformInfoInterface, $ownerTransformInfoInterface) = @_;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Generating View: " . ($transformInfoInterface->getName() // 'null'), $self, "generate()");
            }
            my $componentInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::TransformFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::TransformFactory'))->getInstance()->getInstance_jsig_AbeClientInformationInterface_String_TransformInfoInterface($abeClientInformation, $transformInfoInterface->getName(), $ownerTransformInfoInterface);
            my $result = $componentInterface->view();
            my $httpTransformInfoInterface = $componentInterface->getTransformInfoInterface();
            my $inputOutputTypeData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::InputOutputTypeData'} // java::lang::Object::jload('org::allbinary::logic::io::InputOutputTypeData'))->getInstance();
            if (index($result, "<HTML>") >= 0) {
                $httpTransformInfoInterface->getPropertiesHashMap()->put($inputOutputTypeData->{NAME}, $inputOutputTypeData->{DEFAULT});
            } else {
                $httpTransformInfoInterface->getPropertiesHashMap()->put($inputOutputTypeData->{NAME}, $inputOutputTypeData->{DEFAULT_FRAGMENT});
            }
            ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::generator::StoreFileGenerator'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::generator::StoreFileGenerator'))->new($componentInterface->getTransformInfoInterface())->process($result);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put("Failed to generate a view", $self, "generate()", $e);
            }
            die $e;
            } else { die $jexception; }}
}
BEGIN { *generate_jsig_AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface = \&generate_j3_1; }


# throws Exception
sub generate_j3_2 {
    my ($self, $abeClientInformation, $transformInfoDomNode, $ownerTransformInfoInterface) = @_;
        $self->generate_jsig_AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface($abeClientInformation, $transformInfoDomNode->getTransformInfoInterface(), $ownerTransformInfoInterface);
}
BEGIN { *generate_jsig_AbeClientInformationInterface_TransformInfoDomNode_TransformInfoInterface = \&generate_j3_2; }

sub generate {
    my ($invocant, @arguments) = @_;
    return generate_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method generate takes " . scalar(@arguments) . " arguments";
}

sub generate_j3 {
    my ($invocant, @arguments) = @_;
    return generate_j3_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::logic::visual::transform::info::TransformInfoInterface')) && (!defined($arguments[2]) || UNIVERSAL::isa($arguments[2], 'org::allbinary::logic::visual::transform::info::TransformInfoInterface'));
    return generate_j3_2($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::InputOutputTypeData ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::visual::transform::TransformFactory ();
# lazy: use org::allbinary::logic::visual::transform::TransformInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoDomNode ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::generator::StoreFileGenerator ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

