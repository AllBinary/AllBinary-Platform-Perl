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

package views::admin::inventory::InventoryUploadMediaUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{mediaUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaUtil'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaUtil'))->getInstance();
    $self->{LARGEWIDTH} = 1024;
    $self->{LARGEHEIGHT} = 1024;
    $self->{MEDIUMWIDTH} = 256;
    $self->{MEDIUMHEIGHT} = 256;
    $self->{SMALLWIDTH} = 128;
    $self->{SMALLHEIGHT} = 128;
    $self->{SMALL} = "Small";
    $self->{MEDIUM} = "Medium";
    $self->{LARGE} = "Large";
    $self->{storeFrontInterface} = undef unless exists $self->{storeFrontInterface};
    $self->{itemInterface} = undef unless exists $self->{itemInterface};
}


sub new {
    my ($class, $storeFrontInterface, $itemInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{storeFrontInterface} = $storeFrontInterface;
        $self->{itemInterface} = $itemInterface;
    return $self;
}


# throws Exception
sub saveFiles {
    my ($self, $byteArray, $fileName, $mediaData) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
            $self->{logUtil}->putF("Start FileName: " . ($fileName // 'null'), $self, "saveFiles()");
        }
        if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($fileName)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Image File Name Was Null");
        }
        my $fileUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileUtil'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath());
        $stringBuffer->append($self->{storeFrontInterface}->getCurrentHostNamePath());
        $stringBuffer->append($self->{itemInterface}->getCategory());
        my $fullPath = java::lang::Object::jstring($stringBuffer);
        my $imageDirectoryFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($fullPath);
        if (!($imageDirectoryFile->isDirectory())) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Unable to save file to non existant directory");
        }
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append($fullPath);
        $stringBuffer->append($fileName);
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP});
        $stringBuffer->append($mediaData->getName());
        my $originalImageFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile(java::lang::Object::jstring($stringBuffer));
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
            $self->{logUtil}->putF("Saving Original Image: " . ($originalImageFile // 'null'), $self, "saveFiles()");
        }
        $originalImageFile->createNewFile();
        $fileUtil->write('java::io::ByteArrayInputStream'->new($byteArray), $originalImageFile);
        my $uploadMedia = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton'))->getInstance();
        my $isMediaSupported = $uploadMedia->isWriterSupported($mediaData->getName()) || $uploadMedia->isReaderSupported($mediaData->getName());
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $stringBuffer->append("Is Image Type: ");
            $stringBuffer->append($mediaData->getName());
            $stringBuffer->append(" supported: ");
            $stringBuffer->appendboolean($isMediaSupported);
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "saveFiles()");
        }
        my $defaultMediaData = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->getDefault();
        $self->setFileNames($fileName);
        if ($isMediaSupported) {
            my $isMediaResizable = $uploadMedia->isWriterMedia($mediaData->getName(), ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaTypeData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaTypeData'))->getInstance()->{RESIZABLE_MEDIA});
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append("Is ");
                $stringBuffer->append(java::lang::Object::jstring($mediaData));
                $stringBuffer->append(" Image Resize Supported:");
                $stringBuffer->appendboolean($uploadMedia->isSupported($mediaData->getName()));
                $stringBuffer->append(" WriterMedia: ");
                $stringBuffer->appendboolean($isMediaResizable);
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "saveFiles()");
            }
            if ($isMediaResizable) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
                    $self->{logUtil}->putF("Saving Small Image: " . ($self->{itemInterface}->getSmallImage() // 'null'), $self, "saveFiles()");
                }
                $self->{mediaUtil}->saveImageFile($originalImageFile, $self->{itemInterface}->getSmallImage(), $fullPath, $mediaData, $self->{SMALLWIDTH}, $self->{SMALLHEIGHT});
                $self->{mediaUtil}->saveImageFile($originalImageFile, $self->{itemInterface}->getMediumImage(), $fullPath, $mediaData, $self->{MEDIUMWIDTH}, $self->{MEDIUMHEIGHT});
                $self->{mediaUtil}->saveImageFile($originalImageFile, $self->{itemInterface}->getLargeImage(), $fullPath, $mediaData, $self->{LARGEWIDTH}, $self->{LARGEHEIGHT});
            } else {
                my $isConvertable = $mediaData->isConvertableTo($defaultMediaData);
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
                    $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                    $stringBuffer->append("Converting: ");
                    $stringBuffer->append($defaultMediaData->getName());
                    $stringBuffer->append(" into ");
                    $stringBuffer->append($mediaData->getName());
                    $stringBuffer->append(" if Convertable is it: ");
                    $stringBuffer->appendboolean($isConvertable);
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "saveFiles()");
                }
                if ($isConvertable) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
                        $self->{logUtil}->putF("Saving Small Image: " . ($self->{itemInterface}->getSmallImage() // 'null'), $self, "saveFiles()");
                    }
                    $self->{mediaUtil}->saveImageFile($originalImageFile, $self->{itemInterface}->getSmallImage(), $fullPath, $defaultMediaData, $self->{SMALLWIDTH}, $self->{SMALLHEIGHT});
                    $self->{mediaUtil}->saveImageFile($originalImageFile, $self->{itemInterface}->getMediumImage(), $fullPath, $defaultMediaData, $self->{MEDIUMWIDTH}, $self->{MEDIUMHEIGHT});
                    $self->{mediaUtil}->saveImageFile($originalImageFile, $self->{itemInterface}->getLargeImage(), $fullPath, $defaultMediaData, $self->{LARGEWIDTH}, $self->{LARGEHEIGHT});
                } else {
                    my $smallImageFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($self->{itemInterface}->getSmallImage());
                    $smallImageFile->createNewFile();
                    $fileUtil->write('java::io::ByteArrayInputStream'->new($byteArray), $smallImageFile);
                    my $mediumImageFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($self->{itemInterface}->getMediumImage());
                    $smallImageFile->createNewFile();
                    $fileUtil->write('java::io::ByteArrayInputStream'->new($byteArray), $mediumImageFile);
                    my $largeImageFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($self->{itemInterface}->getSmallImage());
                    $largeImageFile->createNewFile();
                    $fileUtil->write('java::io::ByteArrayInputStream'->new($byteArray), $largeImageFile);
                }
            }
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->putF($commonStrings->{END}, $self, "saveFiles()");
        }
        return $self->{itemInterface};
}


sub setFileNames {
    my ($self, $fileName) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{itemInterface}->getId());
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->getDefault()->getName());
        my $END = java::lang::Object::jstring($stringBuffer);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append($fileName);
        $stringBuffer->append($self->{SMALL});
        $stringBuffer->append($END);
        my $newImageFileName = java::lang::Object::jstring($stringBuffer);
        $self->{itemInterface}->setSmallImage($newImageFileName);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append($fileName);
        $stringBuffer->append($self->{MEDIUM});
        $stringBuffer->append($END);
        $newImageFileName = java::lang::Object::jstring($stringBuffer);
        $self->{itemInterface}->setMediumImage($newImageFileName);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append($fileName);
        $stringBuffer->append($self->{LARGE});
        $stringBuffer->append($END);
        $newImageFileName = java::lang::Object::jstring($stringBuffer);
        $self->{itemInterface}->setLargeImage($newImageFileName);
}

use java::lang::Object ();
use java::io::ByteArrayInputStream ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::ItemInterface ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::FileUtil ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::visual::media::MediaData ();
# lazy: use org::allbinary::logic::visual::media::MediaTypeData ();
# lazy: use org::allbinary::logic::visual::media::MediaUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

