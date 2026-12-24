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

package org::allbinary::logic::visual::theme::ThemeValidation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::visual::theme::ThemeInterface','org::allbinary::logic::control::validate::ValidationInterface','org::allbinary::data::tree::dom::DomNodeInterface','org::allbinary::logic::visual::transform::info::CompositeTransformInfoInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{transformInfoInterface} = undef unless exists $self->{transformInfoInterface};
    $self->{styleValidationInterface} = undef unless exists $self->{styleValidationInterface};
    $self->{themeName} = undef unless exists $self->{themeName};
    $self->{themePreviewImageName} = undef unless exists $self->{themePreviewImageName};
    $self->{webAppAbPath} = undef unless exists $self->{webAppAbPath};
    $self->{categoryAbPath} = undef unless exists $self->{categoryAbPath};
    $self->{fileAbPath} = undef unless exists $self->{fileAbPath};
}

sub new {
    my ($class, @arguments) = @_;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of ThemeValidation takes " . scalar(@arguments) . " arguments";
}

sub _new2 {
    my ($class, @arguments) = @_;
    return _new2_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::visual::transform::info::TransformInfoInterface')) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY'));
    return _new2_2($class, @arguments);
}


sub _new3 {
    my ($class, $transformInfoInterface, $cssStyleValidation, $categoryThemePath) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{transformInfoInterface} = $transformInfoInterface;
        my $pathData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance();
        my $pathUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::PathUtil'} // java::lang::Object::jload('org::allbinary::logic::io::path::PathUtil'))->getInstance();
        $self->{categoryAbPath} = $pathUtil->removeNameFromPath($categoryThemePath);
        $self->{themeName} = $pathData->getNameFromPath($categoryThemePath);
        $self->{styleValidationInterface} = $cssStyleValidation;
        $self->init();
    return $self;
}


sub _new2_1 {
    my ($class, $transformInfoInterface, $hashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{transformInfoInterface} = $transformInfoInterface;
        my $categoryThemeAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($hashMap->get(($java::lang::Object::jloaded{'org::allbinary::logic::visual::theme::ThemeData'} // java::lang::Object::jload('org::allbinary::logic::visual::theme::ThemeData'))->getInstance()->{PATH}), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        my $pathData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance();
        my $pathUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::PathUtil'} // java::lang::Object::jload('org::allbinary::logic::io::path::PathUtil'))->getInstance();
        $self->{categoryAbPath} = $pathUtil->removeNameFromPath(java::lang::Object::jstring($categoryThemeAbPath));
        $self->{themeName} = $pathData->getNameFromPath(java::lang::Object::jstring($categoryThemeAbPath));
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("CategoryThemePath: ");
            $stringBuffer->append(java::lang::Object::jstring($categoryThemeAbPath));
            $stringBuffer->append(" & CategoryPath: ");
            $stringBuffer->append(java::lang::Object::jstring($self->{categoryAbPath}));
            $stringBuffer->append(" & ThemeName: ");
            $stringBuffer->append($self->{themeName});
            $self->{logUtil}->putF("Http Request Constructor", $self, java::lang::Object::jstring($stringBuffer));
        }
        $self->init();
    return $self;
}


sub _new2_2 {
    my ($class, $storeThemeCategoryInterface, $node) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{transformInfoInterface} = $storeThemeCategoryInterface->getTransformInfoInterface();
        $self->{categoryAbPath} = $storeThemeCategoryInterface->getPath();
        my $themeNameNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::logic::visual::theme::ThemeData'} // java::lang::Object::jload('org::allbinary::logic::visual::theme::ThemeData'))->getInstance()->{NAME}, $node->getChildNodes());
        my $valueNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::data::tree::dom::DomData::VALUE // java::lang::Object::jstatic('org::allbinary::data::tree::dom::DomData', 'VALUE')), $themeNameNode->getChildNodes());
        $self->{themeName} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($valueNode);
        my $previewImageNameNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::logic::visual::theme::ThemeData'} // java::lang::Object::jload('org::allbinary::logic::visual::theme::ThemeData'))->getInstance()->{PREVIEW_IMAGE_NAME}, $node->getChildNodes());
        my $previewImageNameValueNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::data::tree::dom::DomData::VALUE // java::lang::Object::jstatic('org::allbinary::data::tree::dom::DomData', 'VALUE')), $previewImageNameNode->getChildNodes());
        $self->{themePreviewImageName} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($previewImageNameValueNode);
        $self->{webAppAbPath} = $storeThemeCategoryInterface->getWebAppPath();
        $self->init($storeThemeCategoryInterface);
    return $self;
}


# throws Exception
sub init_j0 {
    my ($self) = @_;
        my $categoryFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::store::theme::StoreThemeCategoryFactory'} // java::lang::Object::jload('org::allbinary::business::category::store::theme::StoreThemeCategoryFactory'))->new($self->getTransformInfoInterface());
        my $categoryLoaderInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tree::category::CategoryLoaderFactory'} // java::lang::Object::jload('org::allbinary::data::tree::category::CategoryLoaderFactory'))->getInstance($categoryFactoryInterface);
        my $rootStoreThemeCategoryInterface = $categoryFactoryInterface->getRootInstance();
        $self->init($rootStoreThemeCategoryInterface);
}


# throws Exception
sub init_j1 {
    my ($self, $storeThemeCategoryInterface) = @_;
        $self->{fileAbPath} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((java::lang::Object::jstring($storeThemeCategoryInterface->getRootFilePath()) // 'null') . (java::lang::Object::jstring($self->{categoryAbPath}) // 'null'), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        $self->{webAppAbPath} = $storeThemeCategoryInterface->getWebAppPath();
}

sub init {
    my ($invocant, @arguments) = @_;
    return init_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return init_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method init takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub getTransformInfoInterface {
    my ($self) = @_;
        return $self->{transformInfoInterface};
}


sub getName {
    my ($self) = @_;
        return $self->{themeName};
}


sub getPreviewImageName {
    my ($self) = @_;
        return $self->{themePreviewImageName};
}


sub getPreviewImagePath {
    my ($self) = @_;
        return (java::lang::Object::jstring($self->{webAppAbPath}) // 'null') . (java::lang::Object::jstring($self->{categoryAbPath}) // 'null');
}


sub getPath {
    my ($self) = @_;
        return java::lang::Object::jstring($self->{categoryAbPath});
}


# throws Exception
sub getCssStyleValidation {
    my ($self) = @_;
        if (!defined($self->{styleValidationInterface})) {
            my $cssStyleFileAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($self->{fileAbPath}), (substr($self->{themeName} // 'null', 0) // 'null') . (($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP} // 'null') . (($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{UNCRYPTED_EXTENSION} // 'null'));
            my $cryptFileReader = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::file::CryptFileReader'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::file::CryptFileReader'))->new(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{UNCRYPTED_EXTENSION}, ($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{ENCRYPTED_EXTENSION});
            my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($cryptFileReader->get($cssStyleFileAbPath));
            $self->{styleValidationInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation'))->_new1_1($document);
        }
        return $self->{styleValidationInterface};
}


sub isValid {
    my ($self) = @_;
        try {
            my $isValid = 1;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{IS_VALID});
            }
            if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isValidRequired(java::lang::Object::jstring($self->{categoryAbPath}), ($org::allbinary::logic::communication::sql::AbSqlData::MINSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MINSTRING')), ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))))) {
                $isValid = 0;
            }
            if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isValidRequired($self->{themeName}, ($org::allbinary::logic::communication::sql::AbSqlData::MINSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MINSTRING')), ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))))) {
                $isValid = 0;
            }
            if (!(($self->getCssStyleValidation()->isValid() // java::lang::Object::jnpe()))) {
                $isValid = 0;
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("End: " . ($isValid ? "true" : "false"), $self, $self->{commonStrings}->{IS_VALID});
            }
            return $isValid;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put("Failed to validate form", $self, $self->{commonStrings}->{IS_VALID}, $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub validationInfo {
    my ($self) = @_;
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Theme Validation Error");
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Failed to generate validation error info", $self, "validationInfo()", $e);
            }
            return "Error Validating Form";
            } else { die $jexception; }}
}


sub toValidationInfoDoc {
    my ($self) = @_;
        return undef;
}


sub toValidationInfoNode {
    my ($self, $document) = @_;
        return undef;
}


sub getKey {
    my ($self) = @_;
        return $self->getName();
}


sub toVector {
    my ($self) = @_;
        my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $vector->add($self->getName());
        $vector->add($self->getPath());
        $vector->add($self->getPreviewImageName());
        $vector->add($self->getPreviewImagePath());
        return $vector;
}


sub toHashMap {
    my ($self) = @_;
        my $themeData = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::theme::ThemeData'} // java::lang::Object::jload('org::allbinary::logic::visual::theme::ThemeData'))->getInstance();
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put($themeData->{NAME}, $self->getName());
        $hashMap->put($themeData->{PATH}, $self->getPath());
        $hashMap->put($themeData->{PREVIEW_IMAGE_NAME}, $self->getPreviewImageName());
        $hashMap->put($themeData->{PREVIEW_IMAGE_PATH}, $self->getPreviewImagePath());
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::theme::ThemeData'} // java::lang::Object::jload('org::allbinary::logic::visual::theme::ThemeData'))->getInstance()->{NAME}, $self->toHashMap());
        my $domNodeInterface = $self->getCssStyleValidation();
        $node->appendChild($domNodeInterface->toXmlNode($document));
        return $node;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::category::CategoryData ();
# lazy: use org::allbinary::business::category::CategoryFactoryInterface ();
# lazy: use org::allbinary::business::category::store::theme::StoreThemeCategoryFactory ();
# lazy: use org::allbinary::business::category::store::theme::StoreThemeCategoryInterface ();
# lazy: use org::allbinary::data::tree::category::CategoryLoaderFactory ();
# lazy: use org::allbinary::data::tree::category::CategoryLoaderInterface ();
use org::allbinary::data::tree::dom::DomData ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlData ();
# lazy: use org::allbinary::logic::control::crypt::file::CryptFileReader ();
use org::allbinary::logic::control::validate::ValidationInterface ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::io::path::PathUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
use org::allbinary::logic::visual::transform::info::CompositeTransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::visual::theme::ThemeInterface ();
# lazy: use org::allbinary::logic::visual::theme::ThemeData ();

1;

