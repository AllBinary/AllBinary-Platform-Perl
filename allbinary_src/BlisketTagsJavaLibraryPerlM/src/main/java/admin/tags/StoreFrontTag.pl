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

package admin::tags::StoreFrontTag;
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
sub getCurrentLocation {
    my ($self) = @_;
    return $self->SUPER::getCurrentLocation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentLocation');
        try {
            my $anyType = 'admin::taghelpers::StoreFrontHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $method = ref($anyType)->getMethod("getCurrentLocation", undef);
            my $result = $method->invoke($anyType, undef);
            return $result;
        } catch ($e) {
            die $e;
        }
}


# throws LicensingException
sub getCurrentHomeLocation {
    my ($self) = @_;
    return $self->SUPER::getCurrentHomeLocation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentHomeLocation');
        try {
            my $anyType = 'admin::taghelpers::StoreFrontHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $method = ref($anyType)->getMethod("getCurrentHomeLocation", undef);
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
                if (($self->{command} cmp ($org::allbinary::globals::GLOBALS2::GETCURRENTLOCATION // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'GETCURRENTLOCATION'))) == 0) {
                    $self->{pageContext}->getOut()->print($self->getCurrentLocation());
                } elsif (($self->{command} cmp ($org::allbinary::globals::GLOBALS2::GETCURRENTHOMELOCATION // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'GETCURRENTHOMELOCATION'))) == 0) {
                    $self->{pageContext}->getOut()->print($self->getCurrentHomeLocation());
                }
            }
            return unpack('l', pack('L', (java::lang::Object::jstatic('admin::tags::StoreFrontTag', 'SKIP_BODY')) & 0xffffffff));
        } catch ($e) {
            'org::allbinary::logic::communication::http::request::AbResponseHandler'->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return unpack('l', pack('L', (java::lang::Object::jstatic('admin::tags::StoreFrontTag', 'SKIP_BODY')) & 0xffffffff));
        }
}

use java::lang::Object ();
# use java::lang::reflect::Method ();
use java::util::HashMap ();
# use javax::servlet::jsp::JspTagException ();
use admin::taghelpers::StoreFrontHelperFactory ();
use org::allbinary::business::context::modules::storefront::StoreFrontData ();
use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::http::request::AbResponseHandler ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::system::security::licensing::LicensingException ();
use tags::CustomTagSupport ();
use org::allbinary::globals::GLOBALS2 ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

