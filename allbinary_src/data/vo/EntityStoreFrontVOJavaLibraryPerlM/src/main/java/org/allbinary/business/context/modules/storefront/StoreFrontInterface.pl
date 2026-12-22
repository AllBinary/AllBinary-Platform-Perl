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
package org::allbinary::business::context::modules::storefront::StoreFrontInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::TableMappingInterface';



sub isNameValid {
    my ($self) = @_;
    return $self->SUPER::isNameValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isNameValid');
    die "abstract method isNameValid";
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
    die "abstract method isValid";
}


sub nameValidationInfo {
    my ($self) = @_;
    return $self->SUPER::nameValidationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nameValidationInfo');
    die "abstract method nameValidationInfo";
}


sub validationInfo {
    my ($self) = @_;
    return $self->SUPER::validationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validationInfo');
    die "abstract method validationInfo";
}


sub getTestHtmlPath {
    my ($self) = @_;
    return $self->SUPER::getTestHtmlPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestHtmlPath');
    die "abstract method getTestHtmlPath";
}


sub getCurrentHostName {
    my ($self) = @_;
    return $self->SUPER::getCurrentHostName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentHostName');
    die "abstract method getCurrentHostName";
}


sub getCurrentHostNamePath {
    my ($self) = @_;
    return $self->SUPER::getCurrentHostNamePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentHostNamePath');
    die "abstract method getCurrentHostNamePath";
}


sub getCurrentHomeHostName {
    my ($self) = @_;
    return $self->SUPER::getCurrentHomeHostName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentHomeHostName');
    die "abstract method getCurrentHomeHostName";
}


sub getCurrentHomeHostNamePath {
    my ($self) = @_;
    return $self->SUPER::getCurrentHomeHostNamePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentHomeHostNamePath');
    die "abstract method getCurrentHomeHostNamePath";
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
    die "abstract method getName";
}


sub getBasketName {
    my ($self) = @_;
    return $self->SUPER::getBasketName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBasketName');
    die "abstract method getBasketName";
}


sub getHomeHostName {
    my ($self) = @_;
    return $self->SUPER::getHomeHostName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHomeHostName');
    die "abstract method getHomeHostName";
}


sub getHomeHostNamePath {
    my ($self) = @_;
    return $self->SUPER::getHomeHostNamePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHomeHostNamePath');
    die "abstract method getHomeHostNamePath";
}


sub getHostName {
    my ($self) = @_;
    return $self->SUPER::getHostName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHostName');
    die "abstract method getHostName";
}


sub getHostNamePath {
    my ($self) = @_;
    return $self->SUPER::getHostNamePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHostNamePath');
    die "abstract method getHostNamePath";
}


sub getTestHomeHostName {
    my ($self) = @_;
    return $self->SUPER::getTestHomeHostName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestHomeHostName');
    die "abstract method getTestHomeHostName";
}


sub getTestHomeHostNamePath {
    my ($self) = @_;
    return $self->SUPER::getTestHomeHostNamePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestHomeHostNamePath');
    die "abstract method getTestHomeHostNamePath";
}


sub getTestHostName {
    my ($self) = @_;
    return $self->SUPER::getTestHostName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestHostName');
    die "abstract method getTestHostName";
}


sub getTestHostNamePath {
    my ($self) = @_;
    return $self->SUPER::getTestHostNamePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestHostNamePath');
    die "abstract method getTestHostNamePath";
}


sub getStaticPath {
    my ($self) = @_;
    return $self->SUPER::getStaticPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStaticPath');
    die "abstract method getStaticPath";
}


sub getCategoryPath {
    my ($self) = @_;
    return $self->SUPER::getCategoryPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCategoryPath');
    die "abstract method getCategoryPath";
}


# throws Exception
sub getSubStores {
    my ($self) = @_;
    return $self->SUPER::getSubStores(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSubStores');
    die "abstract method getSubStores";
}


sub getTagLocation {
    my ($self) = @_;
    return $self->SUPER::getTagLocation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTagLocation');
    die "abstract method getTagLocation";
}


sub getPackageLocation {
    my ($self) = @_;
    return $self->SUPER::getPackageLocation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPackageLocation');
    die "abstract method getPackageLocation";
}


sub getInventoryControl {
    my ($self) = @_;
    return $self->SUPER::getInventoryControl(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInventoryControl');
    die "abstract method getInventoryControl";
}


sub getContextConfigurationInterface {
    my ($self) = @_;
    return $self->SUPER::getContextConfigurationInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getContextConfigurationInterface');
    die "abstract method getContextConfigurationInterface";
}


sub setContextConfigurationInterface {
    my ($self, $contextConfigurationInterface) = @_;
    return $self->SUPER::setContextConfigurationInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::context::configuration::ContextConfigurationInterface'))) && __PACKAGE__->can('SUPER::setContextConfigurationInterface');
    die "abstract method setContextConfigurationInterface";
}


sub getFtp {
    my ($self) = @_;
    return $self->SUPER::getFtp(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFtp');
    die "abstract method getFtp";
}


sub getFtpPath {
    my ($self) = @_;
    return $self->SUPER::getFtpPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFtpPath');
    die "abstract method getFtpPath";
}


sub getFtpUserName {
    my ($self) = @_;
    return $self->SUPER::getFtpUserName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFtpUserName');
    die "abstract method getFtpUserName";
}


sub getFtpPassword {
    my ($self) = @_;
    return $self->SUPER::getFtpPassword(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFtpPassword');
    die "abstract method getFtpPassword";
}


sub getTestFtp {
    my ($self) = @_;
    return $self->SUPER::getTestFtp(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestFtp');
    die "abstract method getTestFtp";
}


sub getTestFtpPath {
    my ($self) = @_;
    return $self->SUPER::getTestFtpPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestFtpPath');
    die "abstract method getTestFtpPath";
}


sub getTestFtpUserName {
    my ($self) = @_;
    return $self->SUPER::getTestFtpUserName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestFtpUserName');
    die "abstract method getTestFtpUserName";
}


sub getTestFtpPassword {
    my ($self) = @_;
    return $self->SUPER::getTestFtpPassword(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestFtpPassword');
    die "abstract method getTestFtpPassword";
}


sub getTimeCreated {
    my ($self) = @_;
    return $self->SUPER::getTimeCreated(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTimeCreated');
    die "abstract method getTimeCreated";
}


sub getLastModified {
    my ($self) = @_;
    return $self->SUPER::getLastModified(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLastModified');
    die "abstract method getLastModified";
}


sub setName {
    my ($self, $value) = @_;
    return $self->SUPER::setName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setName');
    die "abstract method setName";
}


sub setBasketName {
    my ($self, $value) = @_;
    return $self->SUPER::setBasketName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setBasketName');
    die "abstract method setBasketName";
}


sub setHomeHostName {
    my ($self, $value) = @_;
    return $self->SUPER::setHomeHostName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHomeHostName');
    die "abstract method setHomeHostName";
}


# throws Exception
sub setHomeHostNamePath {
    my ($self, $value) = @_;
    return $self->SUPER::setHomeHostNamePath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHomeHostNamePath');
    die "abstract method setHomeHostNamePath";
}


sub setHostName {
    my ($self, $value) = @_;
    return $self->SUPER::setHostName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHostName');
    die "abstract method setHostName";
}


# throws Exception
sub setHostNamePath {
    my ($self, $value) = @_;
    return $self->SUPER::setHostNamePath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHostNamePath');
    die "abstract method setHostNamePath";
}


sub setTestHomeHostName {
    my ($self, $value) = @_;
    return $self->SUPER::setTestHomeHostName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTestHomeHostName');
    die "abstract method setTestHomeHostName";
}


# throws Exception
sub setTestHomeHostNamePath {
    my ($self, $value) = @_;
    return $self->SUPER::setTestHomeHostNamePath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTestHomeHostNamePath');
    die "abstract method setTestHomeHostNamePath";
}


sub setTestHostName {
    my ($self, $value) = @_;
    return $self->SUPER::setTestHostName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTestHostName');
    die "abstract method setTestHostName";
}


# throws Exception
sub setTestHostNamePath {
    my ($self, $value) = @_;
    return $self->SUPER::setTestHostNamePath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTestHostNamePath');
    die "abstract method setTestHostNamePath";
}


# throws Exception
sub setImagePath {
    my ($self, $value) = @_;
    return $self->SUPER::setImagePath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setImagePath');
    die "abstract method setImagePath";
}


# throws Exception
sub setStaticPath {
    my ($self, $value) = @_;
    return $self->SUPER::setStaticPath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStaticPath');
    die "abstract method setStaticPath";
}


# throws Exception
sub setCategoryPath {
    my ($self, $value) = @_;
    return $self->SUPER::setCategoryPath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCategoryPath');
    die "abstract method setCategoryPath";
}


sub setPackageLocation {
    my ($self, $value) = @_;
    return $self->SUPER::setPackageLocation(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPackageLocation');
    die "abstract method setPackageLocation";
}


sub setInventoryControl {
    my ($self, $value) = @_;
    return $self->SUPER::setInventoryControl(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setInventoryControl');
    die "abstract method setInventoryControl";
}


sub setFtp {
    my ($self, $value) = @_;
    return $self->SUPER::setFtp(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFtp');
    die "abstract method setFtp";
}


# throws Exception
sub setFtpPath {
    my ($self, $value) = @_;
    return $self->SUPER::setFtpPath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFtpPath');
    die "abstract method setFtpPath";
}


sub setFtpUserName {
    my ($self, $value) = @_;
    return $self->SUPER::setFtpUserName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFtpUserName');
    die "abstract method setFtpUserName";
}


sub setFtpPassword {
    my ($self, $value) = @_;
    return $self->SUPER::setFtpPassword(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFtpPassword');
    die "abstract method setFtpPassword";
}


sub setTestFtp {
    my ($self, $value) = @_;
    return $self->SUPER::setTestFtp(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTestFtp');
    die "abstract method setTestFtp";
}


# throws Exception
sub setTestFtpPath {
    my ($self, $value) = @_;
    return $self->SUPER::setTestFtpPath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTestFtpPath');
    die "abstract method setTestFtpPath";
}


sub setTestFtpUserName {
    my ($self, $value) = @_;
    return $self->SUPER::setTestFtpUserName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTestFtpUserName');
    die "abstract method setTestFtpUserName";
}


sub setTestFtpPassword {
    my ($self, $value) = @_;
    return $self->SUPER::setTestFtpPassword(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTestFtpPassword');
    die "abstract method setTestFtpPassword";
}


sub setTimeCreated {
    my ($self, $value) = @_;
    return $self->SUPER::setTimeCreated(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTimeCreated');
    die "abstract method setTimeCreated";
}


sub setLastModified {
    my ($self, $value) = @_;
    return $self->SUPER::setLastModified(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLastModified');
    die "abstract method setLastModified";
}


# throws Exception
sub install {
    my ($self, $current, $total) = @_;
    return $self->SUPER::install(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::install');
    die "abstract method install";
}

# lazy: use org::allbinary::business::context::configuration::ContextConfigurationInterface ();
use org::allbinary::data::tables::TableMappingInterface ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

