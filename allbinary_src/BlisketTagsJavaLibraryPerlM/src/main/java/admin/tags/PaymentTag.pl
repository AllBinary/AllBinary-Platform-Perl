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

package admin::tags::PaymentTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::tags::TableTag';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{storeName} = undef unless exists $self->{storeName};
    $self->{propertiesHashMap} = undef unless exists $self->{propertiesHashMap};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->setTagHelperFactory('admin::taghelpers::PaymentHelperFactory'->new());
        $self->setTagRequestHelperFactory('admin::taghelpers::PaymentHelperFactory'->new());
    return $self;
}


sub setStoreName {
    my ($self, $value) = @_;
    return $self->SUPER::setStoreName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStoreName');
        $self->{storeName} = $value;
}


# throws LicensingException
sub select {
    my ($self) = @_;
    return $self->SUPER::select(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::select');
        try {
            my $anyType = 'admin::taghelpers::PaymentHelperFactory'->new()->getInstance($self->getPropertiesHashMap(), $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $method = $addressHelperClass->getMethod("select", undef);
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
            if ($self->isEnabled()) {
                $self->{propertiesHashMap} = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
                $self->{propertiesHashMap}->put('org::allbinary::business::context::modules::storefront::StoreFrontData'->getInstance()->{NAME}, $self->{storeName});
                if (defined($self->getCommand())) {
                    if ($self->getCommand()->compareTo(($org::allbinary::business::user::commerce::money::payment::PaymentData::SELECT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'SELECT'))) == 0) {
                        my $output = $self->select();
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{JSPTAGEXTRAOUTPUT})) {
                            $self->{pageContext}->getOut()->print($output . "<br />");
                        }
                        return unpack('l', pack('L', ($self->{EVAL_BODY_INCLUDE}) & 0xffffffff));
                    } else {
                        return unpack('l', pack('L', ($self->SUPER::doStartTag()) & 0xffffffff));
                    }
                }
            }
            return unpack('l', pack('L', (java::lang::Object::jstatic('admin::tags::PaymentTag', 'SKIP_BODY')) & 0xffffffff));
        } catch ($e) {
            'org::allbinary::logic::communication::http::request::AbResponseHandler'->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return unpack('l', pack('L', (java::lang::Object::jstatic('admin::tags::PaymentTag', 'SKIP_BODY')) & 0xffffffff));
        }
}

use java::lang::Object ();
# use java::lang::reflect::Method ();
use java::util::HashMap ();
# use javax::servlet::jsp::JspTagException ();
use admin::taghelpers::PaymentHelperFactory ();
use org::allbinary::business::context::modules::storefront::StoreFrontData ();
use org::allbinary::business::user::commerce::money::payment::PaymentData ();
use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::http::request::AbResponseHandler ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::system::security::licensing::LicensingException ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::tags::TableTag ();

1;

