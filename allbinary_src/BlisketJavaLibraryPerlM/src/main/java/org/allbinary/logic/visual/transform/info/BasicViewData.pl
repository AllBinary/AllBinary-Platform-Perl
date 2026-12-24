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

package org::allbinary::logic::visual::transform::info::BasicViewData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::visual::transform::info::BasicViewData'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{GENERICDIR} = "generic/";
    $self->{USERDIR} = ($self->{GENERICDIR} // 'null') . "user/";
    $self->{ADDRESSDIR} = ($self->{USERDIR} // 'null') . "address/";
    $self->{BILLINGADDRESSDIR} = ($self->{ADDRESSDIR} // 'null') . "billing/";
    $self->{SHIPPINGADDRESSDIR} = ($self->{ADDRESSDIR} // 'null') . "shipping/";
    $self->{COMMERCEDIR} = ($self->{USERDIR} // 'null') . "commerce/";
    $self->{INVENTORYDIR} = ($self->{COMMERCEDIR} // 'null') . "inventory/";
    $self->{BASKETDIR} = ($self->{INVENTORYDIR} // 'null') . "basket/";
    $self->{ITEMDIR} = ($self->{INVENTORYDIR} // 'null') . "item/";
    $self->{MONEYDIR} = ($self->{COMMERCEDIR} // 'null') . "money/";
    $self->{SHIPPINGDIR} = ($self->{COMMERCEDIR} // 'null') . "shipping/";
    $self->{ORDERDIR} = ($self->{INVENTORYDIR} // 'null') . "order/";
    $self->{ORDEREMAILDIR} = ($self->{ORDERDIR} // 'null') . "email/";
    $self->{ORDERHISTORYDIR} = ($self->{ORDERDIR} // 'null') . "history/";
    $self->{ORDERREVIEWDIR} = ($self->{ORDERDIR} // 'null') . "review/";
    $self->{PAYMENTDIR} = ($self->{MONEYDIR} // 'null') . "payment/";
    $self->{GENERATIONDIR} = ($self->{GENERICDIR} // 'null') . "generation/";
    $self->{PRODUCTSDIR} = ($self->{GENERICDIR} // 'null') . "products/";
    $self->{IGNOREXMLXSL} = ($self->{GENERICDIR} // 'null') . "ignoreXmlView.xsl";
    $self->{REVIEWORDERVIEWXSL} = ($self->{ORDERREVIEWDIR} // 'null') . "reviewOrderView.xsl";
    $self->{ORDERVIEWXSL} = $self->{REVIEWORDERVIEWXSL};
    $self->{INVENTORYXSL} = ($self->{INVENTORYDIR} // 'null') . "inventory.xsl";
    $self->{BASKETXSL} = ($self->{BASKETDIR} // 'null') . "basket.xsl";
    $self->{CHECKOUTBASKETXSL} = ($self->{BASKETDIR} // 'null') . "staticBasket.xsl";
    $self->{MINIBASKETXSL} = ($self->{BASKETDIR} // 'null') . "miniBasket.xsl";
    $self->{BILLINGADDRESSCHANGEFORMXSL} = ($self->{BILLINGADDRESSDIR} // 'null') . "billingAddressChangeForm.xsl";
    $self->{BILLINGADDRESSINPUTFORMXSL} = ($self->{BILLINGADDRESSDIR} // 'null') . "billingAddressInputForm.xsl";
    $self->{BILLINGADDRESSVIEWXSL} = ($self->{BILLINGADDRESSDIR} // 'null') . "billingAddressView.xsl";
    $self->{SHIPPINGADDRESSCHANGEFORMXSL} = ($self->{SHIPPINGADDRESSDIR} // 'null') . "shippingAddressChangeForm.xsl";
    $self->{SHIPPINGADDRESSINPUTFORMXSL} = ($self->{SHIPPINGADDRESSDIR} // 'null') . "shippingAddressInputForm.xsl";
    $self->{SHIPPINGADDRESSVIEWXSL} = ($self->{SHIPPINGADDRESSDIR} // 'null') . "shippingAddressView.xsl";
    $self->{NEWTAXADDRESSXSL} = ($self->{SHIPPINGADDRESSDIR} // 'null') . "newTaxAddressView.xsl";
    $self->{EDITTAXADDRESSXSL} = ($self->{SHIPPINGADDRESSDIR} // 'null') . "editTaxAddressView.xsl";
    $self->{SHIPPINGMETHODSXSL} = ($self->{SHIPPINGDIR} // 'null') . "shippingMethods.xsl";
    $self->{ORDERCUSTOMEREMAILVIEWXSL} = ($self->{ORDEREMAILDIR} // 'null') . "orderCustomerEmailView.xsl";
    $self->{ORDERMANAGEREMAILVIEWXSL} = ($self->{ORDEREMAILDIR} // 'null') . "orderManagerEmailView.xsl";
    $self->{EDITCUSTOMERXSL} = ($self->{USERDIR} // 'null') . "editCustomerInputForm.xsl";
    $self->{ORDERHISTORYXSL} = ($self->{ORDERHISTORYDIR} // 'null') . "orderHistory.xsl";
    $self->{PAYMENTVIEWXSL} = ($self->{PAYMENTDIR} // 'null') . "paymentView.xsl";
    $self->{SUMMARYXSL} = ($self->{ITEMDIR} // 'null') . "summary/summary.xsl";
    $self->{PAYMENTGATEWAYOPTIONSXSL} = ($self->{PAYMENTDIR} // 'null') . "paymentGatewayOptions.xsl";
    $self->{MAKEPAYMENTVIEWXSL} = ($self->{PAYMENTDIR} // 'null') . "invoice/" . "makePayment.xsl";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::visual::transform::info::BasicViewData::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

