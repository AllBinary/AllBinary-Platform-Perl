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

package views::admin::payment::gateway::PaymentGatewayComponent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::business::context::modules::storefront::HttpStoreComponentView';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{paymentGatewayInterface} = undef unless exists $self->{paymentGatewayInterface};
}


sub new {
    my ($class, $transformInfoInterface, $paymentGatewayInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{paymentGatewayInterface} = $paymentGatewayInterface;
    return $self;
}


# throws Exception
sub addDomNodeInterfaces {
    my ($self) = @_;
    return $self->SUPER::addDomNodeInterfaces(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addDomNodeInterfaces');
        my $paymentType = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil'))->getInstance()->get($self->{paymentGatewayInterface}->getName());
        my $paymentGatewayDomNodeFactoryInterface = $paymentType->getPaymentGatewayDomNodeFactoryInterface();
        my $domNodeInterface = $paymentGatewayDomNodeFactoryInterface->getInstance($self->{paymentGatewayInterface});
        $self->addDomNodeInterface($domNodeInterface);
}


sub view {
    my ($self) = @_;
    return $self->SUPER::view(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::view');
        try {
            $self->addDomNodeInterfaces();
            return $self->SUPER::view();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to view payment gateway";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "view()", $e);
            }
            return $error;
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::modules::gateway::PaymentGatewayDomNodeFactoryInterface ();
# lazy: use org::allbinary::business::user::commerce::money::payment::types::BasicPaymentType ();
# lazy: use org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil ();
# lazy: use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use views::business::context::modules::storefront::HttpStoreComponentView ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

