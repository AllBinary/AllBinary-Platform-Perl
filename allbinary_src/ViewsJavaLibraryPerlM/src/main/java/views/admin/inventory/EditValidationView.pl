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

package views::admin::inventory::EditValidationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::admin::inventory::InventoryItemView','org::allbinary::logic::control::validate::ValidationComponentInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{id} = undef unless exists $self->{id};
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface, 'org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING});
    _init_fields($self);
        # super(...) made $self above
        $self->getFormData();
    return $self;
}


# throws Exception
sub getFormData {
    my ($self) = @_;
    return $self->SUPER::getFormData(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFormData');
        my $hashMap = 'org::allbinary::logic::communication::http::request::RequestParams'->new($self->{request})->toHashMap();
        if (!defined($hashMap)) {
            die ("No Request Params Found");
        }
        $self->{id} = $hashMap->get($self->{basicItemData}->{ID});
}


# throws Exception
sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        if (!defined($self->{id}) || !('org::allbinary::logic::string::StringValidationUtil'->getInstance()->isNumber($self->{id}))) {
            return 0;
        }
        $self->{itemInterface} = 'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'->getInstance()->getInventoryEntityInstance()->getItem($self->{id});
        if (!defined($self->{itemInterface})) {
            return 0;
        }
        my $downloadable = java::lang::Object::jparse_int($self->{itemInterface}->getDownloads());
        if ($downloadable != 0) {
            my $downloadItemsEntity = 'org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory'->getInstance()->getDownloadItemsEntityInstance();
            $self->{downloadableItemVector} = $downloadItemsEntity->getForItem($self->{itemInterface}->getId());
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
        my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
        if (!defined($self->{id}) || !('org::allbinary::logic::string::StringValidationUtil'->getInstance()->isNumber($self->{id}))) {
            $stringBuffer->append("Id is not valid.<br />");
        }
        if (!defined('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'->getInstance()->getInventoryEntityInstance()->getItem($self->{id}))) {
            $stringBuffer->append("Item does not exist.<br />");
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
use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
use org::allbinary::business::user::commerce::money::MoneyException ();
use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory ();
use org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntity ();
use org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory ();
use org::allbinary::logic::communication::http::request::RequestParams ();
use org::allbinary::logic::control::validate::ValidationComponentInterface ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::string::StringValidationUtil ();
use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use org::w3c::dom::Document ();
use org::w3c::dom::Node ();
use views::admin::inventory::InventoryItemView ();

1;

