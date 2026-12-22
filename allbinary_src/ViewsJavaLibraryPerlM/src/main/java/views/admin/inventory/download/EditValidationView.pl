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

package views::admin::inventory::download::EditValidationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::admin::inventory::download::DownloadableInventoryItemView','org::allbinary::logic::control::validate::ValidationComponentInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{downloadItemId} = undef unless exists $self->{downloadItemId};
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
    _init_fields($self);
        # super(...) made $self above
        $self->getFormData();
    return $self;
}


# throws Exception
sub getFormData {
    my ($self) = @_;
    return $self->SUPER::getFormData(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFormData');
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::RequestParams'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::RequestParams'))->new($self->{request})->toHashMap();
        if (!defined($hashMap)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "No Request Params Found");
        }
        $self->{id} = $hashMap->get($self->{basicItemData}->{ID});
        $self->{downloadItemId} = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'ID')));
}


# throws Exception
sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        if (!defined($self->{id}) || !(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isNumber($self->{id}))) {
            return 0;
        }
        $self->{itemInterface} = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'))->getInstance()->getInventoryEntityInstance()->getItem($self->{id});
        if (!defined($self->{itemInterface})) {
            return 0;
        }
        my $downloadable = java::lang::Object::jparse_int($self->{itemInterface}->getDownloads());
        if ($downloadable != 0) {
            my $downloadItemsEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory'))->getInstance()->getDownloadItemsEntityInstance();
            my $vector = $downloadItemsEntity->getForItem($self->{id}, $self->{downloadItemId});
            if ($vector->size() != 1) {
                return 0;
            }
            $self->{downloadableItem} = $vector->get(0);
        } else {
            return 0;
        }
        return 1;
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


# throws MoneyException
sub validationInfo {
    my ($self) = @_;
    return $self->SUPER::validationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validationInfo');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        if (!defined($self->{id}) || !(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isNumber($self->{id}))) {
            $stringBuffer->append("Id is not valid.<br />");
        }
        if (!defined(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'))->getInstance()->getInventoryEntityInstance()->getItem($self->{id}))) {
            $stringBuffer->append("Item does not exist.<br />");
        }
        my $downloadable = java::lang::Object::jparse_int($self->{itemInterface}->getDownloads());
        if ($downloadable != 0) {
            if (!defined($self->{downloadableItem})) {
                $stringBuffer->append("DownloadableItem does not exist for item.<br />");
            }
        } else {
            $stringBuffer->append("Item should not have DownloadableItem.<br />");
        }
        return java::lang::Object::jstring($stringBuffer);
}


# throws Exception
sub getTransformInfoInterface {
    my ($self) = @_;
    return $self->SUPER::getTransformInfoInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransformInfoInterface');
        return $self->SUPER::getTransformInfoInterface();
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
use org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem ();
# lazy: use org::allbinary::business::user::commerce::money::MoneyException ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntity ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory ();
# lazy: use org::allbinary::logic::communication::http::request::RequestParams ();
use org::allbinary::logic::control::validate::ValidationComponentInterface ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use views::admin::inventory::download::DownloadableInventoryItemView ();

1;

