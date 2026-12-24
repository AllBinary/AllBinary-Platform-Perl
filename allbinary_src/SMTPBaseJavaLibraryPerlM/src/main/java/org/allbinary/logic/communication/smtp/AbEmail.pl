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

package org::allbinary::logic::communication::smtp::AbEmail;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::communication::smtp::EmailInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{email} = undef unless exists $self->{email};
}


sub new {
    my ($class, $server, $from, $to, $subject, $textBody, $htmlAttachment, $contentBase) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGINGERROR})) {
            $self->{email} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::Email'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::Email'))->new($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase, 1);
        } else {
            $self->{email} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::Email'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::Email'))->new($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase);
        }
    return $self;
}


sub getMimeMessage {
    my ($self) = @_;
        return $self->{email}->getMimeMessage();
}


sub getDebugInfo {
    my ($self) = @_;
        return $self->{email}->getDebugInfo();
}


# throws Exception
sub log {
    my ($self) = @_;
        return $self->{email}->log();
}


# throws Exception
sub toHashMap {
    my ($self) = @_;
        return $self->{email}->toHashMap();
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        return $self->{email}->toXmlNode($document);
}


sub getEmail {
    my ($self) = @_;
        return $self->{email};
}


# throws Exception
sub toXmlDoc {
    my ($self) = @_;
        return $self->{email}->toXmlDoc();
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::mail::internet::MimeMessage ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::communication::smtp::EmailInterface ();
# lazy: use org::allbinary::logic::communication::smtp::Email ();

1;

