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

package views::admin::inventory::download::AddFileValidationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::admin::inventory::download::DownloadableInventoryItemView','org::allbinary::logic::control::validate::ValidationComponentInterface';

our $ADDPRODUCT = "Finish";
our $ADDANOTHERDOWNLOADABLE = "Add Another";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{basicItemData} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance();
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub isValid_j0 {
    my ($self) = @_;
        try {
            my $command = $self->getRequestHashMap()->get(($org::allbinary::globals::GLOBALS2::ADMINCOMMAND // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'ADMINCOMMAND')));
            if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($command) || (($command cmp $views::admin::inventory::download::AddFileValidationView::ADDPRODUCT) != 0 && ($command cmp $ADDANOTHERDOWNLOADABLE) != 0)) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("Invalid AdminCommand=" . ($command // 'null'), $self, $self->{commonStrings}->{IS_VALID});
                }
                return 0;
            }
            try {
                my $inventoryEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'))->getInstance()->getInventoryEntityInstance();
                $self->{itemInterface} = $inventoryEntity->getItem($self->{id});
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('org::allbinary::business::user::commerce::money::MoneyException')) { my $e = $jexception;
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->put("Existing Item With MoneyException", $self, $self->{commonStrings}->{IS_VALID}, $e);
                }
                } else { die $jexception; }
        }
            if (!defined($self->{itemInterface})) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("Item Does Not Exist", $self, $self->{commonStrings}->{IS_VALID});
                }
                return 0;
            }
            if (java::lang::Object::jsame(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemValidation'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemValidation'))->new($self->{itemInterface})->isValid(), 0)
            ) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("BasicItem is not valid", $self, $self->{commonStrings}->{IS_VALID});
                }
                return 0;
            }
            my $storeFrontInterface = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($self->getWeblisketSession()->getStoreName());
            my $fullCategory = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath())->append($storeFrontInterface->getCurrentHostNamePath())->append($self->{itemInterface}->getCategory()));
            my $categoryFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($fullCategory);
            if (!($categoryFile->isDirectory())) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("Category Does Not Exist: " . ($fullCategory // 'null'), $self, $self->{commonStrings}->{IS_VALID});
                }
                return 0;
            }
            my $downloadableFileObject = $self->getRequestHashMap()->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'FILE')));
            if (($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->getInstance()->isValid($downloadableFileObject)) {
                my $fileItem = $downloadableFileObject;
                my $fileName = $fileItem->getName();
                my $size = $fileItem->getSize();
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->log($fileItem);
                if (java::lang::Object::jsame($self->isValid($fileName, $size), 0)
            ) {
                    return 0;
                } else {
                    $self->processFile($fileItem);
                    $self->getRequestHashMap()->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::SIZE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'SIZE')), ("" . ($size)));
                }
            } else {
                $self->getRequestHashMap()->remove(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'FILE')));
            }
            my $licenseFileObject = $self->getRequestHashMap()->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::LICENSE_FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'LICENSE_FILE')));
            if (($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->getInstance()->isValid($licenseFileObject)) {
                my $fileItem = $licenseFileObject;
                my $fileName = $fileItem->getName();
                my $size = $fileItem->getSize();
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->log($fileItem);
                if (java::lang::Object::jsame($self->isValid($fileName, $size), 0)
            ) {
                } else {
                    $self->processFile($fileItem);
                }
            } else {
                $self->getRequestHashMap()->remove(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::LICENSE_FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'LICENSE_FILE')));
            }
            my $extraFilesObject = $self->getRequestHashMap()->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::EXTRA_FILES // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'EXTRA_FILES')));
            if (($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->getInstance()->isValid($extraFilesObject)) {
                my $fileItem = $extraFilesObject;
                my $fileName = $fileItem->getName();
                my $size = $fileItem->getSize();
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->log($fileItem);
                if (java::lang::Object::jsame($self->isValid($fileName, $size), 0)
            ) {
                } else {
                    $self->processFile($fileItem);
                    $self->unzip($fileItem);
                }
            } else {
                $self->getRequestHashMap()->remove(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::EXTRA_FILES // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'EXTRA_FILES')));
            }
            my $hashMap = $self->getRequestHashMap();
            $hashMap->put($self->{basicItemData}->{ID}, $self->{itemInterface}->getId());
            my $licenseObject = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::LICENSE_FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'LICENSE_FILE')));
            if (defined($licenseObject)) {
                $hashMap->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::LICENSE_FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'LICENSE_FILE')), ($licenseObject)->getName());
            } else {
                $hashMap->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::LICENSE_FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'LICENSE_FILE')), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
            }
            my $fileObject = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'FILE')));
            if (defined($fileObject)) {
                $hashMap->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'FILE')), ($fileObject)->getName());
            } else {
                $hashMap->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'FILE')), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
            }
            $self->{downloadableItem} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem'))->new($hashMap);
            my $downloadableItemValidation = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemValidation'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemValidation'))->new($self->{downloadableItem});
            if (java::lang::Object::jsame($downloadableItemValidation->isValid(), 0)
            ) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("DownloadableItem is not valid", $self, $self->{commonStrings}->{IS_VALID});
                }
                return 0;
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Exception in validation", $self, $self->{commonStrings}->{IS_VALID}, $e);
            }
            return 0;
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


sub validationInfo_j0 {
    my ($self) = @_;
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            my $command = $self->getRequestHashMap()->get(($org::allbinary::globals::GLOBALS2::ADMINCOMMAND // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'ADMINCOMMAND')));
            if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($command) || (($command cmp $views::admin::inventory::download::AddFileValidationView::ADDPRODUCT) != 0 && ($command cmp $ADDANOTHERDOWNLOADABLE) != 0)) {
                return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            }
            if (!defined($self->{itemInterface})) {
                my $ITEM_NOT_FOUND = "Item Does Not Exist";
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF($ITEM_NOT_FOUND, $self, "validationInfo()");
                }
                return $ITEM_NOT_FOUND;
            }
            my $basicItemValidation = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemValidation'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemValidation'))->new($self->{itemInterface});
            if (java::lang::Object::jsame($basicItemValidation->isValid(), 0)
            ) {
                $stringBuffer->append($basicItemValidation->validationInfo());
                $stringBuffer->append("<br/>");
            }
            my $storeFrontInterface = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($self->getWeblisketSession()->getStoreName());
            my $fullCategory = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath())->append($storeFrontInterface->getCurrentHostNamePath())->append($self->{itemInterface}->getCategory()));
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Category: " . ($fullCategory // 'null'), $self, "validationInfo()");
            }
            my $categoryFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($fullCategory);
            if (!($categoryFile->isDirectory())) {
                $stringBuffer->append("Category ");
                $stringBuffer->append($self->{itemInterface}->getCategory());
                $stringBuffer->append(" does not exist.");
                $stringBuffer->append("<br />");
            }
            my $downloadableFileObject = $self->getRequestHashMap()->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'FILE')));
            if (($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->getInstance()->isValid($downloadableFileObject)) {
                my $fileItem = $downloadableFileObject;
                my $fileName = $fileItem->getName();
                my $size = $fileItem->getSize();
                $self->validationInfo($stringBuffer, $fileName, $size);
            } else {
                $stringBuffer->append("Download File Missing");
                $stringBuffer->append("<br/>");
            }
            my $licenseFileObject = $self->getRequestHashMap()->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::LICENSE_FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'LICENSE_FILE')));
            if (($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->getInstance()->isValid($licenseFileObject)) {
                my $fileItem = $licenseFileObject;
                my $fileName = $fileItem->getName();
                my $size = $fileItem->getSize();
                $self->validationInfo($stringBuffer, $fileName, $size);
            } else {
            }
            my $extraFilesObject = $self->getRequestHashMap()->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::EXTRA_FILES // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'EXTRA_FILES')));
            if (($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->getInstance()->isValid($extraFilesObject)) {
                my $fileItem = $extraFilesObject;
                my $fileName = $fileItem->getName();
                my $size = $fileItem->getSize();
                $self->validationInfo($stringBuffer, $fileName, $size);
            } else {
            }
            if (defined($self->{downloadableItem})) {
                my $downloadableItemValidation = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemValidation'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemValidation'))->new($self->{downloadableItem});
                if (java::lang::Object::jsame($downloadableItemValidation->isValid(), 0)
            ) {
                    my $log = $downloadableItemValidation->validationInfo();
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                        $self->{logUtil}->putF($log, $self, $self->{commonStrings}->{IS_VALID});
                    }
                    $stringBuffer->append($log);
                    $stringBuffer->append("<br/>");
                }
            }
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Failed to generate validation error info", $self, "validationInfo()", $e);
            }
            return "Error Getting Validation Info";
            } else { die $jexception; }}
}


# throws Exception
sub isValid_j2 {
    my ($self, $fileName, $size) = @_;
        my $fileData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileData'))->getInstance();
        if ($size > $fileData->{MINDOWNLOADABLEFILESIZE}) {
            if ($size < $fileData->{MAXDOWNLOADABLEFILESIZE}) {
                if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isValidRequired($fileName, $fileData->{MINLEN}, $fileData->{MAXLEN}))) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                        $stringBuffer->append("File name is not valid: ");
                        $stringBuffer->append($fileName);
                        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{IS_VALID});
                    }
                    return 0;
                } else {
                }
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append("File Size To Large: ");
                    $stringBuffer->appendlong($size);
                    $stringBuffer->append(">");
                    $stringBuffer->appendint($fileData->{MAXDOWNLOADABLEFILESIZE});
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{IS_VALID});
                }
                return 0;
            }
        } else {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("File Size To Small: ");
                $stringBuffer->appendlong($size);
                $stringBuffer->append(">");
                $stringBuffer->appendint($fileData->{MINDOWNLOADABLEFILESIZE});
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{IS_VALID});
            }
            return 0;
        }
        return 1;
}

sub isValid {
    my ($invocant, @arguments) = @_;
    return isValid_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return isValid_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::isValid(@arguments) if __PACKAGE__->can('SUPER::isValid');
    die "No method isValid takes " . scalar(@arguments) . " arguments";
}


sub validationInfo_j3 {
    my ($self, $stringBuffer, $fileName, $size) = @_;
        my $fileData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileData'))->getInstance();
        if ($size > $fileData->{MINDOWNLOADABLEFILESIZE}) {
            if ($size < $fileData->{MAXDOWNLOADABLEFILESIZE}) {
                if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isValidRequired($fileName, $fileData->{MINLEN}, $fileData->{MAXLEN}))) {
                    $stringBuffer->append("File Name must be more than ");
                    $stringBuffer->appendint($fileData->{MINLEN});
                    $stringBuffer->append(" and less than ");
                    $stringBuffer->appendint($fileData->{MAXLEN});
                    $stringBuffer->append(" characters in length: ");
                    $stringBuffer->append($fileName);
                    $stringBuffer->append("<br/>");
                } else {
                }
            } else {
                $stringBuffer->append("File Is Not The Right Size. ");
                $stringBuffer->appendint($fileData->{MINDOWNLOADABLEFILESIZE});
                $stringBuffer->append("< >");
                $stringBuffer->appendint($fileData->{MAXDOWNLOADABLEFILESIZE});
                $stringBuffer->append("<br/>");
            }
        }
}

sub validationInfo {
    my ($invocant, @arguments) = @_;
    return validationInfo_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return validationInfo_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::validationInfo(@arguments) if __PACKAGE__->can('SUPER::validationInfo');
    die "No method validationInfo takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub getTransformInfoInterface {
    my ($self) = @_;
    return $self->SUPER::getTransformInfoInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransformInfoInterface');
        return $self->SUPER::getTransformInfoInterface();
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemValidation ();
use org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemValidation ();
# lazy: use org::allbinary::business::user::commerce::money::MoneyException ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory ();
use org::allbinary::globals::GLOBALS2 ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::validate::ValidationComponentInterface ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::FileData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::apache::commons::fileupload::FileItem ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use views::admin::inventory::download::DownloadableInventoryItemView ();

1;

