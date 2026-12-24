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

package org::allbinary::logic::communication::smtp::Email;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::communication::smtp::EmailInterface';

our $DEBUG = "mail.debug";
our $SMTP_HOST = "mail.smtp.host";
our $SMTP_PORT = "mail.smtp.port";
our $SMTP_USER = "mail.smtp.user";
our $SMTP_RETURN_ADDRESS = "mail.from";
our $SMTP_LOCAL_HOST = "mail.smtp.localhost";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{msg} = undef unless exists $self->{msg};
    $self->{properties} = undef unless exists $self->{properties};
    $self->{bs} = undef unless exists $self->{bs};
    $self->{isDebug} = 0 unless exists $self->{isDebug};
}

sub new {
    my ($class, @arguments) = @_;
    return _new7($class, @arguments) if scalar(@arguments) == 7;
    return _new8($class, @arguments) if scalar(@arguments) == 8;
    die "No constructor of Email takes " . scalar(@arguments) . " arguments";
}


sub _new7 {
    my ($class, $from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{isDebug} = 0;
        $self->init($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase);
    return $self;
}


sub _new8 {
    my ($class, $from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase, $isDebug) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{isDebug} = $isDebug;
        $self->init($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase);
    return $self;
}


# throws Exception
sub init_j7 {
    my ($self, $from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase) = @_;
        try {
            my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
            my $mimeBodyParts = [(undef) x ((!($stringValidationUtil->isEmpty($htmlAttachment)) ? 2 : 1))];
            $mimeBodyParts->[0] = 'javax::mail::internet::MimeBodyPart'->new();
            $mimeBodyParts->[0]->setText($textBody);
            if (!($stringValidationUtil->isEmpty($htmlAttachment))) {
                my $internetHeaders = 'javax::mail::internet::InternetHeaders'->new();
                $internetHeaders->addHeader("Content-Type", "text/html");
                if (!($stringValidationUtil->isEmpty($contentBase))) {
                    $internetHeaders->addHeader("Content-Base", $contentBase);
                }
                $mimeBodyParts->[1] = 'javax::mail::internet::MimeBodyPart'->new($internetHeaders, [unpack("C*", $htmlAttachment)]);
            }
            $self->init($server, undef, ['javax::mail::internet::InternetAddress'->new($from)], ['javax::mail::internet::InternetAddress'->new($to)], undef, undef, $subject, $mimeBodyParts);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGINGERROR})) {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "emailConstructor", $e);
            }
            die $e;
            } else { die $jexception; }}
}


# throws MessagingException
sub init_j8 {
    my ($self, $server, $authenticator, $addresses_from, $addresses_to, $addresses_cc, $addresses_bcc, $subject, $mimeBodyParts) = @_;
        $self->{properties} = 'java::util::Properties'->new();
        $self->{properties}->put($org::allbinary::logic::communication::smtp::Email::SMTP_HOST, $server);
        try {
            my $hostName = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($hostName)) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGINGERROR})) {
                    $self->{logUtil}->putF("Unable to get HostName so using fake", $self, "init()");
                }
                $self->{properties}->put($org::allbinary::logic::communication::smtp::Email::SMTP_LOCAL_HOST, "FakeHostName");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGINGERROR})) {
                $self->{logUtil}->put("Continuing on Exception: Unable to get HostName", $self, "init()", $e);
            }
            $self->{properties}->put($org::allbinary::logic::communication::smtp::Email::SMTP_LOCAL_HOST, "FakeHostName");
            } else { die $jexception; }}
        if ($self->{isDebug}) {
            $self->{properties}->put($org::allbinary::logic::communication::smtp::Email::DEBUG, "true");
        }
        my $session = 'javax::mail::Session'->getInstance($self->{properties}, $authenticator);
        if ($self->{isDebug}) {
            $session->setDebug(1);
            $self->{bs} = 'java::io::ByteArrayOutputStream'->new();
            my $printStream = 'java::io::PrintStream'->new($self->{bs});
            $session->setDebugOut($printStream);
        }
        $self->{msg} = 'javax::mail::internet::MimeMessage'->new($session);
        $self->{msg}->addFrom($addresses_from);
        $self->{msg}->setRecipients(($javax::mail::Message::RecipientType // java::lang::Object::jstatic('javax::mail::Message', 'RecipientType'))->{TO}, $addresses_to);
        $self->{msg}->setRecipients(($javax::mail::Message::RecipientType // java::lang::Object::jstatic('javax::mail::Message', 'RecipientType'))->{CC}, $addresses_cc);
        $self->{msg}->setRecipients(($javax::mail::Message::RecipientType // java::lang::Object::jstatic('javax::mail::Message', 'RecipientType'))->{BCC}, $addresses_bcc);
        $self->{msg}->setSubject($subject);
        my $mimeMultipart = 'javax::mail::internet::MimeMultipart'->new();
        for (my $i = 0; $i < scalar(@{$mimeBodyParts}); $i++) {
            $mimeMultipart->addBodyPart($mimeBodyParts->[$i]);
        }
        $self->{msg}->setContent($mimeMultipart);
}

sub init {
    my ($invocant, @arguments) = @_;
    return init_j7($invocant, @arguments) if scalar(@arguments) == 7;
    return init_j8($invocant, @arguments) if scalar(@arguments) == 8;
    die "No method init takes " . scalar(@arguments) . " arguments";
}


sub getMimeMessage {
    my ($self) = @_;
        return $self->{msg};
}


sub getDebugInfo {
    my ($self) = @_;
        if ($self->{isDebug}) {
            return "More Logging Before This To Standard Out: " . ("" . java::lang::Object::jstring($self->{bs}));
        } else {
            return "Debugging Is Off";
        }
}


# throws Exception
sub log {
    my ($self) = @_;
        return "\nHashMap: " . (java::lang::Object::jstring($self->toHashMap()) // 'null');
}


# throws Exception
sub toHashMap {
    my ($self) = @_;
        try {
            my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $hashMap->put(($org::allbinary::logic::communication::smtp::EmailData::SERVER // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::EmailData', 'SERVER')), $self->{properties}->get($org::allbinary::logic::communication::smtp::Email::SMTP_HOST));
            my $addresses = $self->{msg}->getFrom();
            if (defined($addresses)) {
                for (my $index = 0; $index < scalar(@{$addresses}); $index++) {
                    $hashMap->put(($org::allbinary::logic::communication::smtp::EmailData::FROM // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::EmailData', 'FROM')), java::lang::Object::jstring($addresses->[$index]));
                }
            }
            $addresses = $self->{msg}->getRecipients(($javax::mail::Message::RecipientType // java::lang::Object::jstatic('javax::mail::Message', 'RecipientType'))->{TO});
            if (defined($addresses)) {
                for (my $index = 0; $index < scalar(@{$addresses}); $index++) {
                    $hashMap->put(($org::allbinary::logic::communication::smtp::EmailData::TO // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::EmailData', 'TO')), java::lang::Object::jstring($addresses->[$index]));
                }
            }
            $addresses = $self->{msg}->getRecipients(($javax::mail::Message::RecipientType // java::lang::Object::jstatic('javax::mail::Message', 'RecipientType'))->{CC});
            if (defined($addresses)) {
                for (my $index = 0; $index < scalar(@{$addresses}); $index++) {
                    $hashMap->put(($org::allbinary::logic::communication::smtp::EmailData::CC // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::EmailData', 'CC')), java::lang::Object::jstring($addresses->[$index]));
                }
            }
            $addresses = $self->{msg}->getRecipients(($javax::mail::Message::RecipientType // java::lang::Object::jstatic('javax::mail::Message', 'RecipientType'))->{BCC});
            if (defined($addresses)) {
                for (my $index = 0; $index < scalar(@{$addresses}); $index++) {
                    $hashMap->put(($org::allbinary::logic::communication::smtp::EmailData::BCC // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::EmailData', 'BCC')), java::lang::Object::jstring($addresses->[$index]));
                }
            }
            $hashMap->put(($org::allbinary::logic::communication::smtp::EmailData::SUBJECT // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::EmailData', 'SUBJECT')), $self->{msg}->getSubject());
            my $mimeMultipart = $self->{msg}->getContent();
            if (defined($mimeMultipart)) {
                for (my $index = 0; $index < $mimeMultipart->getCount(); $index++) {
                    my $content = $mimeMultipart->getBodyPart($index)->getContent();
                    $hashMap->put(($org::allbinary::logic::communication::smtp::EmailData::CONTENT // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::EmailData', 'CONTENT')), $content);
                }
            }
            return $hashMap;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGINGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "toHashMap()", $e);
            }
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::logic::communication::smtp::EmailData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::EmailData', 'NAME')), $self->toHashMap());
        return $node;
}


# throws Exception
sub toXmlDoc {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{NOT_IMPLEMENTED});
}

use java::lang::Object ();
use java::io::ByteArrayOutputStream ();
use java::io::PrintStream ();
use java::util::HashMap ();
use java::util::Properties ();
# use javax::mail::Address ();
# use javax::mail::Authenticator ();
# use javax::mail::Message ();
# use javax::mail::MessagingException ();
# use javax::mail::Session ();
# use javax::mail::internet::InternetAddress ();
# use javax::mail::internet::InternetHeaders ();
# use javax::mail::internet::MimeBodyPart ();
# use javax::mail::internet::MimeMessage ();
# use javax::mail::internet::MimeMultipart ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::communication::smtp::EmailInterface ();
use org::allbinary::logic::communication::smtp::EmailData ();

1;

