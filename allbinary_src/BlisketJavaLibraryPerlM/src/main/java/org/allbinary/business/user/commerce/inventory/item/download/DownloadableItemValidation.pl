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

package org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemValidation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::control::validate::Validation';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{downloadableItem} = undef unless exists $self->{downloadableItem};
}


sub new {
    my ($class, $downloadableItem) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{downloadableItem} = $downloadableItem;
    return $self;
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        try {
            if (!defined($self->{downloadableItem}->getId()) || java::lang::Object::jstring_call($self->{downloadableItem}->getId(), 'length') < 1 || java::lang::Object::jstring_call($self->{downloadableItem}->getId(), 'length') > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                return 0;
            }
            if (defined($self->{downloadableItem}->getId()) && !(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isNumber($self->{downloadableItem}->getId()))) {
                return 0;
            }
            if (!defined($self->{downloadableItem}->getSystem()) || java::lang::Object::jstring_call($self->{downloadableItem}->getSystem(), 'length') < 1 || java::lang::Object::jstring_call($self->{downloadableItem}->getSystem(), 'length') > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                return 0;
            }
            if (!defined($self->{downloadableItem}->getPlatform()) || java::lang::Object::jstring_call($self->{downloadableItem}->getPlatform(), 'length') < 1 || java::lang::Object::jstring_call($self->{downloadableItem}->getPlatform(), 'length') > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                return 0;
            }
            if (!defined($self->{downloadableItem}->getSpecialName()) || java::lang::Object::jstring_call($self->{downloadableItem}->getSpecialName(), 'length') < 0 || java::lang::Object::jstring_call($self->{downloadableItem}->getSpecialName(), 'length') > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                return 0;
            }
            if (!defined($self->{downloadableItem}->getVersion()) || java::lang::Object::jstring_call($self->{downloadableItem}->getVersion(), 'length') < 1 || java::lang::Object::jstring_call($self->{downloadableItem}->getVersion(), 'length') > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                return 0;
            }
            if (!defined($self->{downloadableItem}->getChanges()) || java::lang::Object::jstring_call($self->{downloadableItem}->getChanges(), 'length') < 1 || java::lang::Object::jstring_call($self->{downloadableItem}->getChanges(), 'length') > ($org::allbinary::logic::communication::sql::AbSqlData::MAXBLOB // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXBLOB'))) {
                return 0;
            }
            if (!defined($self->{downloadableItem}->getSize())) {
                return 0;
            } else {
                my $size = java::lang::Object::jstring($self->{downloadableItem}->getSize());
                if (length($size) < 1 || length($size) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                    return 0;
                }
            }
            if (!defined($self->{downloadableItem}->getValidTime())) {
                return 0;
            } else {
                my $size = java::lang::Object::jstring($self->{downloadableItem}->getValidTime());
                if (length($size) < 1 || length($size) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                    return 0;
                }
            }
            if (!defined($self->{downloadableItem}->getRetries())) {
                return 0;
            } else {
                my $size = java::lang::Object::jstring($self->{downloadableItem}->getRetries());
                if (length($size) < 1 || length($size) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                    return 0;
                }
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
            if (!defined($self->{downloadableItem}->getId()) || java::lang::Object::jstring_call($self->{downloadableItem}->getId(), 'length') < 1 || java::lang::Object::jstring_call($self->{downloadableItem}->getId(), 'length') > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                $stringBuffer->append("Id is invalid. Must be number < ");
                $stringBuffer->appendint(($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM')));
                $stringBuffer->append(" and > 0 digits.<br/>");
            }
            if (defined($self->{downloadableItem}->getId()) && !(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isNumber($self->{downloadableItem}->getId()))) {
                $stringBuffer->append("Id is invalid. Must be > 0.<br/>");
            }
            if (!defined($self->{downloadableItem}->getSystem()) || java::lang::Object::jstring_call($self->{downloadableItem}->getSystem(), 'length') < 1 || java::lang::Object::jstring_call($self->{downloadableItem}->getSystem(), 'length') > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                $stringBuffer->append("System value is invalid. Must be < ");
                $stringBuffer->appendint(($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING')));
                $stringBuffer->append(" and > 0 characters long.<br/>");
            }
            if (!defined($self->{downloadableItem}->getPlatform()) || java::lang::Object::jstring_call($self->{downloadableItem}->getPlatform(), 'length') < 1 || java::lang::Object::jstring_call($self->{downloadableItem}->getPlatform(), 'length') > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                $stringBuffer->append("Platform value is invalid. Must be < ");
                $stringBuffer->appendint(($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING')));
                $stringBuffer->append(" and > 0 characters long.<br/>");
            }
            if (!defined($self->{downloadableItem}->getSpecialName()) || java::lang::Object::jstring_call($self->{downloadableItem}->getSpecialName(), 'length') < 0 || java::lang::Object::jstring_call($self->{downloadableItem}->getSpecialName(), 'length') > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                $stringBuffer->append("Special Name value is invalid. Must be < ");
                $stringBuffer->appendint(($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING')));
                $stringBuffer->append(" and > 0 characters long.<br/>");
            }
            if (!defined($self->{downloadableItem}->getVersion()) || java::lang::Object::jstring_call($self->{downloadableItem}->getVersion(), 'length') < 1 || java::lang::Object::jstring_call($self->{downloadableItem}->getVersion(), 'length') > ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING'))) {
                $stringBuffer->append("Version value is invalid. Must be < ");
                $stringBuffer->appendint(($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING')));
                $stringBuffer->append(" and > 0 characters long.<br/>");
            }
            if (!defined($self->{downloadableItem}->getChanges()) || java::lang::Object::jstring_call($self->{downloadableItem}->getChanges(), 'length') < 0 || java::lang::Object::jstring_call($self->{downloadableItem}->getChanges(), 'length') > ($org::allbinary::logic::communication::sql::AbSqlData::MAXBLOB // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXBLOB'))) {
                $stringBuffer->append("Changes value is invalid. Must be < ");
                $stringBuffer->appendint(($org::allbinary::logic::communication::sql::AbSqlData::MAXBLOB // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXBLOB')));
                $stringBuffer->append(" and >= 0 characters long.<br/>");
            }
            if (!defined($self->{downloadableItem}->getSize())) {
                $stringBuffer->append("File Size is null");
            } else {
                my $size = java::lang::Object::jstring($self->{downloadableItem}->getSize());
                if (length($size) < 1 || length($size) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                    $stringBuffer->append("File Size is invalid. Must be number < ");
                    $stringBuffer->appendint(($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM')));
                    $stringBuffer->append(" and > 0 digits.<br/>");
                }
            }
            if (!defined($self->{downloadableItem}->getValidTime())) {
                $stringBuffer->append("Valid Time is null");
            } else {
                my $size = java::lang::Object::jstring($self->{downloadableItem}->getValidTime());
                if (length($size) < 1 || length($size) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                    $stringBuffer->append("Valid Time is invalid. Must be number < ");
                    $stringBuffer->appendint(($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM')));
                    $stringBuffer->append(" and > 0 digits.<br/>");
                }
            }
            if (!defined($self->{downloadableItem}->getRetries())) {
                $stringBuffer->append("Retries is null");
            } else {
                my $size = java::lang::Object::jstring($self->{downloadableItem}->getRetries());
                if (length($size) < 1 || length($size) > ($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM'))) {
                    $stringBuffer->append("Retries is invalid. Must be number < ");
                    $stringBuffer->appendint(($org::allbinary::logic::communication::sql::AbSqlData::MAXNUM // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXNUM')));
                    $stringBuffer->append(" and > 0 digits.<br/>");
                }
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

