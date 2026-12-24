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

package org::allbinary::logic::visual::transform::info::TransformInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::visual::transform::info::TransformInfoInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{abeClientInformation} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'))->getInstance();
    $self->{isChild} = 0;
    $self->{name} = undef unless exists $self->{name};
    $self->{storeName} = undef unless exists $self->{storeName};
    $self->{objectFileName} = undef unless exists $self->{objectFileName};
    $self->{anyType} = undef unless exists $self->{anyType};
    $self->{objectConfigFileName} = undef unless exists $self->{objectConfigFileName};
    $self->{objectConfigInterface} = undef unless exists $self->{objectConfigInterface};
    $self->{template} = undef unless exists $self->{template};
    $self->{templateFileName} = undef unless exists $self->{templateFileName};
    $self->{dataFileName} = undef unless exists $self->{dataFileName};
    $self->{data} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new5($class, @arguments) if scalar(@arguments) == 5;
    die "No constructor of TransformInfo takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub _new1 {
    my ($class, $name) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setName($name);
    return $self;
}


sub _new5 {
    my ($class, $name, $objectFileName, $objectConfigFileName, $templateFileName, $dataFileName) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setName($name);
        $self->setObjectFile($objectFileName);
        $self->setObjectConfigFile($objectConfigFileName);
        $self->setTemplateFile($templateFileName);
        $self->setDataFile($dataFileName);
    return $self;
}


# throws Exception
sub override {
    my ($self, $hashMap) = @_;
        my $transformInfoData = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance();
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        my $aName = $hashMap->get($transformInfoData->{NAME});
        if (!($stringValidationUtil->isEmpty($aName))) {
            $self->{name} = $aName;
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("TransformInfo properties overridden for: ");
            $stringBuffer->append($self->getName());
            $stringBuffer->append("\n properties: ");
            $stringBuffer->append(java::lang::Object::jstring($hashMap));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "override(HashMap hashMap)");
        }
        my $aStoreName = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME});
        if (!($stringValidationUtil->isEmpty($aStoreName))) {
            $self->{storeName} = $aStoreName;
        }
        my $aObjectFileName = $hashMap->get($transformInfoData->{OBJECTFILENAME});
        if (!($stringValidationUtil->isEmpty($aObjectFileName))) {
            $self->{objectFileName} = $aObjectFileName;
        }
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath());
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{XSLPATH});
        $stringBuffer->append($self->{storeName});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
        my $fileAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($stringBuffer), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        my $aObject = $hashMap->get($transformInfoData->{OBJECT});
        if (!($stringValidationUtil->isEmpty($aObject))) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("TransformInfo override view Object for: " . ($self->getName() // 'null'), $self, "override(HashMap hashMap)");
            }
            my $fileDataString = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::file::CryptFileReader'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::file::CryptFileReader'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::viewObject::TransformInfoObjectData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::viewObject::TransformInfoObjectData'))->getInstance()->{UNCRYPTED_EXTENSION}, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::viewObject::TransformInfoObjectData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::viewObject::TransformInfoObjectData'))->getInstance()->{ENCRYPTED_EXTENSION})->get(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($fileAbPath), $aObject));
            if (defined($fileDataString)) {
                $self->{anyType} = $fileDataString;
            }
        }
        if (!($stringValidationUtil->isEmpty($hashMap->get($transformInfoData->{OBJECTCONFIG})))) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("TransformInfo override ObjectConfig for: " . ($self->getName() // 'null'), $self, "override(HashMap hashMap)");
            }
            $self->setObjectConfig($hashMap->get($transformInfoData->{OBJECTCONFIG}));
        }
        my $objectConfigFileName = $hashMap->get($transformInfoData->{OBJECTCONFIGFILENAME});
        if (!($stringValidationUtil->isEmpty($objectConfigFileName))) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("TransformInfo override ObjectConfig File for: " . ($self->getName() // 'null'), $self, "override(HashMap hashMap)");
            }
            $self->setObjectConfigFile($objectConfigFileName);
        }
        my $type = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::logic::io::OutputTypeData'} // java::lang::Object::jload('org::allbinary::logic::io::OutputTypeData'))->getInstance()->{NAME});
        if (!($stringValidationUtil->isEmpty($type))) {
            if (!defined($self->getObjectConfigInterface())) {
                $self->setObjectConfigInterface(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig'))->new($self));
            }
            $self->getObjectConfigInterface()->setOutputTypeName($type);
        }
        my $aTemplateFileName = $hashMap->get($transformInfoData->{TEMPLATEFILENAME});
        if (!($stringValidationUtil->isEmpty($aTemplateFileName))) {
            $self->{templateFileName} = $aTemplateFileName;
        }
        my $aTemplate = $hashMap->get($transformInfoData->{TEMPLATE});
        if (!($stringValidationUtil->isEmpty($aTemplate))) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("TransformInfo override Template for: " . ($self->getName() // 'null'), $self, "override(HashMap hashMap)");
            }
            my $fileDataString = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::file::CryptFileReader'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::file::CryptFileReader'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'))->getInstance()->{UNCRYPTED_EXTENSION}, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'))->getInstance()->{ENCRYPTED_EXTENSION})->get(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($fileAbPath), $aTemplate));
            if (!($stringValidationUtil->isEmpty($fileDataString))) {
                $self->{template} = $fileDataString;
            }
        }
        my $aDataFileName = $hashMap->get($transformInfoData->{DATAFILENAME});
        if (!($stringValidationUtil->isEmpty($aDataFileName))) {
            $self->{dataFileName} = $aDataFileName;
        }
        my $aData = $hashMap->get($transformInfoData->{DATA});
        if (!($stringValidationUtil->isEmpty($aData))) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("TransformInfo override Data for: " . ($self->getName() // 'null'), $self, "override(HashMap hashMap)");
            }
            my $fileDataString = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::file::CryptFileReader'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::file::CryptFileReader'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::data::TransformInfoDataData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::data::TransformInfoDataData'))->getInstance()->{UNCRYPTED_EXTENSION}, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::data::TransformInfoDataData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::data::TransformInfoDataData'))->getInstance()->{ENCRYPTED_EXTENSION})->get(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($fileAbPath), $aData));
            if (!($stringValidationUtil->isEmpty($fileDataString))) {
                $self->{data} = $fileDataString;
            }
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Name: ");
            $stringBuffer->append($aName);
            $stringBuffer->append("\nTemp Object File: ");
            $stringBuffer->append($aObject);
            $stringBuffer->append("\nTemp Object Config File: ");
            $stringBuffer->append(java::lang::Object::jstring($self->getObjectConfigFilePath()));
            $stringBuffer->append("\nTemp Template File: ");
            $stringBuffer->append($aTemplate);
            $stringBuffer->append("\nTemp Data File: ");
            $stringBuffer->append($aData);
            $stringBuffer->append("\nStore Name: ");
            $stringBuffer->append($aStoreName);
            $stringBuffer->append("\nObjectFile: ");
            $stringBuffer->append($self->getObjectFile());
            $stringBuffer->append("->TransformInfo");
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "TransformInfoInterface(HashMap)");
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
            $self->{logUtil}->putF($self->log(), $self, "override");
        }
}


sub log {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Name: ");
        $stringBuffer->append($self->{name});
        $stringBuffer->append("\nObject File: ");
        $stringBuffer->append($self->{objectFileName});
        $stringBuffer->append("\nObject Config File Path: ");
        $stringBuffer->append($self->getObjectConfigFile());
        $stringBuffer->append("\nTemplate File: ");
        $stringBuffer->append($self->{templateFileName});
        $stringBuffer->append("\nData File: ");
        $stringBuffer->append($self->{dataFileName});
        $stringBuffer->append("\nStore Name: ");
        $stringBuffer->append($self->{storeName});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE});
        $stringBuffer->append($self->getObjectFile());
        $stringBuffer->append("->TransformInfo");
        $stringBuffer->append("TransformInfoInterface(HashMap)");
        return java::lang::Object::jstring($stringBuffer);
}


sub setName {
    my ($self, $value) = @_;
        $self->{name} = $value;
}


sub setStoreName {
    my ($self, $value) = @_;
        $self->{storeName} = $value;
}


sub getStoreName {
    my ($self) = @_;
        return $self->{storeName};
}


sub setObject {
    my ($self, $anyType) = @_;
        $self->{anyType} = $anyType;
}


sub setObjectFile {
    my ($self, $value) = @_;
        $self->{objectFileName} = $value;
}


sub setTemplate {
    my ($self, $value) = @_;
        $self->{template} = $value;
}


sub setTemplateFile {
    my ($self, $value) = @_;
        $self->{templateFileName} = $value;
}


# throws Exception
sub setObjectConfigFileName {
    my ($self, $value) = @_;
        $self->{objectConfigFileName} = $value;
}


# throws Exception
sub setObjectConfigFile {
    my ($self, $value) = @_;
        $self->{objectConfigFileName} = $value;
        $self->setObjectConfigInterface(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory'))->getInstance()->getInstance_jsig_AbeClientInformationInterface_TransformInfoInterface_AbPath($self->{abeClientInformation}, $self, $self->getObjectConfigFilePath()));
}


# throws Exception
sub setObjectConfig {
    my ($self, $value) = @_;
        my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($value);
        $self->setObjectConfigInterface(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory'))->getInstance()->getInstance_jsig_AbeClientInformationInterface_TransformInfoInterface_Document($self->{abeClientInformation}, $self, $document));
}


sub setDataFile {
    my ($self, $value) = @_;
        $self->{dataFileName} = $value;
}


sub setData {
    my ($self, $value) = @_;
        $self->{data} = $value;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub getObject {
    my ($self) = @_;
        return $self->{anyType};
}


sub getObjectFile {
    my ($self) = @_;
        return $self->{objectFileName};
}


sub getTemplate {
    my ($self) = @_;
        return $self->{template};
}


sub getTemplateFile {
    my ($self) = @_;
        return $self->{templateFileName};
}


# throws Exception
sub getTemplateFilePath {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbFilePath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbFilePath'))->new($self->getTemplateFile());
}


# throws Exception
sub getObjectConfigFilePath {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbFilePath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbFilePath'))->new($self->getObjectConfigFile());
}


# throws Exception
sub getDataFilePath {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbFilePath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbFilePath'))->new($self->getDataFile());
}


sub getObjectConfigFile {
    my ($self) = @_;
        return $self->{objectConfigFileName};
}


sub getData {
    my ($self) = @_;
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        my $dataFileString = $self->getDataFile();
        if (!($stringValidationUtil->isEmpty($dataFileString))) {
            try {
                my $fileData = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::file::CryptFileReader'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::file::CryptFileReader'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::data::TransformInfoDataData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::data::TransformInfoDataData'))->getInstance()->{UNCRYPTED_EXTENSION}, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::data::TransformInfoDataData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::data::TransformInfoDataData'))->getInstance()->{ENCRYPTED_EXTENSION})->get($self->getDataFilePath());
                if (!($stringValidationUtil->isEmpty($self->{data}))) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                        $self->{logUtil}->putF("Data File overriding existing data: " . ($self->getDataFilePath() // 'null'), $self, "getData()");
                    }
                }
                $self->{data} = $fileData;
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                    $self->{logUtil}->put("Could Not Load Data from: " . ($self->getDataFile() // 'null'), $self, "getData()", $e);
                }
                } else { die $jexception; }
        }
        }
        try {
            if (!($stringValidationUtil->isEmpty($self->{data}))) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                    $self->{logUtil}->putF("Data: " . (($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($self->{data})) // 'null'), $self, "getData()");
                }
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append("Name: ");
                    $stringBuffer->append($self->{name});
                    $stringBuffer->append("\nEmpty Data For: ");
                    $stringBuffer->append($dataFileString);
                    $stringBuffer->append("\nPath: ");
                    $stringBuffer->append($self->getDataFilePath()->toFileSystemString());
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "getData()");
                    }
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Could Not Preview Data: " . ($self->{data} // 'null'), $self, "getData()", $e);
            }
            } else { die $jexception; }}
        return $self->{data};
}


# throws Exception
sub getDataDocument {
    my ($self) = @_;
        my $localData = $self->getData();
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        if ($stringValidationUtil->isEmpty($localData)) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->putF("No Data So Creating New Document", $self, "getDataDocument()");
            }
            return ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create();
        } else {
            my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($localData);
            return $document;
        }
}


sub getDataFile {
    my ($self) = @_;
        return $self->{dataFileName};
}


sub toHashMap {
    my ($self) = @_;
        my $transformInfoData = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance();
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put($transformInfoData->{NAME}, $self->{name});
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}, $self->{storeName});
        $hashMap->put($transformInfoData->{OBJECTFILENAME}, $self->{objectFileName});
        $hashMap->put($transformInfoData->{OBJECT}, $self->{anyType});
        $hashMap->put($transformInfoData->{OBJECTCONFIGFILENAME}, $self->getObjectConfigFile());
        $hashMap->put($transformInfoData->{OBJECTCONFIG}, ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::Encoder'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::Encoder'))->encode([unpack("C*", java::lang::Object::jstring($self->getObjectConfigInterface()))]));
        $hashMap->put($transformInfoData->{TEMPLATEFILENAME}, $self->{templateFileName});
        $hashMap->put($transformInfoData->{TEMPLATE}, $self->{template});
        $hashMap->put($transformInfoData->{DATAFILENAME}, $self->{dataFileName});
        $hashMap->put($transformInfoData->{DATA}, ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::Encoder'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::Encoder'))->encode([unpack("C*", $self->{data})]));
        my $calendar = 'java::util::Calendar'->getInstance();
        my $time = ("" . ("" . ($calendar->getTimeInMillis())));
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED}, $time);
        return $hashMap;
}


sub toVector {
    my ($self) = @_;
        my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $vector->add($self->{name});
        $vector->add($self->{storeName});
        $vector->add($self->{objectFileName});
        $vector->add($self->{anyType});
        $vector->add($self->getObjectConfigFile());
        $vector->add(($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::Encoder'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::Encoder'))->encode([unpack("C*", java::lang::Object::jstring($self->getObjectConfigInterface()))]));
        $vector->add($self->{templateFileName});
        $vector->add($self->{template});
        $vector->add($self->{dataFileName});
        $vector->add(($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::Encoder'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::Encoder'))->encode([unpack("C*", $self->{data})]));
        my $calendar = 'java::util::Calendar'->getInstance();
        my $time = ("" . ("" . ($calendar->getTimeInMillis())));
        $vector->add($time);
        $vector->add($time);
        return $vector;
}


sub getKey {
    my ($self) = @_;
        return $self->getName();
}


sub setChild {
    my ($self) = @_;
        $self->{isChild} = 1;
}


sub isChild {
    my ($self) = @_;
        return $self->{isChild};
}


sub getObjectConfigInterface {
    my ($self) = @_;
        return $self->{objectConfigInterface};
}


sub setObjectConfigInterface {
    my ($self, $objectConfigInterface) = @_;
        $self->{objectConfigInterface} = $objectConfigInterface;
}

use java::lang::Object ();
use java::util::Calendar ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
# lazy: use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::crypt::Encoder ();
# lazy: use org::allbinary::logic::control::crypt::file::CryptFileReader ();
# lazy: use org::allbinary::logic::io::OutputTypeData ();
# lazy: use org::allbinary::logic::io::path::AbFilePath ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory ();
# lazy: use org::allbinary::logic::visual::transform::info::data::TransformInfoDataData ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData ();
# lazy: use org::allbinary::logic::visual::transform::info::viewObject::TransformInfoObjectData ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoData ();

1;

