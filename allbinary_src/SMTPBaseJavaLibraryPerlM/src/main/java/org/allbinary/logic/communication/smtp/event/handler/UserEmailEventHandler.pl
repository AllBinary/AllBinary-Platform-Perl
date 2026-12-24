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

package org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{emailVector} = undef unless exists $self->{emailVector};
    $self->{emailInfo} = undef unless exists $self->{emailInfo};
    $self->{userEmailEventNameData} = undef unless exists $self->{userEmailEventNameData};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{emailVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    return $self;
}


# throws Exception
sub receiveEmailInfo {
    my ($self, $userEmailEventNameData, $emailInfo) = @_;
        $self->{userEmailEventNameData} = $userEmailEventNameData;
        $self->{emailInfo} = $emailInfo;
        $self->fireEmailEvent();
}


sub addListener_j1_1 {
    my ($self, $vector) = @_;
        my $size = $vector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $userEmailEventListenerInterface = $vector->get($index);
            $self->addListener_jsig_UserEmailEventListenerInterface($userEmailEventListenerInterface);
        }
}
BEGIN { *addListener_jsig_BasicArrayList = \&addListener_j1_1; }


sub addListener_j1_2 {
    my ($self, $emailEventListenerInterface) = @_;
        $self->{emailVector}->add($emailEventListenerInterface);
}
BEGIN { *addListener_jsig_UserEmailEventListenerInterface = \&addListener_j1_2; }

sub addListener {
    my ($invocant, @arguments) = @_;
    return addListener_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method addListener takes " . scalar(@arguments) . " arguments";
}

sub addListener_j1 {
    my ($invocant, @arguments) = @_;
    return addListener_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::util::BasicArrayList'));
    return addListener_j1_2($invocant, @arguments);
}


sub removeListener {
    my ($self, $emailEventListenerInterface) = @_;
        $self->{emailVector}->remove($emailEventListenerInterface);
}


# throws Exception
sub fireEmailEvent {
    my ($self) = @_;
        my $emailEvent = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::EmailEvent'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::EmailEvent'))->new($self, $self->{userEmailEventNameData}, $self->{emailInfo}, 0);
        my $size = $self->{emailVector}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $emailEventListenerInterface = $self->{emailVector}->get($index);
            $emailEventListenerInterface->onEmailSendRequest($emailEvent);
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::smtp::event::EmailEvent ();
# lazy: use org::allbinary::logic::communication::smtp::event::UserEmailEventListenerInterface ();
# lazy: use org::allbinary::logic::communication::smtp::event::UserEmailEventNameData ();
# lazy: use org::allbinary::logic::communication::smtp::info::EmailInfo ();

1;

