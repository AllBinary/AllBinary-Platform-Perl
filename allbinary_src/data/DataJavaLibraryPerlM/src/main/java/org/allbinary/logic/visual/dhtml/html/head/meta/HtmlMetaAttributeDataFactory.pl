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

package org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NAME} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData'))->new(0, "HTMLMETA_ATTRIBUTE_NAME");
    $self->{HTTP_EQUIV} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData'))->new(1, "HTMLMETA_ATTRIBUTE_HTTPEQUIV");
    $self->{CONTENT} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData'))->new(2, "HTMLMETA_ATTRIBUTE_CONTENT");
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData ();

1;

