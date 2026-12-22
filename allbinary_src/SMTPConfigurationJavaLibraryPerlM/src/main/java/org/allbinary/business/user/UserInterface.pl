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
package org::allbinary::business::user::UserInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::TableMappingInterface','org::allbinary::logic::control::validate::ValidationInterface';



sub setUserName {
    my ($self, $value) = @_;
    return $self->SUPER::setUserName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setUserName');
    die "abstract method setUserName";
}


sub setPrefixName {
    my ($self, $value) = @_;
    return $self->SUPER::setPrefixName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPrefixName');
    die "abstract method setPrefixName";
}


sub setFirstName {
    my ($self, $value) = @_;
    return $self->SUPER::setFirstName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFirstName');
    die "abstract method setFirstName";
}


sub setLastName {
    my ($self, $value) = @_;
    return $self->SUPER::setLastName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLastName');
    die "abstract method setLastName";
}


sub setMiddleName {
    my ($self, $value) = @_;
    return $self->SUPER::setMiddleName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMiddleName');
    die "abstract method setMiddleName";
}


sub setSuffixName {
    my ($self, $value) = @_;
    return $self->SUPER::setSuffixName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSuffixName');
    die "abstract method setSuffixName";
}


sub setCompany {
    my ($self, $value) = @_;
    return $self->SUPER::setCompany(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCompany');
    die "abstract method setCompany";
}


sub setPositionAtCompany {
    my ($self, $value) = @_;
    return $self->SUPER::setPositionAtCompany(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPositionAtCompany');
    die "abstract method setPositionAtCompany";
}


sub setMainEmail {
    my ($self, $value) = @_;
    return $self->SUPER::setMainEmail(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMainEmail');
    die "abstract method setMainEmail";
}


sub setSecondaryEmail {
    my ($self, $value) = @_;
    return $self->SUPER::setSecondaryEmail(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSecondaryEmail');
    die "abstract method setSecondaryEmail";
}


sub setHomePhone {
    my ($self, $value) = @_;
    return $self->SUPER::setHomePhone(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHomePhone');
    die "abstract method setHomePhone";
}


sub setCellPhone {
    my ($self, $value) = @_;
    return $self->SUPER::setCellPhone(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCellPhone');
    die "abstract method setCellPhone";
}


sub setWorkPhone {
    my ($self, $value) = @_;
    return $self->SUPER::setWorkPhone(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setWorkPhone');
    die "abstract method setWorkPhone";
}


sub setOtherContact {
    my ($self, $value) = @_;
    return $self->SUPER::setOtherContact(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setOtherContact');
    die "abstract method setOtherContact";
}


sub setElectronicContact {
    my ($self, $value) = @_;
    return $self->SUPER::setElectronicContact(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setElectronicContact');
    die "abstract method setElectronicContact";
}


sub setFax {
    my ($self, $value) = @_;
    return $self->SUPER::setFax(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFax');
    die "abstract method setFax";
}


sub setRole {
    my ($self, $aRole) = @_;
    return $self->SUPER::setRole(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::role::UserRole'))) && __PACKAGE__->can('SUPER::setRole');
    die "abstract method setRole";
}


sub setEncryption {
    my ($self, $value) = @_;
    return $self->SUPER::setEncryption(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setEncryption');
    die "abstract method setEncryption";
}


sub setSecret {
    my ($self, $value) = @_;
    return $self->SUPER::setSecret(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSecret');
    die "abstract method setSecret";
}


sub setPassword {
    my ($self, $value) = @_;
    return $self->SUPER::setPassword(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPassword');
    die "abstract method setPassword";
}


sub setPermissions {
    my ($self, $value) = @_;
    return $self->SUPER::setPermissions(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPermissions');
    die "abstract method setPermissions";
}


sub enable {
    my ($self) = @_;
    return $self->SUPER::enable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::enable');
    die "abstract method enable";
}


sub setEnable {
    my ($self, $enable) = @_;
    return $self->SUPER::setEnable(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setEnable');
    die "abstract method setEnable";
}


sub getUserName {
    my ($self) = @_;
    return $self->SUPER::getUserName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getUserName');
    die "abstract method getUserName";
}


sub getPrefixName {
    my ($self) = @_;
    return $self->SUPER::getPrefixName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPrefixName');
    die "abstract method getPrefixName";
}


sub getFirstName {
    my ($self) = @_;
    return $self->SUPER::getFirstName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFirstName');
    die "abstract method getFirstName";
}


sub getLastName {
    my ($self) = @_;
    return $self->SUPER::getLastName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLastName');
    die "abstract method getLastName";
}


sub getMiddleName {
    my ($self) = @_;
    return $self->SUPER::getMiddleName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMiddleName');
    die "abstract method getMiddleName";
}


sub getSuffixName {
    my ($self) = @_;
    return $self->SUPER::getSuffixName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSuffixName');
    die "abstract method getSuffixName";
}


sub getCompany {
    my ($self) = @_;
    return $self->SUPER::getCompany(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCompany');
    die "abstract method getCompany";
}


sub getPositionAtCompany {
    my ($self) = @_;
    return $self->SUPER::getPositionAtCompany(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPositionAtCompany');
    die "abstract method getPositionAtCompany";
}


sub getMainEmail {
    my ($self) = @_;
    return $self->SUPER::getMainEmail(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMainEmail');
    die "abstract method getMainEmail";
}


sub getSecondaryEmail {
    my ($self) = @_;
    return $self->SUPER::getSecondaryEmail(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSecondaryEmail');
    die "abstract method getSecondaryEmail";
}


sub getHomePhone {
    my ($self) = @_;
    return $self->SUPER::getHomePhone(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHomePhone');
    die "abstract method getHomePhone";
}


sub getCellPhone {
    my ($self) = @_;
    return $self->SUPER::getCellPhone(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCellPhone');
    die "abstract method getCellPhone";
}


sub getWorkPhone {
    my ($self) = @_;
    return $self->SUPER::getWorkPhone(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWorkPhone');
    die "abstract method getWorkPhone";
}


sub getOtherContact {
    my ($self) = @_;
    return $self->SUPER::getOtherContact(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getOtherContact');
    die "abstract method getOtherContact";
}


sub getElectronicContact {
    my ($self) = @_;
    return $self->SUPER::getElectronicContact(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getElectronicContact');
    die "abstract method getElectronicContact";
}


sub getFax {
    my ($self) = @_;
    return $self->SUPER::getFax(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFax');
    die "abstract method getFax";
}


sub getRole {
    my ($self) = @_;
    return $self->SUPER::getRole(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRole');
    die "abstract method getRole";
}


sub getEncryption {
    my ($self) = @_;
    return $self->SUPER::getEncryption(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getEncryption');
    die "abstract method getEncryption";
}


sub getSecret {
    my ($self) = @_;
    return $self->SUPER::getSecret(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSecret');
    die "abstract method getSecret";
}


sub getPassword {
    my ($self) = @_;
    return $self->SUPER::getPassword(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPassword');
    die "abstract method getPassword";
}


sub getPermissions {
    my ($self) = @_;
    return $self->SUPER::getPermissions(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPermissions');
    die "abstract method getPermissions";
}


sub getUserConfigurationInterface {
    my ($self) = @_;
    return $self->SUPER::getUserConfigurationInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getUserConfigurationInterface');
    die "abstract method getUserConfigurationInterface";
}


sub setUserConfigurationInterface {
    my ($self, $userConfigurationInterface) = @_;
    return $self->SUPER::setUserConfigurationInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::modules::configuration::UserConfigurationInterface'))) && __PACKAGE__->can('SUPER::setUserConfigurationInterface');
    die "abstract method setUserConfigurationInterface";
}


sub toPasswordHashMap {
    my ($self) = @_;
    return $self->SUPER::toPasswordHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toPasswordHashMap');
    die "abstract method toPasswordHashMap";
}


sub validateSession {
    my ($self, $weblisketSession) = @_;
    return $self->SUPER::validateSession(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::communication::http::request::session::WeblisketSessionInterface'))) && __PACKAGE__->can('SUPER::validateSession');
    die "abstract method validateSession";
}


sub updateSession {
    my ($self, $weblisketSession) = @_;
    return $self->SUPER::updateSession(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::communication::http::request::session::WeblisketSessionInterface'))) && __PACKAGE__->can('SUPER::updateSession');
    die "abstract method updateSession";
}


sub isSessionValid {
    my ($self) = @_;
    return $self->SUPER::isSessionValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isSessionValid');
    die "abstract method isSessionValid";
}

use java::util::HashMap ();
# lazy: use org::allbinary::business::user::modules::configuration::UserConfigurationInterface ();
# lazy: use org::allbinary::business::user::role::UserRole ();
use org::allbinary::data::tables::TableMappingInterface ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSessionInterface ();
use org::allbinary::logic::control::validate::ValidationInterface ();

1;

