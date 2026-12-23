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

package org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{abeClientInformation} = undef unless exists $self->{abeClientInformation};
}

sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    return _new4($class, @arguments) if scalar(@arguments) == 4;
    die "No constructor of GenericStoreTransformInfoObjectConfig takes " . scalar(@arguments) . " arguments";
}


sub _new2 {
    my ($class, $abeClientInformation, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{abeClientInformation} = $abeClientInformation;
    return $self;
}


sub _new3 {
    my ($class, $abeClientInformation, $transformInfoInterface, $document) = @_;
    my $self = $class->SUPER::new($transformInfoInterface, $document);
    _init_fields($self);
        # super(...) made $self above
        $self->{abeClientInformation} = $abeClientInformation;
        $self->setDocument($self->generate($self->toXmlDoc()));
    return $self;
}


sub _new4 {
    my ($class, $abeClientInformation, $transformInfoInterface, $name, $type) = @_;
    my $self = $class->SUPER::new($transformInfoInterface, $name, $type);
    _init_fields($self);
        # super(...) made $self above
        $self->{abeClientInformation} = $abeClientInformation;
        $self->setDocument($self->generate($self->toXmlDoc()));
    return $self;
}


# throws Exception
sub generate_j1 {
    my ($self, $objectConfigDocument) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("TransformInfo: ");
            if (defined($self->getTransformInfoInterface())) {
                $stringBuffer->append($self->getTransformInfoInterface()->getName());
            } else {
                $stringBuffer->append("No Owner!?#\@");
            }
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "generate()");
        }
        my $transformInfoHttpStoreInterface = $self->getTransformInfoInterface();
        my $objectConfigDocumentString = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($objectConfigDocument);
        my $replaceHashMap = $self->createReplaceHashMap($transformInfoHttpStoreInterface, $objectConfigDocumentString);
        return $self->generate($objectConfigDocumentString, $replaceHashMap);
}


# throws Exception
sub createReplaceHashMap {
    my ($self, $transformInfoHttpStoreInterface, $objectConfigDocumentString) = @_;
    return $self->SUPER::createReplaceHashMap(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::visual::transform::info::TransformInfoHttp'))) && __PACKAGE__->can('SUPER::createReplaceHashMap');
        my $storeName = $transformInfoHttpStoreInterface->getStoreName();
        my $hashMap = $self->createHashMap($transformInfoHttpStoreInterface, $objectConfigDocumentString);
        my $transformInfoObjectConfigData = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance();
        $hashMap->put(($transformInfoObjectConfigData->{VARKEY} // 'null') . (($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME} // 'null'), $storeName);
        my $pageName = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil'))->getInstance()->getPageNameHack($self->getTransformInfoInterface()->getName(), $storeName);
        $hashMap->put(($transformInfoObjectConfigData->{VARKEY} // 'null') . (($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{PARTIAL} // 'null'), $pageName);
        return $hashMap;
}


# throws Exception
sub createHashMap {
    my ($self, $transformInfoHttpStoreInterface, $objectConfigDocumentString) = @_;
    return $self->SUPER::createHashMap(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::visual::transform::info::TransformInfoHttp'))) && __PACKAGE__->can('SUPER::createHashMap');
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $storeName = $transformInfoHttpStoreInterface->getStoreName();
        my $propertiesHashMap = $transformInfoHttpStoreInterface->getPropertiesHashMap();
        my $templateNameOverride = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getNonNull($propertiesHashMap->get(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{PARTIAL}));
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("TemplateNameOverride: " . ($templateNameOverride // 'null'), $self, "generate()");
        }
        my $templateNameStringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $templateNameStringBuffer->append($storeName);
        $templateNameStringBuffer->append($templateNameOverride);
        $templateNameStringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $templateNameStringBuffer->append(($org::allbinary::logic::visual::transform::info::RootTransformInfoData::NAME // java::lang::Object::jstatic('org::allbinary::logic::visual::transform::info::RootTransformInfoData', 'NAME')));
        my $templateNameKey = (($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{VARKEY} // 'null') . (($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{OWNER} // 'null');
        if (index($objectConfigDocumentString, $templateNameKey) != -1) {
            my $templateInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::TransformTemplateFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::TransformTemplateFactory'))->getInstance()->getInstance(do { my $jc = $self->{abeClientInformation}; $jc }, java::lang::Object::jstring($templateNameStringBuffer), $transformInfoHttpStoreInterface->getPropertiesHashMap(), $transformInfoHttpStoreInterface->getPageContext());
            my $selectedTemplate = $templateInterface->getName();
            $hashMap->put($templateNameKey, $selectedTemplate);
        }
        return $hashMap;
}


# throws Exception
sub generate_j2 {
    my ($self, $objectConfigDocumentString, $hashMap) = @_;
        my $replace = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new($hashMap);
        my $newObjectConfigDocument = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($replace->all($objectConfigDocumentString));
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Final ObjectConfig: " . (($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($newObjectConfigDocument) // 'null'), $self, "generate()");
        }
        return $newObjectConfigDocument;
}

sub generate {
    my ($invocant, @arguments) = @_;
    return generate_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return generate_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::generate(@arguments) if __PACKAGE__->can('SUPER::generate');
    die "No method generate takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::regex::replace::Replace ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
use org::allbinary::logic::visual::transform::info::RootTransformInfoData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoHttp ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::template::TransformTemplateFactory ();
# lazy: use org::allbinary::logic::visual::transform::template::TransformTemplateInterface ();
# lazy: use org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData ();

1;

