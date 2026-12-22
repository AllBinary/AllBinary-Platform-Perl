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

package views::admin::payment::gateways::SelectNewView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::admin::payment::gateway::PaymentGatewayViewAbstract';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub view {
    my ($self) = @_;
    return $self->SUPER::view(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::view');
        try {
            my $paymentGatewayEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'))->getInstance();
            my $existingGateways = $paymentGatewayEntityInterface->findPaymentTypeVectorByStore($self->getPaymentGatewayPrimaryKey()->getStoreName());
            my $allGatewaysLessExisting = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil'))->getInstance()->difference($existingGateways);
            return 'views::admin::payment::gateways::PaymentGatewaysView'->new($self->getTransformInfoInterface(), $allGatewaysLessExisting)->view();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "view", $e);
            }
            die $e;
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil ();
# lazy: use org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory ();
# lazy: use org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use views::admin::payment::gateway::PaymentGatewayViewAbstract ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use views::admin::payment::gateways::PaymentGatewaysView ();

1;

