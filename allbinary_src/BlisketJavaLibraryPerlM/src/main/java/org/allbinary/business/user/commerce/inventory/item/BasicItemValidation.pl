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

package org::allbinary::business::user::commerce::inventory::item::BasicItemValidation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::control::validate::Validation';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{MAXWEIGHT} = 14;
    $self->{MAXPRICE} = 14;
    $self->{itemInterface} = undef unless exists $self->{itemInterface};
}


sub new {
    my ($class, $itemInterface) = @_;
    @{$java::lang::Object::jpre{$class}}{'MAXWEIGHT', 'MAXPRICE'} = (0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{itemInterface} = $itemInterface;
    return $self;
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        try {
            if (!defined($self->{itemInterface}->getId()) || length($self->{itemInterface}->getId()) < 1 || length($self->{itemInterface}->getId()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                return 0;
            }
            my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
            if (defined($self->{itemInterface}->getId()) && !($stringValidationUtil->isNumber($self->{itemInterface}->getId()))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getNumber()) || length($self->{itemInterface}->getNumber()) < 1 || length($self->{itemInterface}->getNumber()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                return 0;
            }
            if (defined($self->{itemInterface}->getNumber()) && !($stringValidationUtil->isNumber($self->{itemInterface}->getNumber()))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getInBaskets()) || length($self->{itemInterface}->getInBaskets()) < 1 || length($self->{itemInterface}->getInBaskets()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                return 0;
            }
            if (defined($self->{itemInterface}->getInBaskets()) && !($stringValidationUtil->isNumber($self->{itemInterface}->getInBaskets()))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getWeight()) || length($self->{itemInterface}->getWeight()) < 1 || length($self->{itemInterface}->getWeight()) > $self->{MAXWEIGHT}) {
                return 0;
            }
            if (defined($self->{itemInterface}->getWeight()) && !($stringValidationUtil->isNumber($self->{itemInterface}->getWeight()))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getEnabled()) || length($self->{itemInterface}->getEnabled()) < 1 || length($self->{itemInterface}->getEnabled()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getNewOrUsed()) || length($self->{itemInterface}->getNewOrUsed()) < 1 || length($self->{itemInterface}->getNewOrUsed()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getSummary()) || length($self->{itemInterface}->getSummary()) < 1 || length($self->{itemInterface}->getSummary()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getDescription()) || length($self->{itemInterface}->getDescription()) < 1 || length($self->{itemInterface}->getDescription()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXBLOB // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXBLOB'))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getKeywords()) || length($self->{itemInterface}->getKeywords()) < 1 || length($self->{itemInterface}->getKeywords()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getCategory()) || length($self->{itemInterface}->getCategory()) < 1 || length($self->{itemInterface}->getCategory()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getType()) || length($self->{itemInterface}->getType()) < 1 || length($self->{itemInterface}->getType()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getPrice()) || !($self->{itemInterface}->getPrice()->isValid())) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getCustoms()) || length($self->{itemInterface}->getCustoms()) < 1 || length($self->{itemInterface}->getCustoms()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getDownloads()) || length($self->{itemInterface}->getDownloads()) < 1 || length($self->{itemInterface}->getDownloads()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getGroups()) || length($self->{itemInterface}->getGroups()) < 1 || length($self->{itemInterface}->getGroups()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getOptions()) || length($self->{itemInterface}->getOptions()) < 1 || length($self->{itemInterface}->getOptions()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getPermissions()) || length($self->{itemInterface}->getPermissions()) < 1 || length($self->{itemInterface}->getPermissions()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                return 0;
            }
            if (!defined($self->{itemInterface}->getSpecials()) || length($self->{itemInterface}->getSpecials()) < 1 || length($self->{itemInterface}->getSpecials()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                return 0;
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put("Failed to validate form", $self, $self->{commonStrings}->{IS_VALID}, $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub validationInfo {
    my ($self) = @_;
    return $self->SUPER::validationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validationInfo');
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            if (!defined($self->{itemInterface}->getId()) || length($self->{itemInterface}->getId()) < 1 || length($self->{itemInterface}->getId()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                $stringBuffer->append("Id is invalid. Must be number < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM')) . " and > 0 digits.<br />");
            }
            my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
            if (defined($self->{itemInterface}->getId()) && !($stringValidationUtil->isNumber($self->{itemInterface}->getId()))) {
                $stringBuffer->append("Id is invalid. Must be > 0.<br />");
            }
            if (!defined($self->{itemInterface}->getNumber()) || length($self->{itemInterface}->getNumber()) < 1 || length($self->{itemInterface}->getNumber()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                $stringBuffer->append("Number of items is invalid. Must be number < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM')) . " and > 0 digits.<br />");
            }
            if (defined($self->{itemInterface}->getNumber()) && !($stringValidationUtil->isNumber($self->{itemInterface}->getNumber()))) {
                $stringBuffer->append("Number of items value is not a valid number.<br />");
            }
            if (!defined($self->{itemInterface}->getInBaskets()) || length($self->{itemInterface}->getInBaskets()) < 1 || length($self->{itemInterface}->getInBaskets()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                $stringBuffer->append("Number in baskets is invalid. Must be < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM')) . " and > 0 digits.<br />");
            }
            if (defined($self->{itemInterface}->getInBaskets()) && !($stringValidationUtil->isNumber($self->{itemInterface}->getInBaskets()))) {
                $stringBuffer->append("In Baskets value is not a valid number.<br />");
            }
            if (!defined($self->{itemInterface}->getWeight()) || length($self->{itemInterface}->getWeight()) < 1 || length($self->{itemInterface}->getWeight()) > $self->{MAXWEIGHT}) {
                $stringBuffer->append("Weight value is invalid. Must be < " . $self->{MAXWEIGHT} . " and > 0 digits.<br />");
            }
            if (defined($self->{itemInterface}->getWeight()) && !($stringValidationUtil->isNumber($self->{itemInterface}->getWeight()))) {
                $stringBuffer->append("Weight value is not a valid number.<br />");
            }
            if (!defined($self->{itemInterface}->getEnabled()) || length($self->{itemInterface}->getEnabled()) < 1 || length($self->{itemInterface}->getEnabled()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                $stringBuffer->append("For Sale value is invalid. Must be < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING')) . " and > 0 characters long.<br />");
            }
            if (!defined($self->{itemInterface}->getNewOrUsed()) || length($self->{itemInterface}->getNewOrUsed()) < 1 || length($self->{itemInterface}->getNewOrUsed()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                $stringBuffer->append("New Or Used value is invalid. Must be < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING')) . " and > 0 characters long.<br />");
            }
            if (!defined($self->{itemInterface}->getSummary()) || length($self->{itemInterface}->getSummary()) < 1 || length($self->{itemInterface}->getSummary()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                $stringBuffer->append("Summary value is invalid. Must be < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING')) . " and > 0 characters long.<br />");
            }
            if (!defined($self->{itemInterface}->getDescription()) || length($self->{itemInterface}->getDescription()) < 1 || length($self->{itemInterface}->getDescription()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXBLOB // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXBLOB'))) {
                $stringBuffer->append("Description value is invalid. Must be < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXBLOB // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXBLOB')) . " and > 0 characters long.<br />");
            }
            if (!defined($self->{itemInterface}->getKeywords()) || length($self->{itemInterface}->getKeywords()) < 1 || length($self->{itemInterface}->getKeywords()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                $stringBuffer->append("Keywords value is invalid. Must be < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING')) . " and > 0 characters long.<br />");
            }
            if (!defined($self->{itemInterface}->getCategory()) || length($self->{itemInterface}->getCategory()) < 1 || length($self->{itemInterface}->getCategory()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                $stringBuffer->append("Category value is invalid. Must be < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING')) . " and > 0 characters long.<br />");
            }
            if (!defined($self->{itemInterface}->getType()) || length($self->{itemInterface}->getType()) < 1 || length($self->{itemInterface}->getType()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                $stringBuffer->append("Type value is invalid. Must be < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING')) . " and > 0 characters long.<br />");
            }
            if (!defined($self->{itemInterface}->getPrice()) || !($self->{itemInterface}->getPrice()->isValid())) {
                $stringBuffer->append("Price value is invalid. Must be < " . $self->{MAXPRICE} . " and > 0 in length.<br />");
            }
            if (!defined($self->{itemInterface}->getCustoms()) || length($self->{itemInterface}->getCustoms()) < 1 || length($self->{itemInterface}->getCustoms()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                $stringBuffer->append("Custom items value is invalid. Must be number < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM')) . " and > 0 digits.<br />");
            }
            if (!defined($self->{itemInterface}->getDownloads()) || length($self->{itemInterface}->getDownloads()) < 1 || length($self->{itemInterface}->getDownloads()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                $stringBuffer->append("Downloadable item value is invalid. Must be number < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM')) . " and > 0 digits.<br />");
            }
            if (!defined($self->{itemInterface}->getGroups()) || length($self->{itemInterface}->getGroups()) < 1 || length($self->{itemInterface}->getGroups()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                $stringBuffer->append("Group item value is invalid. Must be number < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM')) . " and > 0 digits.<br />");
            }
            if (!defined($self->{itemInterface}->getOptions()) || length($self->{itemInterface}->getOptions()) < 1 || length($self->{itemInterface}->getOptions()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                $stringBuffer->append("Option item value is invalid. Must be number < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM')) . " and > 0 digits.<br />");
            }
            if (!defined($self->{itemInterface}->getPermissions()) || length($self->{itemInterface}->getPermissions()) < 1 || length($self->{itemInterface}->getPermissions()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                $stringBuffer->append("Permission item value is invalid. Must be number < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM')) . " and > 0 digits.<br />");
            }
            if (!defined($self->{itemInterface}->getSpecials()) || length($self->{itemInterface}->getSpecials()) < 1 || length($self->{itemInterface}->getSpecials()) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                $stringBuffer->append("Special item value is invalid. Must be number < " . ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM')) . " and > 0 digits.<br />");
            }
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put("Failed to generate validation error info", $self, "validationInfo()", $e);
            }
            return "Error Validating Form";
            } else { die $jexception; }}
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

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlData ();
use org::allbinary::logic::control::validate::Validation ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

