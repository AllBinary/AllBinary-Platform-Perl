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

package views::admin::inventory::InventoryItemView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::business::context::modules::storefront::HttpStoreComponentView','org::allbinary::logic::communication::http::request::RequestMapInterface';

our $TYPE_ID = 10;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{basicItemData} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance();
    $self->{request} = undef unless exists $self->{request};
    $self->{imageFileName} = undef unless exists $self->{imageFileName};
    $self->{mediaData} = undef unless exists $self->{mediaData};
    $self->{itemInterface} = undef unless exists $self->{itemInterface};
    $self->{downloadableItemVector} = undef unless exists $self->{downloadableItemVector};
    $self->{requestHashMap} = undef unless exists $self->{requestHashMap};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of InventoryItemView takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{request} = $self->getPageContext()->getRequest();
        $self->getFormData();
    return $self;
}


sub _new2 {
    my ($class, $transformInfoInterface, $empty) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{request} = $self->getPageContext()->getRequest();
    return $self;
}


sub getTypeId {
    my ($self) = @_;
    return $self->SUPER::getTypeId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTypeId');
        return (((($views::admin::inventory::InventoryItemView::TYPE_ID) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub getFormData {
    my ($self) = @_;
    return $self->SUPER::getFormData(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFormData');
        $self->setRequestHashMap(($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::MultipartRequestParams'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::MultipartRequestParams'))->new($self->{request})->toHashMap());
        my $imageFileItemObject = $self->getRequestHashMap()->get($self->{basicItemData}->{IMAGE});
        if (($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->getInstance()->isValid($imageFileItemObject)) {
            my $fileItem = $imageFileItemObject;
            if (defined($fileItem) && $fileItem->getSize() > 1) {
                $self->{imageFileName} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::HttpRequestUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::HttpRequestUtil'))->getInstance()->generateFileName($fileItem->getName());
                my $pathData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance();
                my $pathUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::PathUtil'} // java::lang::Object::jload('org::allbinary::logic::io::path::PathUtil'))->getInstance();
                $self->{mediaData} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->get($pathData->getExtension($self->{imageFileName}));
                $self->{imageFileName} = $pathUtil->getWithoutExtension($self->{imageFileName});
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append("Uploaded File Data: ");
                    $stringBuffer->append($self->{imageFileName});
                    $stringBuffer->append(" Extension: ");
                    $stringBuffer->append($self->{mediaData}->getName());
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "getFormData()");
                }
            }
        }
        $self->{itemInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItem'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItem'))->new($self->getRequestHashMap());
}


sub addDomNodeInterfaces {
    my ($self) = @_;
    return $self->SUPER::addDomNodeInterfaces(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addDomNodeInterfaces');
        my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $downloadableItem = undef;
        my $size = $self->{downloadableItemVector}->size();
        for (my $index = 0; $index < $size; $index++) {
            $downloadableItem = $self->{downloadableItemVector}->get($index);
            $vector->add(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemView'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemView'))->new($downloadableItem));
        }
        $self->addDomNodeInterface(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemView'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemView'))->new($self->{itemInterface}, $vector));
}


sub getItemInterface {
    my ($self) = @_;
    return $self->SUPER::getItemInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getItemInterface');
        return $self->{itemInterface};
}


# throws Exception
sub view {
    my ($self) = @_;
    return $self->SUPER::view(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::view');
        try {
            $self->addDomNodeInterfaces();
            return $self->SUPER::view();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "view()", $e);
            }
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub processImageFiles {
    my ($self) = @_;
    return $self->SUPER::processImageFiles(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processImageFiles');
        my $set = $self->getRequestHashMap()->keySet();
        my $fieldNameArray = $set->toArray();
        my $size = scalar(@{$fieldNameArray});
        for (my $index = 0; $index < $size; $index++) {
            my $fieldName = $fieldNameArray->[$index];
            if (($fieldName cmp $self->{basicItemData}->{IMAGE}) == 0) {
                my $storeFrontInterface = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($self->getWeblisketSession()->getStoreName());
                my $inventoryUploadMediaUtil = 'views::admin::inventory::InventoryUploadMediaUtil'->new($storeFrontInterface, $self->{itemInterface});
                my $fileItem = $self->getRequestHashMap()->get($self->{basicItemData}->{IMAGE});
                $self->{itemInterface} = $inventoryUploadMediaUtil->saveFiles($fileItem->get(), $self->{imageFileName}, $self->{mediaData});
            }
        }
}


sub setRequestHashMap {
    my ($self, $requestHashMap) = @_;
    return $self->SUPER::setRequestHashMap(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRequestHashMap');
        $self->{requestHashMap} = $requestHashMap;
}


sub getRequestHashMap {
    my ($self) = @_;
    return $self->SUPER::getRequestHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRequestHashMap');
        return $self->{requestHashMap};
}

use java::lang::Object ();
use java::util::HashMap ();
use java::util::Set ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItem ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemView ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::ItemInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemView ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil ();
# lazy: use org::allbinary::logic::communication::http::request::HttpRequestUtil ();
# lazy: use org::allbinary::logic::communication::http::request::MultipartRequestParams ();
use org::allbinary::logic::communication::http::request::RequestMapInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::io::path::PathUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::visual::media::MediaData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::apache::commons::fileupload::FileItem ();
use views::business::context::modules::storefront::HttpStoreComponentView ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use views::admin::inventory::InventoryUploadMediaUtil ();

1;

