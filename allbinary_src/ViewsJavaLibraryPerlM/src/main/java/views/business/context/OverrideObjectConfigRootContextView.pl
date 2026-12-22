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

package views::business::context::OverrideObjectConfigRootContextView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::business::context::modules::storefront::HttpStoreComponentView';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("View Name: " . ($transformInfoInterface->getName() // 'null'), $self, "OverrideObjectRootContextView()");
        }
    return $self;
}


# throws Exception
sub view {
    my ($self) = @_;
    return $self->SUPER::view(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::view');
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("View Name: " . ($self->getTransformInfoInterface()->getName() // 'null'), $self, "view()");
            }
            my $rootTransformInfoInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoHttp'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoHttp'))->new($self->getTransformInfoInterface());
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append($self->getTransformInfoInterface()->getStoreName());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
            my $nameStart = java::lang::Object::jstring($stringBuffer);
            if ($self->getTransformInfoInterface()->getName()->indexOf(($org::allbinary::logic::visual::transform::info::GeneratorTransformInfoData::NAME // java::lang::Object::jstatic('org::allbinary::logic::visual::transform::info::GeneratorTransformInfoData', 'NAME'))) > 0) {
                $rootTransformInfoInterface->setName(($nameStart // 'null') . (($org::allbinary::logic::visual::transform::info::GeneratorTransformInfoData::NAME // java::lang::Object::jstatic('org::allbinary::logic::visual::transform::info::GeneratorTransformInfoData', 'NAME')) // 'null'));
            } elsif ($self->getTransformInfoInterface()->getName()->indexOf(($org::allbinary::logic::visual::transform::info::RootTransformInfoData::NAME // java::lang::Object::jstatic('org::allbinary::logic::visual::transform::info::RootTransformInfoData', 'NAME'))) > 0) {
                $rootTransformInfoInterface->setName(($nameStart // 'null') . (($org::allbinary::logic::visual::transform::info::RootTransformInfoData::NAME // java::lang::Object::jstatic('org::allbinary::logic::visual::transform::info::RootTransformInfoData', 'NAME')) // 'null'));
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "Override Currently Not Supported");
            }
            my $overrideObjectConfigDocument = $self->getTransformInfoInterface()->getObjectConfigInterface()->toXmlDoc();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Retrieved OverrideObjectConfig: " . (($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($overrideObjectConfigDocument) // 'null'), $self, "view()");
            }
            my $transformFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::TransformFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::TransformFactory'))->getInstance();
            my $rootComponentInterface = $transformFactory->getInstance($self->{abeClientInformation}, $rootTransformInfoInterface->getName(), $rootTransformInfoInterface);
            my $transformTemplateInterface = $rootComponentInterface;
            my $componentInterface = $transformFactory->getInstance($self->{abeClientInformation}, $transformTemplateInterface->getName(), $rootComponentInterface->getTransformInfoInterface());
            my $transformInfoObjectConfigInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory'))->getInstance()->getInstance($self->{abeClientInformation}, $componentInterface->getTransformInfoInterface(), $overrideObjectConfigDocument);
            $componentInterface->getTransformInfoInterface()->setObjectConfigInterface($transformInfoObjectConfigInterface);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Set OverrideObjectConfig: " . (java::lang::Object::jstring($componentInterface->getTransformInfoInterface()->getObjectConfigInterface()) // 'null'), $self, "view()");
            }
            return $componentInterface->view();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "view()", $e);
            }
            die $e;
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::visual::transform::TransformFactory ();
# lazy: use org::allbinary::logic::visual::transform::TransformInterface ();
use org::allbinary::logic::visual::transform::info::GeneratorTransformInfoData ();
use org::allbinary::logic::visual::transform::info::RootTransformInfoData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoHttp ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigInterface ();
# lazy: use org::allbinary::logic::visual::transform::template::TransformTemplateInterface ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::w3c::dom::Document ();
use views::business::context::modules::storefront::HttpStoreComponentView ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

