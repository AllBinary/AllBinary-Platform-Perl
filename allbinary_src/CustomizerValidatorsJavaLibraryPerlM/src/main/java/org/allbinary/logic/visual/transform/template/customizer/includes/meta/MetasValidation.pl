#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# II
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify

package org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetasValidation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::control::validate::Validation','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{storeFrontInterface} = undef unless exists $self->{storeFrontInterface};
    $self->{metaValidationVector} = undef unless exists $self->{metaValidationVector};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of MetasValidation takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && !ref($arguments[0]);
    return _new1_2($class, @arguments);
}


sub _new1_1 {
    my ($class, $storeName) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{storeFrontInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($storeName);
        $self->{metaValidationVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $contentValue = ($self->{storeFrontInterface}->getName() // 'null') . " E-Commerce Site";
        my $keywordsMetaValidation = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory'))->getInstance()->{NAME}, "Keywords", ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData'))->getInstance()->{KEYWORDS}, $contentValue);
        my $abstractMetaValidation = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory'))->getInstance()->{NAME}, "Abstract", ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData'))->getInstance()->{ABSTRACT}, $contentValue);
        my $descriptionMetaValidation = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory'))->getInstance()->{NAME}, "Description", ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData'))->getInstance()->{DESCRIPTION}, $contentValue);
        $self->{metaValidationVector}->add($keywordsMetaValidation);
        $self->{metaValidationVector}->add($abstractMetaValidation);
        $self->{metaValidationVector}->add($descriptionMetaValidation);
    return $self;
}


sub _new1_2 {
    my ($class, $document) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        die java::lang::Throwable::jnew('java::lang::Exception', ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{NOT_IMPLEMENTED});
    return $self;
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        try {
            my $valid = 1;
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


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        my $node = $document->createElement(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetasData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetasData'))->getInstance()->{NAME});
        my $metaArray = $self->{metaValidationVector}->toArrayType([(undef) x ($self->{metaValidationVector}->size())]);
        my $size = scalar(@{$metaArray});
        for (my $i = 0; $i < $size; $i++) {
            my $metaValidation = $metaArray->[$i];
            $node->appendChild($metaValidation->toXmlNode($document));
        }
        return $node;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::validate::Validation ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory ();
# lazy: use org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData ();
# lazy: use org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetasData ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation ();

1;

