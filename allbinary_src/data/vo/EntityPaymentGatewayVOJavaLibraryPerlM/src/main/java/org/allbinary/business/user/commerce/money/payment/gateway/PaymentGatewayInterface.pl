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
package org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::TableMappingInterface';



sub getEnable {
    my ($self) = @_;
    return $self->SUPER::getEnable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getEnable');
    die "abstract method getEnable";
}


sub getStoreName {
    my ($self) = @_;
    return $self->SUPER::getStoreName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStoreName');
    die "abstract method getStoreName";
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
    die "abstract method getName";
}


sub getPaymentMethod {
    my ($self) = @_;
    return $self->SUPER::getPaymentMethod(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPaymentMethod');
    die "abstract method getPaymentMethod";
}


sub getMode {
    my ($self) = @_;
    return $self->SUPER::getMode(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMode');
    die "abstract method getMode";
}


sub getTestProtocol {
    my ($self) = @_;
    return $self->SUPER::getTestProtocol(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestProtocol');
    die "abstract method getTestProtocol";
}


sub getTestServer {
    my ($self) = @_;
    return $self->SUPER::getTestServer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestServer');
    die "abstract method getTestServer";
}


sub getTestPort {
    my ($self) = @_;
    return $self->SUPER::getTestPort(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestPort');
    die "abstract method getTestPort";
}


sub getTestPath {
    my ($self) = @_;
    return $self->SUPER::getTestPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestPath');
    die "abstract method getTestPath";
}


sub getServerProtocol {
    my ($self) = @_;
    return $self->SUPER::getServerProtocol(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getServerProtocol');
    die "abstract method getServerProtocol";
}


sub getServer {
    my ($self) = @_;
    return $self->SUPER::getServer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getServer');
    die "abstract method getServer";
}


sub getServerPort {
    my ($self) = @_;
    return $self->SUPER::getServerPort(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getServerPort');
    die "abstract method getServerPort";
}


sub getServerPath {
    my ($self) = @_;
    return $self->SUPER::getServerPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getServerPath');
    die "abstract method getServerPath";
}


sub getUserName {
    my ($self) = @_;
    return $self->SUPER::getUserName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getUserName');
    die "abstract method getUserName";
}


sub getPassword {
    my ($self) = @_;
    return $self->SUPER::getPassword(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPassword');
    die "abstract method getPassword";
}


sub getProxyProtocol {
    my ($self) = @_;
    return $self->SUPER::getProxyProtocol(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getProxyProtocol');
    die "abstract method getProxyProtocol";
}


sub getProxyServer {
    my ($self) = @_;
    return $self->SUPER::getProxyServer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getProxyServer');
    die "abstract method getProxyServer";
}


sub getProxyPath {
    my ($self) = @_;
    return $self->SUPER::getProxyPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getProxyPath');
    die "abstract method getProxyPath";
}


sub getProxyPort {
    my ($self) = @_;
    return $self->SUPER::getProxyPort(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getProxyPort');
    die "abstract method getProxyPort";
}


sub getProxyUserName {
    my ($self) = @_;
    return $self->SUPER::getProxyUserName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getProxyUserName');
    die "abstract method getProxyUserName";
}


sub getProxyPassword {
    my ($self) = @_;
    return $self->SUPER::getProxyPassword(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getProxyPassword');
    die "abstract method getProxyPassword";
}


sub getTimeout {
    my ($self) = @_;
    return $self->SUPER::getTimeout(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTimeout');
    die "abstract method getTimeout";
}


sub getProxyTimeout {
    my ($self) = @_;
    return $self->SUPER::getProxyTimeout(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getProxyTimeout');
    die "abstract method getProxyTimeout";
}


sub getSpecial1 {
    my ($self) = @_;
    return $self->SUPER::getSpecial1(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecial1');
    die "abstract method getSpecial1";
}


sub getSpecial2 {
    my ($self) = @_;
    return $self->SUPER::getSpecial2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecial2');
    die "abstract method getSpecial2";
}


sub getSpecial3 {
    my ($self) = @_;
    return $self->SUPER::getSpecial3(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecial3');
    die "abstract method getSpecial3";
}


sub getSpecial4 {
    my ($self) = @_;
    return $self->SUPER::getSpecial4(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecial4');
    die "abstract method getSpecial4";
}


sub getSpecial5 {
    my ($self) = @_;
    return $self->SUPER::getSpecial5(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecial5');
    die "abstract method getSpecial5";
}


sub getSpecial6 {
    my ($self) = @_;
    return $self->SUPER::getSpecial6(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecial6');
    die "abstract method getSpecial6";
}


sub getSpecial7 {
    my ($self) = @_;
    return $self->SUPER::getSpecial7(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecial7');
    die "abstract method getSpecial7";
}


sub getSpecial8 {
    my ($self) = @_;
    return $self->SUPER::getSpecial8(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecial8');
    die "abstract method getSpecial8";
}


sub getSpecial9 {
    my ($self) = @_;
    return $self->SUPER::getSpecial9(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecial9');
    die "abstract method getSpecial9";
}


sub getLastModified {
    my ($self) = @_;
    return $self->SUPER::getLastModified(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLastModified');
    die "abstract method getLastModified";
}


sub getTimeEntered {
    my ($self) = @_;
    return $self->SUPER::getTimeEntered(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTimeEntered');
    die "abstract method getTimeEntered";
}


sub setEnable {
    my ($self, $value) = @_;
    return $self->SUPER::setEnable(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setEnable');
    die "abstract method setEnable";
}


sub setStoreName {
    my ($self, $value) = @_;
    return $self->SUPER::setStoreName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStoreName');
    die "abstract method setStoreName";
}


sub setName {
    my ($self, $value) = @_;
    return $self->SUPER::setName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setName');
    die "abstract method setName";
}


sub setPaymentMethod {
    my ($self, $value) = @_;
    return $self->SUPER::setPaymentMethod(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPaymentMethod');
    die "abstract method setPaymentMethod";
}


sub setMode {
    my ($self, $value) = @_;
    return $self->SUPER::setMode(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMode');
    die "abstract method setMode";
}


sub setTestProtocol {
    my ($self, $value) = @_;
    return $self->SUPER::setTestProtocol(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTestProtocol');
    die "abstract method setTestProtocol";
}


sub setTestServer {
    my ($self, $value) = @_;
    return $self->SUPER::setTestServer(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTestServer');
    die "abstract method setTestServer";
}


sub setTestPort {
    my ($self, $value) = @_;
    return $self->SUPER::setTestPort(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTestPort');
    die "abstract method setTestPort";
}


sub setTestPath {
    my ($self, $value) = @_;
    return $self->SUPER::setTestPath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTestPath');
    die "abstract method setTestPath";
}


sub setServerProtocol {
    my ($self, $value) = @_;
    return $self->SUPER::setServerProtocol(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setServerProtocol');
    die "abstract method setServerProtocol";
}


sub setServer {
    my ($self, $value) = @_;
    return $self->SUPER::setServer(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setServer');
    die "abstract method setServer";
}


sub setServerPort {
    my ($self, $value) = @_;
    return $self->SUPER::setServerPort(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setServerPort');
    die "abstract method setServerPort";
}


sub setServerPath {
    my ($self, $value) = @_;
    return $self->SUPER::setServerPath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setServerPath');
    die "abstract method setServerPath";
}


sub setUserName {
    my ($self, $value) = @_;
    return $self->SUPER::setUserName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setUserName');
    die "abstract method setUserName";
}


sub setPassword {
    my ($self, $value) = @_;
    return $self->SUPER::setPassword(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPassword');
    die "abstract method setPassword";
}


sub setProxyProtocol {
    my ($self, $value) = @_;
    return $self->SUPER::setProxyProtocol(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setProxyProtocol');
    die "abstract method setProxyProtocol";
}


sub setProxyServer {
    my ($self, $value) = @_;
    return $self->SUPER::setProxyServer(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setProxyServer');
    die "abstract method setProxyServer";
}


sub setProxyPath {
    my ($self, $value) = @_;
    return $self->SUPER::setProxyPath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setProxyPath');
    die "abstract method setProxyPath";
}


sub setProxyPort {
    my ($self, $value) = @_;
    return $self->SUPER::setProxyPort(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setProxyPort');
    die "abstract method setProxyPort";
}


sub setProxyUserName {
    my ($self, $value) = @_;
    return $self->SUPER::setProxyUserName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setProxyUserName');
    die "abstract method setProxyUserName";
}


sub setProxyPassword {
    my ($self, $value) = @_;
    return $self->SUPER::setProxyPassword(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setProxyPassword');
    die "abstract method setProxyPassword";
}


sub setTimeout {
    my ($self, $value) = @_;
    return $self->SUPER::setTimeout(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTimeout');
    die "abstract method setTimeout";
}


sub setProxyTimeout {
    my ($self, $value) = @_;
    return $self->SUPER::setProxyTimeout(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setProxyTimeout');
    die "abstract method setProxyTimeout";
}


sub setSpecial1 {
    my ($self, $value) = @_;
    return $self->SUPER::setSpecial1(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSpecial1');
    die "abstract method setSpecial1";
}


sub setSpecial2 {
    my ($self, $value) = @_;
    return $self->SUPER::setSpecial2(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSpecial2');
    die "abstract method setSpecial2";
}


sub setSpecial3 {
    my ($self, $value) = @_;
    return $self->SUPER::setSpecial3(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSpecial3');
    die "abstract method setSpecial3";
}


sub setSpecial4 {
    my ($self, $value) = @_;
    return $self->SUPER::setSpecial4(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSpecial4');
    die "abstract method setSpecial4";
}


sub setSpecial5 {
    my ($self, $value) = @_;
    return $self->SUPER::setSpecial5(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSpecial5');
    die "abstract method setSpecial5";
}


sub setSpecial6 {
    my ($self, $value) = @_;
    return $self->SUPER::setSpecial6(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSpecial6');
    die "abstract method setSpecial6";
}


sub setSpecial7 {
    my ($self, $value) = @_;
    return $self->SUPER::setSpecial7(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSpecial7');
    die "abstract method setSpecial7";
}


sub setSpecial8 {
    my ($self, $value) = @_;
    return $self->SUPER::setSpecial8(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSpecial8');
    die "abstract method setSpecial8";
}


sub setSpecial9 {
    my ($self, $value) = @_;
    return $self->SUPER::setSpecial9(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSpecial9');
    die "abstract method setSpecial9";
}


sub setLastModified {
    my ($self, $value) = @_;
    return $self->SUPER::setLastModified(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLastModified');
    die "abstract method setLastModified";
}


sub setTimeEntered {
    my ($self, $value) = @_;
    return $self->SUPER::setTimeEntered(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTimeEntered');
    die "abstract method setTimeEntered";
}


# throws Exception
sub toHashMap {
    my ($self, $isEncrypted) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::toHashMap');
    die "abstract method toHashMap";
}


sub toVector {
    my ($self, $isEncrypted) = @_;
    return $self->SUPER::toVector(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::toVector');
    die "abstract method toVector";
}

use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::data::tables::TableMappingInterface ();

1;

