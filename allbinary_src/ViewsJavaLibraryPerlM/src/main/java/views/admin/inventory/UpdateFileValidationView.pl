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

package views::admin::inventory::UpdateFileValidationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::admin::inventory::InventoryItemView','org::allbinary::logic::control::validate::ValidationComponentInterface';

tie our $UPDATEPRODUCT, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{UPDATE} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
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
            if (!defined($command) || ($command cmp $views::admin::inventory::UpdateFileValidationView::UPDATEPRODUCT) != 0) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("Invalid AdminCommand=" . ($command // 'null'), $self, $self->{commonStrings}->{IS_VALID});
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
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath());
            $stringBuffer->append($storeFrontInterface->getCurrentHostNamePath());
            $stringBuffer->append($self->{itemInterface}->getCategory());
            my $fullCategory = java::lang::Object::jstring($stringBuffer);
            my $categoryFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($fullCategory);
            if (!($categoryFile->isDirectory())) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("Category Does Not Exist: " . ($fullCategory // 'null'), $self, $self->{commonStrings}->{IS_VALID});
                }
                return 0;
            }
            my $inventoryEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'))->getInstance()->getInventoryEntityInstance();
            if (!defined($inventoryEntity->getItem($self->{itemInterface}->getId()))) {
                return 0;
            }
            my $anyType = $self->getRequestHashMap()->get($self->{basicItemData}->{IMAGE});
            if (($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->getInstance()->isValid($anyType)) {
                my $fileItem = $anyType;
                my $size = $fileItem->getSize();
                my $fileName = $fileItem->getName();
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->log($fileItem);
                if (java::lang::Object::jsame($self->isValid($fileName, $size), 0)
            ) {
                    return 0;
                }
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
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


# throws Exception
sub validationInfo_j0 {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $command = $self->getRequestHashMap()->get(($org::allbinary::globals::GLOBALS2::ADMINCOMMAND // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'ADMINCOMMAND')));
        if (!defined($command) || ($command cmp $views::admin::inventory::UpdateFileValidationView::UPDATEPRODUCT) != 0) {
            return ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE};
        }
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemValidation'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemValidation'))->new($self->{itemInterface})->validationInfo());
        my $storeFrontInterface = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($self->getWeblisketSession()->getStoreName());
        my $fullCategory = ($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath() . ($storeFrontInterface->getCurrentHostNamePath() // 'null') . ($self->{itemInterface}->getCategory() // 'null');
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Category: " . ($fullCategory // 'null'), $self, "validationInfo()");
        }
        try {
            if (!defined(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'))->getInstance()->getInventoryEntityInstance()->getItem($self->{itemInterface}->getId()))) {
                $stringBuffer->append("Item does not exist.<br>");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::business::user::commerce::money::MoneyException')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Existing Item With MoneyException", $self, "validationInfo()");
            }
            } else { die $jexception; }}
        my $anyType = $self->getRequestHashMap()->get($self->{basicItemData}->{IMAGE});
        if (($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->getInstance()->isValid($anyType)) {
            my $fileItem = $anyType;
            my $size = $fileItem->getSize();
            my $fileName = $fileItem->getName();
            my $fileItemFieldName = $fileItem->getFieldName();
            $self->validationInfo($stringBuffer, $fileName, $fileItemFieldName, $size);
        }
        return java::lang::Object::jstring($stringBuffer);
}


# throws Exception
sub isValid_j2 {
    my ($self, $fileName, $size) = @_;
        my $fileData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileData'))->getInstance();
        if ($size > $fileData->{MINIMAGEFILESIZE}) {
            if ($size < $fileData->{MAXIMAGEFILESIZE}) {
                if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isValidRequired($fileName, $fileData->{MINLEN}, $fileData->{MAXLEN}))) {
                    return 0;
                }
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append("File Size To Large: ");
                    $stringBuffer->appendlong($size);
                    $stringBuffer->append(">");
                    $stringBuffer->appendint($fileData->{MAXIMAGEFILESIZE});
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{IS_VALID});
                }
                return 0;
            }
            $self->processImageFiles();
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


sub validationInfo_j4 {
    my ($self, $stringBuffer, $fileName, $fileItemFieldName, $size) = @_;
        my $fileData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileData'))->getInstance();
        if ($size > $fileData->{MINIMAGEFILESIZE}) {
            if (($fileItemFieldName cmp $self->{basicItemData}->{IMAGE}) == 0) {
                if ($size < $fileData->{MAXIMAGEFILESIZE}) {
                    if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isValidRequired($fileName, $fileData->{MINLEN}, $fileData->{MAXLEN}))) {
                        $stringBuffer->append("FileName must be >");
                        $stringBuffer->appendint($fileData->{MINLEN});
                        $stringBuffer->append("and <");
                        $stringBuffer->appendint($fileData->{MAXLEN});
                        $stringBuffer->append("<br />");
                    }
                } else {
                    $stringBuffer->append("Image File Is Not The Right Size. ");
                    $stringBuffer->appendint($fileData->{MINIMAGEFILESIZE});
                    $stringBuffer->append("< > ");
                    $stringBuffer->appendint($fileData->{MAXIMAGEFILESIZE});
                    $stringBuffer->append("<br />");
                }
            }
        }
}

sub validationInfo {
    my ($invocant, @arguments) = @_;
    return validationInfo_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return validationInfo_j4($invocant, @arguments) if scalar(@arguments) == 4;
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
use java::lang::LazyStatic ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemValidation ();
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
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::apache::commons::fileupload::FileItem ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use views::admin::inventory::InventoryItemView ();

1;

