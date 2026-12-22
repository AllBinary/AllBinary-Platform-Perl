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

package org::allbinary::logic::communication::http::request::session::BasicWeblisketSession;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{session} = undef unless exists $self->{session};
    $self->{pageContext} = undef unless exists $self->{pageContext};
}


sub new {
    my ($class, $pageContext) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{pageContext} = $pageContext;
        my $request = $pageContext->getRequest();
        $self->{session} = $request->getSession(1);
    return $self;
}


sub setRole {
    my ($self, $aRole) = @_;
        $self->{session}->setAttribute(java::lang::Object::jstring(($org::allbinary::business::user::role::BasicUserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::BasicUserRoleData', 'NAME'))), $aRole);
}


sub getRole {
    my ($self) = @_;
        return $self->{session}->getAttribute(java::lang::Object::jstring(($org::allbinary::business::user::role::BasicUserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::BasicUserRoleData', 'NAME'))));
}


sub setPassword {
    my ($self, $password) = @_;
        $self->{session}->setAttribute(($org::allbinary::business::user::UserData::PASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PASSWORD')), $password);
}


sub setUserName {
    my ($self, $userName) = @_;
        $self->{session}->setAttribute(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $userName);
}


sub setPaymentMethod {
    my ($self, $value) = @_;
        $self->{session}->setAttribute(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'NAME'))), $value);
}


sub setAuthenticated_j0 {
    my ($self) = @_;
        $self->{session}->setAttribute(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::AUTHENTICATED // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'AUTHENTICATED')), ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{TRUE_STRING});
}


sub setAttempts {
    my ($self, $value) = @_;
        $self->{session}->setAttribute(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::ATTEMPTS // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'ATTEMPTS')), $value);
}


sub setTimeout {
    my ($self, $value) = @_;
        $self->{session}->setAttribute(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::TIMEOUT // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'TIMEOUT')), $value);
}


sub setStoreName {
    my ($self, $value) = @_;
        $self->{session}->setAttribute(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}, $value);
}


sub getWebAppPath {
    my ($self) = @_;
        return $self->{session}->getAttribute(($org::allbinary::globals::GLOBALS2::WEBAPPPATH // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'WEBAPPPATH')));
}


sub getUserName {
    my ($self) = @_;
        return $self->{session}->getAttribute(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')));
}


sub getPassword {
    my ($self) = @_;
        return $self->{session}->getAttribute(($org::allbinary::business::user::UserData::PASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PASSWORD')));
}


sub getPaymentMethod {
    my ($self) = @_;
        return $self->{session}->getAttribute(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'NAME'))));
}


sub getAuthentication {
    my ($self) = @_;
        return $self->{session}->getAttribute(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::AUTHENTICATED // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'AUTHENTICATED')));
}


sub getAttempts {
    my ($self) = @_;
        return $self->{session}->getAttribute(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::ATTEMPTS // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'ATTEMPTS')));
}


sub getTimeout {
    my ($self) = @_;
        return $self->{session}->getAttribute(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::TIMEOUT // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'TIMEOUT')));
}


sub getStoreName {
    my ($self) = @_;
        return $self->{session}->getAttribute(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME});
}


sub setAuthenticated_j1 {
    my ($self, $value) = @_;
        $self->{session}->setAttribute(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::AUTHENTICATED // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'AUTHENTICATED')), ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE_STRING});
}

sub setAuthenticated {
    my ($invocant, @arguments) = @_;
    return setAuthenticated_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return setAuthenticated_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method setAuthenticated takes " . scalar(@arguments) . " arguments";
}


sub clear {
    my ($self) = @_;
        $self->{session}->removeAttribute(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::AUTHENTICATED // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'AUTHENTICATED')));
        $self->{session}->removeAttribute(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::TIMEOUT // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'TIMEOUT')));
        $self->{session}->removeAttribute(java::lang::Object::jstring(($org::allbinary::business::user::role::BasicUserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::BasicUserRoleData', 'NAME'))));
        $self->{session}->removeAttribute(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')));
}


sub getCreationTime {
    my ($self) = @_;
        return $self->{session}->getCreationTime();
}


sub getLastAccessedTime {
    my ($self) = @_;
        my $lastAccessedTime = $self->{session}->getLastAccessedTime();
        return $lastAccessedTime;
}

use java::lang::Object ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::http::HttpSession ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
use org::allbinary::business::user::UserData ();
use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData ();
# lazy: use org::allbinary::business::user::role::BasicUserRole ();
use org::allbinary::business::user::role::BasicUserRoleData ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
use org::allbinary::globals::GLOBALS2 ();
use org::allbinary::logic::communication::http::request::session::WeblisketSessionData ();

1;

