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

package org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::EditCssStyleValidation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation','org::allbinary::logic::control::validate::ValidationInterface','org::allbinary::data::tree::dom::DomNodeInterface';


sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of EditCssStyleValidation takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Document'));
    return _new1_2($class, @arguments);
}


sub _new0 {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub _new1_1 {
    my ($class, $document) = @_;
    my $self = $class->SUPER::new($document);
        # super(...) made $self above
    return $self;
}


sub _new1_2 {
    my ($class, $hashMap) = @_;
    my $self = $class->SUPER::new($hashMap);
        # super(...) made $self above
    return $self;
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        return $self->SUPER::isValid();
}


sub validationInfo {
    my ($self) = @_;
    return $self->SUPER::validationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validationInfo');
        return $self->SUPER::validationInfo();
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
        my $node = $document->createElement(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::StylesData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::StylesData'))->getInstance()->{NAME});
        my $styleNode = $document->createElement(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::StyleData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::StyleData'))->getInstance()->{NAME});
        $node->appendChild($styleNode);
        $styleNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::color::ColorsView'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::color::ColorsView'))->new()->toXmlNode($document));
        my $size = $self->{cssStyleElementVector}->size();
        for (my $i = 0; $i < $size; $i++) {
            my $styleDomNodeInterface = $self->{cssStyleElementVector}->get($i);
            $styleNode->appendChild($styleDomNodeInterface->toXmlNode($document));
        }
        return $node;
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
use org::allbinary::logic::control::validate::ValidationInterface ();
# lazy: use org::allbinary::logic::visual::dhtml::style::StyleData ();
# lazy: use org::allbinary::logic::visual::dhtml::style::StylesData ();
# lazy: use org::allbinary::logic::visual::dhtml::style::color::ColorsView ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation ();

1;

