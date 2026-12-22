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

package views::admin::payment::gateway::PaymentGatewayViewAbstract;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite';


sub _init_fields {
    my ($self) = @_;
    $self->{paymentGatewayPrimaryKey} = undef unless exists $self->{paymentGatewayPrimaryKey};
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->getFormData($self->getPageContext()->getRequest());
    return $self;
}


sub getFormData {
    my ($self, $request) = @_;
    return $self->SUPER::getFormData(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getFormData');
        my $storeName = $self->getWeblisketSession()->getStoreName();
        my $gatewayName = $request->getParameter(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'NAME'))));
        $self->setPaymentGatewayPrimaryKey(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey'))->new($storeName, $gatewayName));
}


sub getPaymentGatewayPrimaryKey {
    my ($self) = @_;
    return $self->SUPER::getPaymentGatewayPrimaryKey(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPaymentGatewayPrimaryKey');
        return $self->{paymentGatewayPrimaryKey};
}


sub setPaymentGatewayPrimaryKey {
    my ($self, $paymentGatewayPrimaryKey) = @_;
    return $self->SUPER::setPaymentGatewayPrimaryKey(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey'))) && __PACKAGE__->can('SUPER::setPaymentGatewayPrimaryKey');
        $self->{paymentGatewayPrimaryKey} = $paymentGatewayPrimaryKey;
}

use java::lang::Object ();
# use javax::servlet::http::HttpServletRequest ();
use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey ();
use org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();

1;

