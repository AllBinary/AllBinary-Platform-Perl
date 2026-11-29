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
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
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
            my $paymentGatewayEntityInterface = 'org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'->getInstance();
            my $existingGateways = $paymentGatewayEntityInterface->findPaymentTypeVectorByStore($self->getPaymentGatewayPrimaryKey()->getStoreName());
            my $allGatewaysLessExisting = 'org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil'->getInstance()->difference($existingGateways);
            return 'views::admin::payment::gateways::PaymentGatewaysView'->new($self->getTransformInfoInterface(), $allGatewaysLessExisting)->view();
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "view", $e);
            }
            die $e;
        }
}

use java::lang::Object ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil ();
use org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory ();
use org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityInterface ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use views::admin::payment::gateway::PaymentGatewayViewAbstract ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use views::admin::payment::gateways::PaymentGatewaysView ();

1;

