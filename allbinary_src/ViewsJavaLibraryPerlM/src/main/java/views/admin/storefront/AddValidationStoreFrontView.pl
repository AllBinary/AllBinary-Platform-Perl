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

package views::admin::storefront::AddValidationStoreFrontView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::business::context::HttpContextView','org::allbinary::logic::control::validate::ValidationComponentInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{newStoreFrontInterface} = undef unless exists $self->{newStoreFrontInterface};
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{newStoreFrontInterface} = 'org::allbinary::business::context::modules::storefront::StoreFront'->new($self->getPageContext()->getRequest());
        if (!defined($self->{newStoreFrontInterface}->getName())) {
            $self->{newStoreFrontInterface}->setName($self->getWeblisketSession()->getStoreName());
        }
    return $self;
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        try {
            my $valid = 1;
            if (java::lang::Object::jsame($self->{newStoreFrontInterface}->isValid(), 0)
            ) {
                $valid = 0;
            }
            if (defined('org::allbinary::business::context::modules::storefront::StoreFrontFactory'->getInstance($self->{newStoreFrontInterface}->getName()))) {
                $valid = 0;
            }
            if ('org::allbinary::logic::io::file::AbFile'->createAbFileFromAbPath('org::allbinary::logic::io::path::AbPath'->new($self->getStoreViewsPath(), 'org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING}))->isFile()) {
                $valid = 0;
            }
            return $valid;
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Failed to validate form", $self, $self->{commonStrings}->{IS_VALID}, $e);
            }
            return 0;
        }
}


# throws Exception
sub getStoreViewsPath {
    my ($self) = @_;
    return $self->SUPER::getStoreViewsPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStoreViewsPath');
        my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
        $stringBuffer->append('org::allbinary::globals::URLGLOBALS'->getMainPath());
        $stringBuffer->append('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'->getInstance()->{XSLPATH});
        $stringBuffer->append($self->{newStoreFrontInterface}->getName());
        return java::lang::Object::jstring($stringBuffer);
}


sub validationInfo {
    my ($self) = @_;
    return $self->SUPER::validationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validationInfo');
        try {
            my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
            if (java::lang::Object::jsame($self->{newStoreFrontInterface}->isValid(), 0)
            ) {
                $stringBuffer->append($self->{newStoreFrontInterface}->validationInfo());
            }
            if (defined('org::allbinary::business::context::modules::storefront::StoreFrontFactory'->getInstance($self->{newStoreFrontInterface}->getName()))) {
                $stringBuffer->append("Store name already used<br/>");
            }
            if ('org::allbinary::logic::io::file::AbFile'->createAbFileFromAbPath('org::allbinary::logic::io::path::AbPath'->new($self->getStoreViewsPath(), 'org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING}))->isFile()) {
                $stringBuffer->append("Store name clashes with template name<br/>");
            }
            return java::lang::Object::jstring($stringBuffer);
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Failed to generate validation error info", $self, "validationInfo()", $e);
            }
            return "Error Validating Form";
        }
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
sub view {
    my ($self) = @_;
    return $self->SUPER::view(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::view');
        return 'views::ValidationOnlyTempUtil'->getInstance()->view($self);
}


# throws Exception
sub getTransformInfoInterface {
    my ($self) = @_;
    return $self->SUPER::getTransformInfoInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransformInfoInterface');
        return $self->SUPER::getTransformInfoInterface();
}

use java::lang::Object ();
# use javax::servlet::http::HttpServletRequest ();
use org::allbinary::business::context::modules::storefront::StoreFront ();
use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
use org::allbinary::globals::URLGLOBALS ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::validate::ValidationComponentInterface ();
use org::allbinary::logic::io::file::AbFile ();
use org::allbinary::logic::io::path::AbPath ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use org::w3c::dom::Document ();
use org::w3c::dom::Node ();
use views::business::context::HttpContextView ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use views::ValidationOnlyTempUtil ();

1;

