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

package views::compound::objectConfig::CompoundContextTransformInfoObjectConfig;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}

sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    return _new4($class, @arguments) if scalar(@arguments) == 4;
    die "No constructor of CompoundContextTransformInfoObjectConfig takes " . scalar(@arguments) . " arguments";
}


sub _new2 {
    my ($class, $abeClientInformation, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($abeClientInformation, $transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub _new3 {
    my ($class, $abeClientInformation, $transformInfoInterface, $document) = @_;
    my $self = $class->SUPER::new($abeClientInformation, $transformInfoInterface, $document);
    _init_fields($self);
        # super(...) made $self above
        $self->setDocument($self->generate($self->toXmlDoc()));
    return $self;
}


sub _new4 {
    my ($class, $abeClientInformation, $transformInfoInterface, $name, $type) = @_;
    my $self = $class->SUPER::new($abeClientInformation, $transformInfoInterface, $name, $type);
    _init_fields($self);
        # super(...) made $self above
        $self->setDocument($self->generate($self->toXmlDoc()));
    return $self;
}


# throws Exception
sub get {
    my ($self) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::get');
        my $storeName = $self->getTransformInfoInterface()->getStoreName();
        my $httpTransformInfoInterface = $self->getTransformInfoInterface();
        my $templateNameOverride = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getNonNull($httpTransformInfoInterface->getPropertiesHashMap()->get(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{PARTIAL}));
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($storeName);
        $stringBuffer->append($templateNameOverride);
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append(($org::allbinary::logic::visual::transform::info::RootTransformInfoData::NAME // java::lang::Object::jstatic('org::allbinary::logic::visual::transform::info::RootTransformInfoData', 'NAME')));
        my $rootComponentInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::TransformFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::TransformFactory'))->getInstance()->getInstance(do { my $jc = $self->{abeClientInformation}; $jc }, java::lang::Object::jstring($stringBuffer), $self->getTransformInfoInterface());
        my $viewVector = $self->getTransformDomNodes();
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Root View Called with: " . $viewVector->size(), $self, "get(transformInfoInterface)");
        }
        my $rootView = $rootComponentInterface->view();
        my $startXMLHeader = "<xsl:text disable-output-escaping=\"yes\" ><![CDATA[";
        my $endXMLHeader = "]]></xsl:text>";
        my $size = $viewVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $objectConfigTransformInfoDomNode = $viewVector->get($index);
            my $templateKey = $objectConfigTransformInfoDomNode->getReplaceKey();
            my $componentInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::TransformFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::TransformFactory'))->getInstance()->getInstance($self->{abeClientInformation}, $objectConfigTransformInfoDomNode->getTransformInfoInterface()->getName(), $self->getTransformInfoInterface());
            my $replacementViewString = $componentInterface->view();
            $replacementViewString = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DocumentToNode'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DocumentToNode'))->convertDocumentToNodeString($replacementViewString);
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $stringBuffer->append($startXMLHeader);
            $stringBuffer->append($replacementViewString);
            $stringBuffer->append($endXMLHeader);
            my $templateValue = java::lang::Object::jstring($stringBuffer);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append("Replacing: ");
                $stringBuffer->append($templateKey);
                $stringBuffer->append(" with ");
                $stringBuffer->append($templateValue);
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "get()");
            }
            my $replace = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new($templateKey, $templateValue);
            $rootView = $replace->all($rootView);
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("End: Result of a compound view: " . ($rootView // 'null'), $self, "get()");
        }
        return $rootView;
}


# throws Exception
sub createInputStream {
    my ($self) = @_;
    return $self->SUPER::createInputStream(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createInputStream');
        my $completeTemplateViewBytes = [unpack("C*", $self->get())];
        my $bais = 'java::io::ByteArrayInputStream'->new($completeTemplateViewBytes);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Template: " . (pack("C*", @{$completeTemplateViewBytes}) // 'null'), $self, "createInputStream()");
        }
        return $bais;
}

use java::lang::Object ();
use java::io::ByteArrayInputStream ();
use java::io::InputStream ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::data::tree::dom::document::DocumentToNode ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::regex::replace::Replace ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::visual::transform::TransformFactory ();
# lazy: use org::allbinary::logic::visual::transform::TransformInterface ();
use org::allbinary::logic::visual::transform::info::RootTransformInfoData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoDomNode ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

