#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# III
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify

package org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::control::validate::Validation','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{label} = undef unless exists $self->{label};
    $self->{name} = undef unless exists $self->{name};
    $self->{httpEquiv} = undef unless exists $self->{httpEquiv};
    $self->{content} = undef unless exists $self->{content};
}

sub new {
    my ($class, @arguments) = @_;
    return _new4($class, @arguments) if scalar(@arguments) == 4;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of MetaValidation takes " . scalar(@arguments) . " arguments";
}


sub _new4 {
    my ($class, $htmlMetaAttributeData, $label, $attributeValue, $contentValue) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{label} = $label;
        if (java::lang::Object::jequals($htmlMetaAttributeData, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory'))->getInstance()->{HTTP_EQUIV})) {
            $self->{httpEquiv} = $attributeValue;
        } elsif (java::lang::Object::jequals($htmlMetaAttributeData, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory'))->getInstance()->{NAME})) {
            $self->{name} = $attributeValue;
        }
        $self->{content} = $contentValue;
    return $self;
}


sub _new1 {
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


sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $htmlMetaAttributeDataFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory'))->getInstance();
        $hashMap->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaData'))->getInstance()->{LABEL}), $self->{label});
        $hashMap->put(java::lang::Object::jstring($htmlMetaAttributeDataFactory->{NAME}), $self->{name});
        $hashMap->put(java::lang::Object::jstring($htmlMetaAttributeDataFactory->{HTTP_EQUIV}), $self->{httpEquiv});
        $hashMap->put(java::lang::Object::jstring($htmlMetaAttributeDataFactory->{CONTENT}), $self->{content});
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaData'))->getInstance()->{NAME}), $self->toHashMap());
        return $node;
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::validate::Validation ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData ();
# lazy: use org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory ();
# lazy: use org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaData ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

