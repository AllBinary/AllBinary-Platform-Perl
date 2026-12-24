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

package org::allbinary::logic::control::search::TableSearchRequest;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{xslFile} = undef unless exists $self->{xslFile};
    $self->{pageName} = undef unless exists $self->{pageName};
    $self->{contentType} = undef unless exists $self->{contentType};
    $self->{keywords} = undef unless exists $self->{keywords};
    $self->{searchParams} = undef unless exists $self->{searchParams};
}


sub new {
    my ($class, $keywords, $searchParams, $xslFile, $contentType) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{keywords} = $keywords;
        $self->{searchParams} = $searchParams;
        $self->{xslFile} = $xslFile;
        $self->{pageName} = $self->{pageName};
        $self->{contentType} = $contentType;
    return $self;
}


sub setKeywords {
    my ($self, $value) = @_;
        $self->{keywords} = $value;
}


sub setParams {
    my ($self, $searchParams) = @_;
        $self->{searchParams} = $searchParams;
}


sub setXslFile {
    my ($self, $value) = @_;
        $self->{xslFile} = $value;
}


sub setFileBaseName {
    my ($self, $value) = @_;
        $self->{pageName} = $value;
}


sub setContentType {
    my ($self, $value) = @_;
        $self->{contentType} = $value;
}


sub getKeywords {
    my ($self) = @_;
        return $self->{keywords};
}


sub getParams {
    my ($self) = @_;
        return $self->{searchParams};
}


# throws Exception
sub getXslFile {
    my ($self) = @_;
        my $path = (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{XSLPATH} // 'null') . ($self->{xslFile} // 'null');
        return $path;
}


sub getFileBaseName {
    my ($self) = @_;
        return $self->{pageName};
}


sub getContentType {
    my ($self) = @_;
        return $self->{contentType};
}


# throws Exception
sub getFileBaseNameNode {
    my ($self, $document) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::logic::control::search::SearchData::FILENAME // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'FILENAME')), $self->getFileBaseName());
}

use java::lang::Object ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::logic::control::search::SearchData ();

1;

