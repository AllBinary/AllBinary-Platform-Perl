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

package org::allbinary::logic::control::search::SearchRequest;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::context::AbContext';


sub _init_fields {
    my ($self) = @_;
    $self->{xslFile} = undef unless exists $self->{xslFile};
    $self->{pageName} = undef unless exists $self->{pageName};
    $self->{contentType} = undef unless exists $self->{contentType};
    $self->{searchParams} = undef unless exists $self->{searchParams};
    $self->{storeFront} = undef unless exists $self->{storeFront};
}


sub new {
    my ($class, $storeFront, $searchParams, $xslFile, $contentType, $propertiesHashMap, $pageContext) = @_;
    my $self = $class->SUPER::new($propertiesHashMap, $pageContext);
    _init_fields($self);
        # super(...) made $self above
        $self->{storeFront} = $storeFront;
        $self->{searchParams} = $searchParams;
        $self->{xslFile} = $xslFile;
        $self->{pageName} = $self->{pageName};
        $self->{contentType} = $contentType;
    return $self;
}


sub setStoreFront {
    my ($self, $storeFront) = @_;
    return $self->SUPER::setStoreFront(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::context::modules::storefront::StoreFrontInterface'))) && __PACKAGE__->can('SUPER::setStoreFront');
        $self->{storeFront} = $storeFront;
}


sub setParams {
    my ($self, $searchParams) = @_;
    return $self->SUPER::setParams(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setParams');
        $self->{searchParams} = $searchParams;
}


sub setXslFile {
    my ($self, $value) = @_;
    return $self->SUPER::setXslFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setXslFile');
        $self->{xslFile} = $value;
}


sub setFileBaseName {
    my ($self, $value) = @_;
    return $self->SUPER::setFileBaseName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFileBaseName');
        $self->{pageName} = $value;
}


sub setContentType {
    my ($self, $value) = @_;
    return $self->SUPER::setContentType(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setContentType');
        $self->{contentType} = $value;
}


sub getStoreFront {
    my ($self) = @_;
    return $self->SUPER::getStoreFront(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStoreFront');
        return $self->{storeFront};
}


sub getParams {
    my ($self) = @_;
    return $self->SUPER::getParams(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getParams');
        return $self->{searchParams};
}


sub getXslFile {
    my ($self) = @_;
    return $self->SUPER::getXslFile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getXslFile');
        return $self->{xslFile};
}


sub getFileBaseName {
    my ($self) = @_;
    return $self->SUPER::getFileBaseName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFileBaseName');
        return $self->{pageName};
}


sub getContentType {
    my ($self) = @_;
    return $self->SUPER::getContentType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getContentType');
        return $self->{contentType};
}


# throws Exception
sub getFileBaseNameNode {
    my ($self, $document) = @_;
    return $self->SUPER::getFileBaseNameNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::getFileBaseNameNode');
        return ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::logic::control::search::SearchData::FILENAME // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'FILENAME')), $self->getFileBaseName());
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::jsp::PageContext ();
use org::allbinary::business::context::AbContext ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::logic::control::search::SearchData ();

1;

