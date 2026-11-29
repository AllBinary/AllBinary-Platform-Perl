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

package views::generic::order::ValidationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::generic::order::OrderView','org::allbinary::logic::control::validate::ValidationComponentInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        try {
            my $valid = 1;
            if (java::lang::Object::jsame($self->{order}->isIdValid(), 0)
            ) {
                return 0;
            } else {
                $self->{orderHistory} = 'org::allbinary::business::user::commerce::inventory::order::OrderHistoryFactory'->getInstance($self->{order}->getId());
                if (!defined($self->{orderHistory}) || java::lang::Object::jsame($self->{orderHistory}->isValid(), 0)
            ) {
                    return 0;
                }
                my $orderItems = 'org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity'->new();
                $self->{basketReview} = $orderItems->getBasketReview($self->{order}->getId());
                if (!defined($self->{basketReview}) || java::lang::Object::jsame($self->{basketReview}->isValid(), 0)
            ) {
                    return 0;
                }
            }
            return $valid;
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Failed to validate form", $self, $self->{commonStrings}->{IS_VALID}, $e);
            }
            return 0;
        }
}


sub validationInfo {
    my ($self) = @_;
    return $self->SUPER::validationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validationInfo');
        try {
            my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
            if (java::lang::Object::jsame($self->{order}->isIdValid(), 0)
            ) {
                $stringBuffer->append($self->{order}->getIdValidationInfo());
            } else {
                $self->{orderHistory} = 'org::allbinary::business::user::commerce::inventory::order::OrderHistoryFactory'->getInstance($self->{order}->getId());
                if (!defined($self->{orderHistory}) || java::lang::Object::jsame($self->{orderHistory}->isValid(), 0)
            ) {
                    $stringBuffer->append("Order History data error for: ");
                    $stringBuffer->append($self->{order}->getId());
                    $stringBuffer->append("<br />");
                }
                my $orderItems = 'org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity'->new();
                $self->{basketReview} = $orderItems->getBasketReview($self->{order}->getId());
                if (!defined($self->{basketReview})) {
                    $stringBuffer->append("Order Items data error - does not exist for: ");
                    $stringBuffer->append($self->{order}->getId());
                    $stringBuffer->append("<br />");
                } elsif (java::lang::Object::jsame($self->{basketReview}->isValid(), 0)
            ) {
                    $stringBuffer->append("Order Items data error - not valid for: ");
                    $stringBuffer->append($self->{order}->getId());
                    $stringBuffer->append("<br />");
                }
            }
            return java::lang::Object::jstring($stringBuffer);
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Failed to generate validation error info", $self, "validationInfo()", $e);
            }
            return "Error Validating Form";
        }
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


# throws Exception
sub getTransformInfoInterface {
    my ($self) = @_;
    return $self->SUPER::getTransformInfoInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransformInfoInterface');
        return $self->SUPER::getTransformInfoInterface();
}

use java::lang::Object ();
use org::allbinary::business::user::commerce::inventory::order::OrderHistoryFactory ();
use org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::validate::ValidationComponentInterface ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use org::w3c::dom::Document ();
use org::w3c::dom::Node ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use views::generic::order::OrderView ();

1;

