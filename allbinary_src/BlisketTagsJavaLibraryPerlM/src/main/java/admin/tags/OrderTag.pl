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

package admin::tags::OrderTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::CustomTagSupport';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{command} = undef unless exists $self->{command};
    $self->{storeName} = undef unless exists $self->{storeName};
    $self->{propertiesHashMap} = undef unless exists $self->{propertiesHashMap};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub setCommand {
    my ($self, $command) = @_;
    return $self->SUPER::setCommand(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCommand');
        $self->{command} = $command;
}


sub setStoreName {
    my ($self, $value) = @_;
    return $self->SUPER::setStoreName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStoreName');
        $self->{storeName} = $value;
}


# throws LicensingException
sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        try {
            my $anyType = 'admin::taghelpers::OrderHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $helperClass = ref($anyType);
            my $method = $helperClass->getMethod($self->{commonStrings}->{PROCESS}, undef);
            my $result = $method->invoke($anyType, undef);
            return $result;
        } catch ($e) {
            die $e;
        }
}


# throws LicensingException
sub setPaymentGateway {
    my ($self) = @_;
    return $self->SUPER::setPaymentGateway(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setPaymentGateway');
        try {
            my $anyType = 'admin::taghelpers::OrderHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $method = $addressHelperClass->getMethod("setPaymentGateway", undef);
            my $result = $method->invoke($anyType, undef);
            return $result;
        } catch ($e) {
            die $e;
        }
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            if (defined($self->{command})) {
                $self->{propertiesHashMap} = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
                $self->{propertiesHashMap}->put('org::allbinary::business::context::modules::storefront::StoreFrontData'->getInstance()->{NAME}, $self->{storeName});
                if (($self->{command} cmp ($org::allbinary::globals::GLOBALS2::PROCESS // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'PROCESS'))) == 0) {
                    $self->process();
                } elsif (($self->{command} cmp java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'NAME')))) == 0) {
                    if (java::lang::Object::jsame($self->setPaymentGateway(), 1)
            ) {
                        return unpack('l', pack('L', (($javax::servlet::jsp::tagext::TagSupport::EVAL_BODY_INCLUDE // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'EVAL_BODY_INCLUDE'))) & 0xffffffff));
                    }
                }
            }
            return unpack('l', pack('L', (($javax::servlet::jsp::tagext::TagSupport::SKIP_BODY // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'SKIP_BODY'))) & 0xffffffff));
        } catch ($e) {
            'org::allbinary::logic::communication::http::request::AbResponseHandler'->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return unpack('l', pack('L', (java::lang::Object::jstatic('admin::tags::OrderTag', 'SKIP_BODY')) & 0xffffffff));
        }
}

use java::lang::Object ();
# use java::lang::reflect::Method ();
use java::util::HashMap ();
# use javax::servlet::jsp::JspTagException ();
# use javax::servlet::jsp::tagext::TagSupport ();
use admin::taghelpers::OrderHelperFactory ();
use org::allbinary::business::context::modules::storefront::StoreFrontData ();
use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData ();
use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::http::request::AbResponseHandler ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::system::security::licensing::LicensingException ();
use tags::CustomTagSupport ();
use org::allbinary::globals::GLOBALS2 ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

