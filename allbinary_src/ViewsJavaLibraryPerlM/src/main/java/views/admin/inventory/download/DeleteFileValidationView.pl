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

package views::admin::inventory::download::DeleteFileValidationView;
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


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        try {
            if (!defined($self->{id}) || !(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isNumber($self->{id}))) {
                return 0;
            }
            my $inventoryEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'))->getInstance()->getInventoryEntityInstance();
            $self->{itemInterface} = $inventoryEntity->getItem($self->{id});
            if (!defined($self->{itemInterface})) {
                return 0;
            }
            my $downloadItemsEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory'))->getInstance()->getDownloadItemsEntityInstance();
            my $vector = $downloadItemsEntity->getForItem($self->{id}, $self->{downloadItemId});
            if ($vector->size() != 1) {
                return 0;
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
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


sub validationInfo {
    my ($self) = @_;
    return $self->SUPER::validationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validationInfo');
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            if (!defined($self->{id}) || !(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isNumber($self->{id}))) {
                $stringBuffer->append("Id is not valid.<br />");
            }
            if (!defined(($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'))->getInstance()->getInventoryEntityInstance()->getItem($self->{id}))) {
                $stringBuffer->append("Item does not exist.<br />");
            }
            my $downloadItemsEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory'))->getInstance()->getDownloadItemsEntityInstance();
            my $vector = $downloadItemsEntity->getForItem($self->{id}, $self->{downloadItemId});
            if ($vector->size() == 0) {
                $stringBuffer->append("DownloadItem does not exist.<br />");
            }
            if ($vector->size() > 1) {
                $stringBuffer->append("To Many DownloadItems exist.<br />");
            }
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return "Unkown Validation Error.<br />";
            } else { die $jexception; }}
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
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity ();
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

