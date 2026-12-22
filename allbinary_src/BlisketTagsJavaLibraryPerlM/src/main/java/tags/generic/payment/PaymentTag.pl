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

package tags::generic::payment::PaymentTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::StoreValidationTransformTag';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            $self->setName("Basic Payment View");
            $self->setObjectFile("views.generic.payment.ValidationView");
            if (defined($self->getCommand())) {
                if ($self->getCommand()->compareTo(($org::allbinary::business::user::commerce::money::payment::PaymentData::VIEW // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'VIEW'))) == 0 || $self->getCommand()->compareTo(($org::allbinary::business::user::commerce::money::payment::PaymentData::CHANGE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'CHANGE'))) == 0 || $self->getCommand()->compareTo(($org::allbinary::business::user::commerce::money::payment::PaymentData::ADDNEW // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'ADDNEW'))) == 0) {
                } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{INSERT}) == 0) {
                } elsif ($self->getCommand()->compareTo($self->{commonStrings}->{DELETE}) == 0) {
                    return (((($self->{EVAL_BODY_INCLUDE}) & 4294967295) ^ 2147483648) - 2147483648);
                } elsif ($self->getCommand()->compareTo(($org::allbinary::business::user::commerce::money::payment::PaymentData::SELECT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'SELECT'))) == 0) {
                    return (((($self->{EVAL_BODY_INCLUDE}) & 4294967295) ^ 2147483648) - 2147483648);
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', "No Such View Command: " . ($self->getCommand() // 'null'));
                }
                return (((($self->SUPER::doStartTag()) & 4294967295) ^ 2147483648) - 2147483648);
            }
            die java::lang::Throwable::jnew('java::lang::Exception', "Command Null");
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('tags::generic::payment::PaymentTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('tags::generic::payment::PaymentTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use javax::servlet::jsp::JspTagException ();
use org::allbinary::business::user::commerce::money::payment::PaymentData ();
# lazy: use org::allbinary::logic::communication::http::request::AbResponseHandler ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
use tags::StoreValidationTransformTag ();

1;

