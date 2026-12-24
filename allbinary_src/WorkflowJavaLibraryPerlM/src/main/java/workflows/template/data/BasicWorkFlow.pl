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

package workflows::template::data::BasicWorkFlow;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::control::workflow::WorkFlowInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{abeClientInformation} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'))->getInstance();
    $self->{validationDomNodeInterface} = undef unless exists $self->{validationDomNodeInterface};
    $self->{propertiesHashMap} = undef unless exists $self->{propertiesHashMap};
    $self->{pageContext} = undef unless exists $self->{pageContext};
}


sub new {
    my ($class, $propertiesHashMap, $pageContext) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{WORKFLOW})) {
            $self->{logUtil}->putF("Properties: " . (java::lang::Object::jstring($propertiesHashMap) // 'null'), $self, "BasicWorkFlow()");
        }
        $self->{propertiesHashMap} = $propertiesHashMap;
        $self->{pageContext} = $pageContext;
        $self->{validationDomNodeInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::TransformFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::TransformFactory'))->getInstance()->getInstance($self->{abeClientInformation}, $propertiesHashMap, $pageContext);
    return $self;
}


# throws Exception
sub getName {
    my ($self) = @_;
        return $self->getPropertiesHashMap()->get(($java::lang::Object::jloaded{'org::allbinary::logic::control::workflow::WorkFlowData'} // java::lang::Object::jload('org::allbinary::logic::control::workflow::WorkFlowData'))->getInstance()->{NAME});
}


sub getPropertiesHashMap {
    my ($self) = @_;
        return $self->{propertiesHashMap};
}


sub getPageContext {
    my ($self) = @_;
        return $self->{pageContext};
}


# throws Exception
sub process {
    my ($self) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{WORKFLOW})) {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{PROCESS});
        }
        if (($self->{validationDomNodeInterface}->isValid() // java::lang::Object::jnpe())) {
            $self->{pageContext}->getOut()->print($self->{validationDomNodeInterface}->view());
            return ("" . (($javax::servlet::jsp::tagext::TagSupport::EVAL_BODY_INCLUDE // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'EVAL_BODY_INCLUDE'))));
        } else {
            $self->{pageContext}->getOut()->print($self->{validationDomNodeInterface}->validationInfo());
            return ("" . (($javax::servlet::jsp::tagext::TagSupport::SKIP_BODY // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'SKIP_BODY'))));
        }
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::jsp::PageContext ();
# use javax::servlet::jsp::tagext::TagSupport ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::validate::ValidationComponentInterface ();
# lazy: use org::allbinary::logic::control::workflow::WorkFlowData ();
use org::allbinary::logic::control::workflow::WorkFlowInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory ();
# lazy: use org::allbinary::logic::visual::transform::TransformFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

