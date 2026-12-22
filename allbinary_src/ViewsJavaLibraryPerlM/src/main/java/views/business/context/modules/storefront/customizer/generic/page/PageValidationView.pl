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

package views::business::context::modules::storefront::customizer::generic::page::PageValidationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::business::context::modules::storefront::customizer::generic::page::PageView','org::allbinary::logic::control::validate::ValidationComponentInterface';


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
            $self->{logUtil}->putF("View Name: " . ($transformInfoInterface->getName() // 'null'), $self, "PageViewValidation()");
        }
    return $self;
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        try {
            my $isValid = 1;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{IS_VALID});
            }
            my $transformInfoEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'} // java::lang::Object::jload('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'))->getInstance();
            my $pageObjectConfigInterface = $self->getTransformInfoInterface()->getObjectConfigInterface();
            my $allViewsToBeModifiedVector = $pageObjectConfigInterface->getGroupTransforms();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Views To Be Modified: " . $allViewsToBeModifiedVector->size(), $self, "get(transformInfoInterface)");
            }
            my $size = $allViewsToBeModifiedVector->size();
            for (my $index = 0; $index < $size; $index++) {
                my $transformInfoInterface = $allViewsToBeModifiedVector->get($index);
                my $viewNameOfViewToBeModified = $transformInfoInterface->getName();
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append($self->getTransformInfoInterface()->getName());
                    $stringBuffer->append(" is modifying view: ");
                    $stringBuffer->append($viewNameOfViewToBeModified);
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "insert()");
                }
                my $httpTransformInfoInterface = $self->getTransformInfoInterface();
                my $specifiedTransformInfoInterface = $transformInfoEntityInterface->get($viewNameOfViewToBeModified, $httpTransformInfoInterface->getPropertiesHashMap(), $httpTransformInfoInterface->getPageContext());
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append($self->getTransformInfoInterface()->getName());
                    $stringBuffer->append(" is adding data to view: ");
                    $stringBuffer->append($viewNameOfViewToBeModified);
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "insert()");
                }
                my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
                my $title = java::lang::Object::jstring_call($specifiedTransformInfoInterface->getName(), 'substring', java::lang::Object::jstring_call($self->getTransformInfoInterface()->getStoreName(), 'length'));
                if (($title cmp "index") == 0) {
                    $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData'))->getInstance()->{TEXT}, ($self->getTransformInfoInterface()->getStoreName() // 'null') . " - Home Page");
                } else {
                    $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData'))->getInstance()->{TEXT}, ($self->getTransformInfoInterface()->getStoreName() // 'null') . " -" . ($title // 'null'));
                }
                my $pageValidation = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::page::PageValidation'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::page::PageValidation'))->new($hashMap);
                if (java::lang::Object::jsame($pageValidation->isValid(), 0)
            ) {
                    $isValid = 0;
                }
                if (java::lang::Object::jsame($isValid, 1)
            ) {
                    my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create();
                    $document->appendChild($pageValidation->toXmlNode($document));
                    my $documentString = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($document);
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                        $stringBuffer->append($viewNameOfViewToBeModified);
                        $stringBuffer->append(" is changing data in ");
                        $stringBuffer->append(java::lang::Object::jstring($specifiedTransformInfoInterface->getDataFilePath()));
                        $stringBuffer->append(" to the following data:\n");
                        $stringBuffer->append($documentString);
                        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{IS_VALID});
                    }
                    'views::business::context::modules::storefront::customizer::CustomizerUtil'->getInstance()->write($specifiedTransformInfoInterface, $documentString);
                }
            }
            return $isValid;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Failed to validate", $self, $self->{commonStrings}->{IS_VALID}, $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub validationInfo {
    my ($self) = @_;
    return $self->SUPER::validationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validationInfo');
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            my $transformInfoEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'} // java::lang::Object::jload('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'))->getInstance();
            my $objectConfig = $self->getTransformInfoInterface()->getObjectConfigInterface();
            my $httpTransformInfoInterface = $self->getTransformInfoInterface();
            my $allViewsToBeModifiedVector = $objectConfig->getGroupTransforms();
            my $size = $allViewsToBeModifiedVector->size();
            for (my $index = 0; $index < $size; $index++) {
                my $transformInfoInterface = $allViewsToBeModifiedVector->get($index);
                my $viewNameOfViewToBeModified = $transformInfoInterface->getName();
                my $specifiedTransformInfoInterface = $transformInfoEntityInterface->get($viewNameOfViewToBeModified, $httpTransformInfoInterface->getPropertiesHashMap(), $httpTransformInfoInterface->getPageContext());
                my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
                my $title = java::lang::Object::jstring_call($specifiedTransformInfoInterface->getName(), 'substring', java::lang::Object::jstring_call($self->getTransformInfoInterface()->getStoreName(), 'length'));
                if (($title cmp "index") == 0) {
                    $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData'))->getInstance()->{TEXT}, ($self->getTransformInfoInterface()->getStoreName() // 'null') . " - Home Page");
                } else {
                    $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData'))->getInstance()->{TEXT}, ($self->getTransformInfoInterface()->getStoreName() // 'null') . " -" . ($title // 'null'));
                }
                my $pageValidation = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::page::PageValidation'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::page::PageValidation'))->new($hashMap);
                if (java::lang::Object::jsame($pageValidation->isValid(), 0)
            ) {
                    $stringBuffer->append("TransformInfo Name for PageValidation:" . ($specifiedTransformInfoInterface->getName() // 'null'));
                    $stringBuffer->append("PageValidation:" . ($hashMap // 'null'));
                    $stringBuffer->append("PageValidation Info:" . ($pageValidation->validationInfo() // 'null'));
                }
            }
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Failed to generate validation error info", $self, "validationInfo()", $e);
            }
            return "An auto generated page name was invalid.";
            } else { die $jexception; }}
}


sub toValidationInfoDoc {
    my ($self) = @_;
    return $self->SUPER::toValidationInfoDoc(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toValidationInfoDoc');
        return undef;
}


sub toValidationInfoNode {
    my ($self, $document) = @_;
    return $self->SUPER::toValidationInfoNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toValidationInfoNode');
        return undef;
}


# throws Exception
sub getTransformInfoInterface {
    my ($self) = @_;
    return $self->SUPER::getTransformInfoInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransformInfoInterface');
        return $self->SUPER::getTransformInfoInterface();
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::data::tables::transform::info::TransformInfoEntity ();
# lazy: use org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::validate::ValidationComponentInterface ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfo ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigInterface ();
# lazy: use org::allbinary::logic::visual::transform::template::customizer::page::PageValidation ();
# lazy: use org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use views::business::context::modules::storefront::customizer::CustomizerUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use views::business::context::modules::storefront::customizer::generic::page::PageView ();

1;

