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

# Java interface
package org::allbinary::logic::visual::transform::info::TransformInfoInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::TableMappingInterface';



sub log {
    my ($self) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::log');
    die "abstract method log";
}


# throws Exception
sub override {
    my ($self, $hashMap) = @_;
    return $self->SUPER::override(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::override');
    die "abstract method override";
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
    die "abstract method getName";
}


sub setStoreName {
    my ($self, $value) = @_;
    return $self->SUPER::setStoreName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStoreName');
    die "abstract method setStoreName";
}


sub getStoreName {
    my ($self) = @_;
    return $self->SUPER::getStoreName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStoreName');
    die "abstract method getStoreName";
}


sub getObjectFile {
    my ($self) = @_;
    return $self->SUPER::getObjectFile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getObjectFile');
    die "abstract method getObjectFile";
}


sub getObject {
    my ($self) = @_;
    return $self->SUPER::getObject(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getObject');
    die "abstract method getObject";
}


# throws Exception
sub getTemplateFilePath {
    my ($self) = @_;
    return $self->SUPER::getTemplateFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTemplateFilePath');
    die "abstract method getTemplateFilePath";
}


sub getTemplateFile {
    my ($self) = @_;
    return $self->SUPER::getTemplateFile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTemplateFile');
    die "abstract method getTemplateFile";
}


sub getTemplate {
    my ($self) = @_;
    return $self->SUPER::getTemplate(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTemplate');
    die "abstract method getTemplate";
}


# throws Exception
sub getDataFilePath {
    my ($self) = @_;
    return $self->SUPER::getDataFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDataFilePath');
    die "abstract method getDataFilePath";
}


sub getDataFile {
    my ($self) = @_;
    return $self->SUPER::getDataFile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDataFile');
    die "abstract method getDataFile";
}


# throws Exception
sub getDataDocument {
    my ($self) = @_;
    return $self->SUPER::getDataDocument(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDataDocument');
    die "abstract method getDataDocument";
}


sub setName {
    my ($self, $value) = @_;
    return $self->SUPER::setName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setName');
    die "abstract method setName";
}


sub setObjectFile {
    my ($self, $value) = @_;
    return $self->SUPER::setObjectFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setObjectFile');
    die "abstract method setObjectFile";
}


sub setObject {
    my ($self, $anyType) = @_;
    return $self->SUPER::setObject(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setObject');
    die "abstract method setObject";
}


# throws Exception
sub setObjectConfigInterface {
    my ($self, $transformInfoObjectConfigInterface) = @_;
    return $self->SUPER::setObjectConfigInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigInterface'))) && __PACKAGE__->can('SUPER::setObjectConfigInterface');
    die "abstract method setObjectConfigInterface";
}


# throws Exception
sub getObjectConfigInterface {
    my ($self) = @_;
    return $self->SUPER::getObjectConfigInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getObjectConfigInterface');
    die "abstract method getObjectConfigInterface";
}


sub setTemplateFile {
    my ($self, $value) = @_;
    return $self->SUPER::setTemplateFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTemplateFile');
    die "abstract method setTemplateFile";
}


sub setTemplate {
    my ($self, $value) = @_;
    return $self->SUPER::setTemplate(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTemplate');
    die "abstract method setTemplate";
}


sub setDataFile {
    my ($self, $value) = @_;
    return $self->SUPER::setDataFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDataFile');
    die "abstract method setDataFile";
}


sub setData {
    my ($self, $value) = @_;
    return $self->SUPER::setData(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setData');
    die "abstract method setData";
}


sub setChild {
    my ($self) = @_;
    return $self->SUPER::setChild(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setChild');
    die "abstract method setChild";
}


sub isChild {
    my ($self) = @_;
    return $self->SUPER::isChild(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isChild');
    die "abstract method isChild";
}

use java::util::HashMap ();
use org::allbinary::data::tables::TableMappingInterface ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigInterface ();
# lazy: use org::w3c::dom::Document ();

1;

