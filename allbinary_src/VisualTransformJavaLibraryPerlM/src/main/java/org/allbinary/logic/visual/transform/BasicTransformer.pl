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

package org::allbinary::logic::visual::transform::BasicTransformer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::transform::AbTransformer';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{streamUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance();
    $self->{abeClientInformation} = undef unless exists $self->{abeClientInformation};
}


sub new {
    my ($class, $abeClientInformation, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{abeClientInformation} = $abeClientInformation;
        $self->setTemplateAsInputStream();
    return $self;
}


# throws Exception
sub setEncryptedTemplateFileAsInputStream {
    my ($self, $file) = @_;
    return $self->SUPER::setEncryptedTemplateFileAsInputStream(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::io::file::AbFile'))) && __PACKAGE__->can('SUPER::setEncryptedTemplateFileAsInputStream');
        my $outputStream = undef;
        my $inputStream = undef;
        try {
            $outputStream = 'java::io::ByteArrayOutputStream'->new();
            $inputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileInputStream'))->createFromAbFile($file);
            $outputStream = $self->{streamUtil}->get($inputStream, $outputStream, [(0) x (16384)]);
            my $abCrypt = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::jcehelper::AbCrypt'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::jcehelper::AbCrypt'))->new(($org::allbinary::logic::control::crypt::jcehelper::KeySpecFactory::DESEDE // java::lang::Object::jstatic('org::allbinary::logic::control::crypt::jcehelper::KeySpecFactory', 'DESEDE')), ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::AbKeys'} // java::lang::Object::jload('org::allbinary::logic::system::security::AbKeys'))->getInstance()->getKey($self->{abeClientInformation}, $file->getAbsolutePath()));
            my $decrypted = $abCrypt->decrypt($outputStream->toByteArray());
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                $self->{logUtil}->putF("Decrypted Template: \n" . pack("C*", @{$decrypted}), $self, "setEncryptedTemplateFileAsInputStream(file)");
            }
            $self->setInputStream('java::io::ByteArrayInputStream'->new($decrypted));
            $self->setURIResolver(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::BasicUriResolver'} // java::lang::Object::jload('org::allbinary::data::tree::dom::BasicUriResolver'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'))->getInstance()->{ENCRYPTED_EXTENSION}));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Failed to get Encrypted File: ");
                $stringBuffer->append($file->getPath());
                $stringBuffer->append(" \nName:");
                $stringBuffer->append($file->getName());
                $self->{logUtil}->put(java::lang::Object::jstring($stringBuffer), $self, "setEncryptedTemplateFileAsInputStream()", $e);
            }
            die $e;
            } else { die $jexception; }} finally {
            $self->{streamUtil}->close($outputStream);
            $self->{streamUtil}->close($inputStream);
        }
}


# throws Exception
sub setEncryptedTemplateAsInputStream {
    my ($self) = @_;
    return $self->SUPER::setEncryptedTemplateAsInputStream(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setEncryptedTemplateAsInputStream');
        my $outputStream = undef;
        my $inputStream = undef;
        try {
            $outputStream = 'java::io::ByteArrayOutputStream'->new();
            $inputStream = 'java::io::ByteArrayInputStream'->new([unpack("C*", $self->getTransformInfoInterface()->getTemplate())]);
            $outputStream = $self->{streamUtil}->get($inputStream, $outputStream, [(0) x (16384)]);
            my $abCrypt = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::jcehelper::AbCrypt'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::jcehelper::AbCrypt'))->new(($org::allbinary::logic::control::crypt::jcehelper::KeySpecFactory::DESEDE // java::lang::Object::jstatic('org::allbinary::logic::control::crypt::jcehelper::KeySpecFactory', 'DESEDE')), ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::AbKeys'} // java::lang::Object::jload('org::allbinary::logic::system::security::AbKeys'))->getInstance()->getKey($self->{abeClientInformation}, $self->getTransformInfoInterface()->getName()));
            my $decrypted = $abCrypt->decrypt($outputStream->toByteArray());
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                $self->{logUtil}->putF("Decrypted Template: \n" . (java::lang::Object::jstring($decrypted) // 'null'), $self, "setEncryptedTemplateAsInputStream()");
            }
            $self->setInputStream('java::io::ByteArrayInputStream'->new($decrypted));
            $self->setURIResolver(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::BasicUriResolver'} // java::lang::Object::jload('org::allbinary::data::tree::dom::BasicUriResolver'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'))->getInstance()->{ENCRYPTED_EXTENSION}));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                $self->{logUtil}->put("Failed to set with template: " . ($self->getTransformInfoInterface()->getTemplateFilePath() // 'null'), $self, "setEncryptedTemplateFileAsInputStream()", $e);
            }
            die $e;
            } else { die $jexception; }} finally {
            $self->{streamUtil}->close($outputStream);
            $self->{streamUtil}->close($inputStream);
        }
}


# throws Exception
sub setTemplateAsInputStream {
    my ($self) = @_;
    return $self->SUPER::setTemplateAsInputStream(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setTemplateAsInputStream');
        my $inputStream = undef;
        my $outputStream = undef;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                $self->{logUtil}->putF($self->getTransformInfoInterface()->log(), $self, "setTemplateAsInputStream()");
            }
            my $transformInfoTemplateData = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'))->getInstance();
            my $pathUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::PathUtil'} // java::lang::Object::jload('org::allbinary::logic::io::path::PathUtil'))->getInstance();
            if (defined($self->getTransformInfoInterface()->getTemplateFilePath())) {
                my $extension = $pathUtil->getExtensionWithAbPath($self->getTransformInfoInterface()->getTemplateFilePath());
                my $filePath = $pathUtil->getWithoutExtensionWithAbPath($self->getTransformInfoInterface()->getTemplateFilePath());
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                    $self->{logUtil}->putF($self->getTransformInfoInterface()->log(), $self, "setTemplateAsInputStream()");
                }
                if (($extension cmp $transformInfoTemplateData->{UNCRYPTED_EXTENSION}) == 0) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append($filePath);
                    $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP});
                    $stringBuffer->append($transformInfoTemplateData->{ENCRYPTED_EXTENSION});
                    my $encFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile(java::lang::Object::jstring($stringBuffer));
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                        $self->{logUtil}->putF($self->getTransformInfoInterface()->log(), $self, "setTemplateAsInputStream()");
                    }
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                        $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                        $stringBuffer->append("Encrypted Template File isFile=");
                        $stringBuffer->appendboolean($encFile->isFile());
                        $stringBuffer->append("\nEncTemplateFilePath: ");
                        $stringBuffer->append($encFile->getPath());
                        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "setTemplateAsInputStream()");
                    }
                    if ($encFile->isFile()) {
                        $self->setEncryptedTemplateFileAsInputStream($encFile);
                        return;
                    } else {
                        my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($self->getTransformInfoInterface()->getTemplateFilePath());
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                            $self->{logUtil}->putF($self->getTransformInfoInterface()->log(), $self, "setTemplateAsInputStream()");
                        }
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                            $self->{logUtil}->putF("Template File isFile=" . ($file->isFile() ? "true" : "false"), $self, "setTemplateAsInputStream()");
                        }
                        if ($file->isFile()) {
                            $inputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileInputStream'))->createFromAbFile($file);
                            $outputStream = 'java::io::ByteArrayOutputStream'->new();
                            $outputStream = $self->{streamUtil}->get($inputStream, $outputStream, [(0) x (16384)]);
                            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                                $self->{logUtil}->putF("Template: " . (java::lang::Object::jstring($outputStream) // 'null'), $self, "getTemplateAsInputStream()");
                            }
                            $self->setInputStream('java::io::ByteArrayInputStream'->new($outputStream->toByteArray()));
                            $self->setURIResolver(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::BasicUriResolver'} // java::lang::Object::jload('org::allbinary::data::tree::dom::BasicUriResolver'))->new($transformInfoTemplateData->{UNCRYPTED_EXTENSION}));
                            return;
                        }
                    }
                } elsif (($extension cmp $transformInfoTemplateData->{ENCRYPTED_EXTENSION}) == 0) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append($filePath);
                    $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP});
                    $stringBuffer->append($transformInfoTemplateData->{ENCRYPTED_EXTENSION});
                    my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile(java::lang::Object::jstring($stringBuffer));
                    if ($file->isFile()) {
                        $self->setEncryptedTemplateFileAsInputStream($file);
                    }
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', "View Template File Type Is Not Recognized: " . ($self->getTransformInfoInterface()->getTemplateFilePath() // 'null'));
                }
            } else {
                $self->setEncryptedTemplateAsInputStream();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                $self->{logUtil}->put("Failed to get Template Data", $self, "setTemplateAsInputStream()", $e);
            }
            die $e;
            } else { die $jexception; }} finally {
            $self->{streamUtil}->close($outputStream);
            $self->{streamUtil}->close($inputStream);
        }
        die java::lang::Throwable::jnew('java::lang::Exception', "Error setTemplateAsInputStream()");
}

use java::lang::Object ();
use java::io::ByteArrayInputStream ();
use java::io::ByteArrayOutputStream ();
use java::io::InputStream ();
# use javax::xml::transform::URIResolver ();
# lazy: use org::allbinary::data::tree::dom::BasicUriResolver ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::crypt::jcehelper::AbCrypt ();
use org::allbinary::logic::control::crypt::jcehelper::KeySpecFactory ();
# lazy: use org::allbinary::logic::io::AbFileInputStream ();
# lazy: use org::allbinary::logic::io::StreamUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::io::path::PathUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::AbKeys ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::visual::transform::AbTransformer ();

1;

