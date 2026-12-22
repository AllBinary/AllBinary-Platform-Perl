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

#Hack class should not exist
package org::allbinary::logic::visual::transform::info::TransformInfoBasic;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::context::AbContext','org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{storeFrontInterface} = undef unless exists $self->{storeFrontInterface};
}


sub new {
    my ($class, $storeFrontInterface, $propertiesHashMap, $pageContext) = @_;
    my $self = $class->SUPER::new($propertiesHashMap, $pageContext);
    _init_fields($self);
        # super(...) made $self above
        $self->{storeFrontInterface} = $storeFrontInterface;
    return $self;
}


sub getStoreName {
    my ($self) = @_;
    return $self->SUPER::getStoreName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStoreName');
        return $self->{storeFrontInterface}->getName();
}


sub log {
    my ($self) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::log');
        return $self->{commonStrings}->{NOT_IMPLEMENTED};
}


sub override {
    my ($self, $hashMap) = @_;
    return $self->SUPER::override(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::override');
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        return undef;
}


sub getObjectFile {
    my ($self) = @_;
    return $self->SUPER::getObjectFile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getObjectFile');
        return undef;
}


sub getObject {
    my ($self) = @_;
    return $self->SUPER::getObject(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getObject');
        return undef;
}


sub getObjectConfigInterface {
    my ($self) = @_;
    return $self->SUPER::getObjectConfigInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getObjectConfigInterface');
        return undef;
}


sub setObjectConfigInterface {
    my ($self, $transformInfoObjectConfigInterface) = @_;
    return $self->SUPER::setObjectConfigInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigInterface'))) && __PACKAGE__->can('SUPER::setObjectConfigInterface');
}


sub getTemplateFilePath {
    my ($self) = @_;
    return $self->SUPER::getTemplateFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTemplateFilePath');
        return undef;
}


sub getTemplateFile {
    my ($self) = @_;
    return $self->SUPER::getTemplateFile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTemplateFile');
        return undef;
}


sub getTemplate {
    my ($self) = @_;
    return $self->SUPER::getTemplate(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTemplate');
        return undef;
}


sub getDataFilePath {
    my ($self) = @_;
    return $self->SUPER::getDataFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDataFilePath');
        return undef;
}


sub getDataFile {
    my ($self) = @_;
    return $self->SUPER::getDataFile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDataFile');
        return undef;
}


# throws Exception
sub getDataDocument {
    my ($self) = @_;
    return $self->SUPER::getDataDocument(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDataDocument');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


sub setName {
    my ($self, $value) = @_;
    return $self->SUPER::setName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setName');
}


sub setStoreName {
    my ($self, $value) = @_;
    return $self->SUPER::setStoreName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStoreName');
}


sub setObjectFile {
    my ($self, $value) = @_;
    return $self->SUPER::setObjectFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setObjectFile');
}


sub setObject {
    my ($self, $anyType) = @_;
    return $self->SUPER::setObject(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setObject');
}


sub setObjectConfigFile {
    my ($self, $value) = @_;
    return $self->SUPER::setObjectConfigFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setObjectConfigFile');
}


sub setTemplateFile {
    my ($self, $value) = @_;
    return $self->SUPER::setTemplateFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTemplateFile');
}


sub setTemplate {
    my ($self, $value) = @_;
    return $self->SUPER::setTemplate(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTemplate');
}


sub setDataFile {
    my ($self, $value) = @_;
    return $self->SUPER::setDataFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDataFile');
}


sub setData {
    my ($self, $value) = @_;
    return $self->SUPER::setData(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setData');
}


sub setChild {
    my ($self) = @_;
    return $self->SUPER::setChild(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setChild');
}


sub isChild {
    my ($self) = @_;
    return $self->SUPER::isChild(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isChild');
        return 1;
}


sub getImportUriPath {
    my ($self) = @_;
    return $self->SUPER::getImportUriPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getImportUriPath');
        return undef;
}


sub setImportUriPath {
    my ($self, $importUriPath) = @_;
    return $self->SUPER::setImportUriPath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setImportUriPath');
}


# throws Exception
sub getKey {
    my ($self) = @_;
    return $self->SUPER::getKey(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getKey');
        return undef;
}


# throws Exception
sub toVector {
    my ($self) = @_;
    return $self->SUPER::toVector(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toVector');
        return undef;
}


# throws Exception
sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        return undef;
}


sub getWeblisketSession {
    my ($self) = @_;
    return $self->SUPER::getWeblisketSession(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWeblisketSession');
        return $self->SUPER::getWeblisketSession();
}


sub getPageContext {
    my ($self) = @_;
    return $self->SUPER::getPageContext(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPageContext');
        return $self->SUPER::getPageContext();
}


sub getPropertiesHashMap {
    my ($self) = @_;
    return $self->SUPER::getPropertiesHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPropertiesHashMap');
        return $self->SUPER::getPropertiesHashMap();
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::jsp::PageContext ();
use org::allbinary::business::context::AbContext ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSessionInterface ();
use org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface ();

1;

