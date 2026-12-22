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

package org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUser;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::user::modules::User';


sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of WorkflowEditorWebStoreAdminUser takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = $class->SUPER::new();
        # super(...) made $self above
    return $self;
}


sub _new1 {
    my ($class, $userHashMap) = @_;
    my $self = $class->SUPER::new($userHashMap);
        # super(...) made $self above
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

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::business::user::modules::User ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSessionInterface ();

1;

