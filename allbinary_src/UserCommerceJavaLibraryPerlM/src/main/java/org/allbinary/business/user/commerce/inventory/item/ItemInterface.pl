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
package org::allbinary::business::user::commerce::inventory::item::ItemInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::TableMappingInterface';



sub setId {
    my ($self, $itemId) = @_;
    return $self->SUPER::setId(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setId');
    die "abstract method setId";
}


sub setNumber {
    my ($self, $number) = @_;
    return $self->SUPER::setNumber(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setNumber');
    die "abstract method setNumber";
}


sub setInBaskets {
    my ($self, $value) = @_;
    return $self->SUPER::setInBaskets(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setInBaskets');
    die "abstract method setInBaskets";
}


sub setWeight {
    my ($self, $value) = @_;
    return $self->SUPER::setWeight(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setWeight');
    die "abstract method setWeight";
}


sub setEnabled {
    my ($self, $value) = @_;
    return $self->SUPER::setEnabled(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setEnabled');
    die "abstract method setEnabled";
}


sub setNewOrUsed {
    my ($self, $value) = @_;
    return $self->SUPER::setNewOrUsed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setNewOrUsed');
    die "abstract method setNewOrUsed";
}


sub setSummary {
    my ($self, $value) = @_;
    return $self->SUPER::setSummary(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSummary');
    die "abstract method setSummary";
}


sub setDistributor {
    my ($self, $value) = @_;
    return $self->SUPER::setDistributor(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDistributor');
    die "abstract method setDistributor";
}


sub setIdUsedByDistributor {
    my ($self, $value) = @_;
    return $self->SUPER::setIdUsedByDistributor(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setIdUsedByDistributor');
    die "abstract method setIdUsedByDistributor";
}


sub setProducedBy {
    my ($self, $value) = @_;
    return $self->SUPER::setProducedBy(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setProducedBy');
    die "abstract method setProducedBy";
}


sub setProductionDate {
    my ($self, $value) = @_;
    return $self->SUPER::setProductionDate(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setProductionDate');
    die "abstract method setProductionDate";
}


sub setStartProductionDate {
    my ($self, $value) = @_;
    return $self->SUPER::setStartProductionDate(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStartProductionDate');
    die "abstract method setStartProductionDate";
}


sub setDescription {
    my ($self, $value) = @_;
    return $self->SUPER::setDescription(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDescription');
    die "abstract method setDescription";
}


sub setKeywords {
    my ($self, $value) = @_;
    return $self->SUPER::setKeywords(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setKeywords');
    die "abstract method setKeywords";
}


sub setCategory {
    my ($self, $value) = @_;
    return $self->SUPER::setCategory(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCategory');
    die "abstract method setCategory";
}


sub setType {
    my ($self, $value) = @_;
    return $self->SUPER::setType(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setType');
    die "abstract method setType";
}


sub setSmallImage {
    my ($self, $value) = @_;
    return $self->SUPER::setSmallImage(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSmallImage');
    die "abstract method setSmallImage";
}


sub setMediumImage {
    my ($self, $value) = @_;
    return $self->SUPER::setMediumImage(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMediumImage');
    die "abstract method setMediumImage";
}


sub setLargeImage {
    my ($self, $value) = @_;
    return $self->SUPER::setLargeImage(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLargeImage');
    die "abstract method setLargeImage";
}


sub setTimeEntered {
    my ($self, $value) = @_;
    return $self->SUPER::setTimeEntered(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTimeEntered');
    die "abstract method setTimeEntered";
}


sub setLastModified {
    my ($self, $value) = @_;
    return $self->SUPER::setLastModified(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLastModified');
    die "abstract method setLastModified";
}


sub setPrice {
    my ($self, $value) = @_;
    return $self->SUPER::setPrice(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::commerce::money::Money'))) && __PACKAGE__->can('SUPER::setPrice');
    die "abstract method setPrice";
}


sub setComment {
    my ($self, $value) = @_;
    return $self->SUPER::setComment(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setComment');
    die "abstract method setComment";
}


sub setCustoms {
    my ($self, $value) = @_;
    return $self->SUPER::setCustoms(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCustoms');
    die "abstract method setCustoms";
}


sub setDownloads {
    my ($self, $value) = @_;
    return $self->SUPER::setDownloads(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDownloads');
    die "abstract method setDownloads";
}


sub setGroups {
    my ($self, $value) = @_;
    return $self->SUPER::setGroups(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setGroups');
    die "abstract method setGroups";
}


sub setOptions {
    my ($self, $value) = @_;
    return $self->SUPER::setOptions(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setOptions');
    die "abstract method setOptions";
}


sub setPermissions {
    my ($self, $value) = @_;
    return $self->SUPER::setPermissions(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPermissions');
    die "abstract method setPermissions";
}


sub setSpecials {
    my ($self, $value) = @_;
    return $self->SUPER::setSpecials(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSpecials');
    die "abstract method setSpecials";
}


sub getId {
    my ($self) = @_;
    return $self->SUPER::getId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getId');
    die "abstract method getId";
}


sub getNumber {
    my ($self) = @_;
    return $self->SUPER::getNumber(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getNumber');
    die "abstract method getNumber";
}


sub getInBaskets {
    my ($self) = @_;
    return $self->SUPER::getInBaskets(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInBaskets');
    die "abstract method getInBaskets";
}


sub getWeight {
    my ($self) = @_;
    return $self->SUPER::getWeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWeight');
    die "abstract method getWeight";
}


sub getEnabled {
    my ($self) = @_;
    return $self->SUPER::getEnabled(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getEnabled');
    die "abstract method getEnabled";
}


sub getNewOrUsed {
    my ($self) = @_;
    return $self->SUPER::getNewOrUsed(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getNewOrUsed');
    die "abstract method getNewOrUsed";
}


sub getSummary {
    my ($self) = @_;
    return $self->SUPER::getSummary(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSummary');
    die "abstract method getSummary";
}


sub getDistributor {
    my ($self) = @_;
    return $self->SUPER::getDistributor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDistributor');
    die "abstract method getDistributor";
}


sub getIdUsedByDistributor {
    my ($self) = @_;
    return $self->SUPER::getIdUsedByDistributor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getIdUsedByDistributor');
    die "abstract method getIdUsedByDistributor";
}


sub getProducedBy {
    my ($self) = @_;
    return $self->SUPER::getProducedBy(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getProducedBy');
    die "abstract method getProducedBy";
}


sub getProductionDate {
    my ($self) = @_;
    return $self->SUPER::getProductionDate(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getProductionDate');
    die "abstract method getProductionDate";
}


sub getStartProductionDate {
    my ($self) = @_;
    return $self->SUPER::getStartProductionDate(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStartProductionDate');
    die "abstract method getStartProductionDate";
}


sub getDescription {
    my ($self) = @_;
    return $self->SUPER::getDescription(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDescription');
    die "abstract method getDescription";
}


sub getKeywords {
    my ($self) = @_;
    return $self->SUPER::getKeywords(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getKeywords');
    die "abstract method getKeywords";
}


sub getCategory {
    my ($self) = @_;
    return $self->SUPER::getCategory(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCategory');
    die "abstract method getCategory";
}


sub getType {
    my ($self) = @_;
    return $self->SUPER::getType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getType');
    die "abstract method getType";
}


sub getSmallImage {
    my ($self) = @_;
    return $self->SUPER::getSmallImage(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSmallImage');
    die "abstract method getSmallImage";
}


sub getMediumImage {
    my ($self) = @_;
    return $self->SUPER::getMediumImage(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMediumImage');
    die "abstract method getMediumImage";
}


sub getLargeImage {
    my ($self) = @_;
    return $self->SUPER::getLargeImage(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLargeImage');
    die "abstract method getLargeImage";
}


sub getTimeEntered {
    my ($self) = @_;
    return $self->SUPER::getTimeEntered(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTimeEntered');
    die "abstract method getTimeEntered";
}


sub getLastModified {
    my ($self) = @_;
    return $self->SUPER::getLastModified(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLastModified');
    die "abstract method getLastModified";
}


sub getPrice {
    my ($self) = @_;
    return $self->SUPER::getPrice(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPrice');
    die "abstract method getPrice";
}


sub getComment {
    my ($self) = @_;
    return $self->SUPER::getComment(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getComment');
    die "abstract method getComment";
}


sub getCustoms {
    my ($self) = @_;
    return $self->SUPER::getCustoms(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCustoms');
    die "abstract method getCustoms";
}


sub getDownloads {
    my ($self) = @_;
    return $self->SUPER::getDownloads(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDownloads');
    die "abstract method getDownloads";
}


sub getGroups {
    my ($self) = @_;
    return $self->SUPER::getGroups(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGroups');
    die "abstract method getGroups";
}


sub getOptions {
    my ($self) = @_;
    return $self->SUPER::getOptions(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getOptions');
    die "abstract method getOptions";
}


sub getPermissions {
    my ($self) = @_;
    return $self->SUPER::getPermissions(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPermissions');
    die "abstract method getPermissions";
}


sub getSpecials {
    my ($self) = @_;
    return $self->SUPER::getSpecials(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecials');
    die "abstract method getSpecials";
}


sub getTotal {
    my ($self) = @_;
    return $self->SUPER::getTotal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTotal');
    die "abstract method getTotal";
}

# lazy: use org::allbinary::business::user::commerce::money::Money ();
use org::allbinary::data::tables::TableMappingInterface ();

1;

