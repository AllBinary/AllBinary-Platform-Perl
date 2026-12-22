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

package org::allbinary::business::user::modules::customer::affiliate::AffiliateUser;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::user::modules::User';


sub _init_fields {
    my ($self) = @_;
    $self->{affiliateSales} = undef unless exists $self->{affiliateSales};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of AffiliateUser takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->{affiliateSales} = ($java::lang::Object::jloaded{'org::allbinary::business::advertisement::affiliate::sales::AffiliateSales'} // java::lang::Object::jload('org::allbinary::business::advertisement::affiliate::sales::AffiliateSales'))->new();
    return $self;
}


sub _new1 {
    my ($class, $userHashMap) = @_;
    my $self = $class->SUPER::new($userHashMap);
    _init_fields($self);
        # super(...) made $self above
        $self->{affiliateSales} = ($java::lang::Object::jloaded{'org::allbinary::business::advertisement::affiliate::sales::AffiliateSales'} // java::lang::Object::jload('org::allbinary::business::advertisement::affiliate::sales::AffiliateSales'))->new();
    return $self;
}


sub validateSession {
    my ($self, $weblisketSession) = @_;
    return $self->SUPER::validateSession(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::communication::http::request::session::WeblisketSessionInterface'))) && __PACKAGE__->can('SUPER::validateSession');
        $self->SUPER::validateSession($weblisketSession);
        $self->updateSession($weblisketSession);
}


sub updateSession {
    my ($self, $weblisketSession) = @_;
    return $self->SUPER::updateSession(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::communication::http::request::session::WeblisketSessionInterface'))) && __PACKAGE__->can('SUPER::updateSession');
        $weblisketSession->setStoreName($self->getPermissions());
}


sub isSessionValid {
    my ($self) = @_;
    return $self->SUPER::isSessionValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isSessionValid');
        return $self->{affiliateSales}->isValid();
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::business::advertisement::affiliate::sales::AffiliateSales ();
use org::allbinary::business::user::modules::User ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSessionInterface ();

1;

