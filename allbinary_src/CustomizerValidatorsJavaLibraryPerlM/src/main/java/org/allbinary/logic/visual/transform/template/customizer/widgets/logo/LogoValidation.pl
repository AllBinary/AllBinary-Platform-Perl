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

package org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoValidation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::control::validate::Validation','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{logoFileItem} = undef unless exists $self->{logoFileItem};
    $self->{logoAbPath} = undef unless exists $self->{logoAbPath};
    $self->{logoFile} = undef unless exists $self->{logoFile};
    $self->{isFile} = 0 unless exists $self->{isFile};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of LogoValidation takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Node'));
    return _new1_2($class, @arguments);
}


sub _new0 {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'isFile'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{isFile} = 0;
        $self->{logoAbPath} = undef;
        $self->{logoFile} = undef;
    return $self;
}


sub _new1_1 {
    my ($class, $node) = @_;
    @{$java::lang::Object::jpre{$class}}{'isFile'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{isFile} = 0;
        $self->{logoAbPath} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'))->getInstance()->{IMAGEPATH}, $node->getChildNodes())->getNodeValue(), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        $self->{logoFile} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'))->getInstance()->{IMAGEFILENAME}, $node->getChildNodes())->getNodeValue();
    return $self;
}


sub _new1_2 {
    my ($class, $hashMap) = @_;
    @{$java::lang::Object::jpre{$class}}{'isFile'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{isFile} = 1;
        $self->getFormData($hashMap);
    return $self;
}


# throws Exception
sub getFormData {
    my ($self, $hashMap) = @_;
    return $self->SUPER::getFormData(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getFormData');
        $self->{logoFileItem} = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'))->getInstance()->{IMAGE});
        $self->{logoAbPath} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($hashMap->get(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'))->getInstance()->{IMAGEPATH}), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        if (defined($self->{logoFileItem})) {
            $self->{logoFile} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::HttpRequestUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::HttpRequestUtil'))->getInstance()->generateFileName($self->{logoFileItem}->getName());
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("HashMap: ");
            $stringBuffer->append(java::lang::Object::jstring($hashMap));
            $stringBuffer->append("\nLogoFileName: ");
            $stringBuffer->append($self->{logoFile});
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "getFormData()");
        }
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        try {
            my $valid = 1;
            my $fileData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileData'))->getInstance();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("LogoValidation", $self, $self->{commonStrings}->{IS_VALID});
            }
            if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isValidRequired(java::lang::Object::jstring($self->{logoAbPath}), 0, 512))) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("logoPath is invalid: " . (java::lang::Object::jstring($self->{logoAbPath}) // 'null'), $self, $self->{commonStrings}->{IS_VALID});
                }
                return 0;
            }
            if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isValidRequired($self->{logoFile}, $fileData->{MINLEN}, $fileData->{MAXLEN}))) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("logoFile is invalid: " . ($self->{logoFile} // 'null'), $self, $self->{commonStrings}->{IS_VALID});
                }
                return 0;
            }
            if ($self->{isFile}) {
                if (!defined($self->{logoFileItem})) {
                    return 0;
                }
                if ($self->{logoFileItem}->getSize() > $fileData->{MAXIMAGEFILESIZE} || $self->{logoFileItem}->getSize() < $fileData->{MINIMAGEFILESIZE}) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                        $self->{logUtil}->putF("Image File Is Not The Right Size. " . $fileData->{MINIMAGEFILESIZE} . "< > " . $fileData->{MAXIMAGEFILESIZE}, $self, $self->{commonStrings}->{IS_VALID});
                    }
                    return 0;
                }
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Logo Validation: " . ($valid ? "true" : "false"), $self, $self->{commonStrings}->{IS_VALID});
            }
            return $valid;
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
    return $self->SUPER::validationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validationInfo');
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Logo is not valid.");
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put("Failed to generate validation error info", $self, "validationInfo()", $e);
            }
            return "Error Validating Form";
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


sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'))->getInstance()->{IMAGE}, $stringUtil->{EMPTY_STRING});
        if (defined($self->{logoFile})) {
            $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'))->getInstance()->{IMAGEPATH}, java::lang::Object::jstring($self->{logoAbPath}));
            $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'))->getInstance()->{IMAGEFILENAME}, $self->{logoFile});
        } else {
            $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'))->getInstance()->{IMAGEPATH}, undef);
            $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'))->getInstance()->{IMAGEFILENAME}, $self->{logoFile});
        }
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        my $hashMap = $self->toHashMap();
        return ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData'))->getInstance()->{NAME}, $hashMap);
}


# throws Exception
sub processLogoFile {
    my ($self) = @_;
    return $self->SUPER::processLogoFile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processLogoFile');
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Processing logoFile: ");
            $stringBuffer->append(java::lang::Object::jstring($self->{logoAbPath}));
            $stringBuffer->append($self->{logoFile});
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "processLogoFile()");
        }
        ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoImageFileUtil'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoImageFileUtil'))->new($self->{logoAbPath}, $self->{logoFile})->saveFiles($self->{logoFileItem});
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::http::request::HttpRequestUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::validate::Validation ();
# lazy: use org::allbinary::logic::io::file::FileData ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::apache::commons::fileupload::FileItem ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData ();
# lazy: use org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoImageFileUtil ();

1;

