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

package org::allbinary::logic::communication::smtp::event::EmailEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{emailInfo} = undef unless exists $self->{emailInfo};
    $self->{userEmailEventNameData} = undef unless exists $self->{userEmailEventNameData};
    $self->{attempts} = 0 unless exists $self->{attempts};
}


sub new {
    my ($class, $emailEventHandler, $userEmailEventNameData, $emailInfo, $attempts) = @_;
    @{$java::lang::Object::jpre{$class}}{'attempts'} = (0); my $self = $class->SUPER::new($emailEventHandler);
    _init_fields($self);
        # super(...) made $self above
        $self->{userEmailEventNameData} = $userEmailEventNameData;
        $self->{emailInfo} = $emailInfo;
    return $self;
}


sub getEmailInfo {
    my ($self) = @_;
    return $self->SUPER::getEmailInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getEmailInfo');
        return $self->{emailInfo};
}


sub getAttempts {
    my ($self) = @_;
    return $self->SUPER::getAttempts(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAttempts');
        return $self->{attempts};
}


sub setAttempts {
    my ($self, $attempts) = @_;
    return $self->SUPER::setAttempts(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAttempts');
        $self->{attempts} = $attempts;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("EmailEvent Log: \n");
        $stringBuffer->append("Event Name: ");
        $stringBuffer->append(java::lang::Object::jstring($self->{userEmailEventNameData}));
        $stringBuffer->append(java::lang::Object::jstring($self->getEmailInfo()));
        $stringBuffer->append("\nNumber of Attempts: ");
        $stringBuffer->appendint($self->getAttempts());
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# use java::util::EventObject ();
# lazy: use org::allbinary::logic::communication::smtp::info::EmailInfo ();
# lazy: use org::allbinary::logic::string::StringMaker ();

1;

