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

package org::allbinary::logic::communication::log::GuiLog;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::communication::log::GuiLog'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logFormatUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogFormatUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogFormatUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::communication::log::GuiLog::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub showDialog {
    my ($self, $msg) = @_;
        my $error = 'javax::swing::JDialog'->new();
        my $size = ((((length($msg) * 9) & 4294967295) ^ 2147483648) - 2147483648);
        my $x = $size;
        if ($x > 550) {
            $x = 550;
        }
        $error->getContentPane()->setLayout('java::awt::GridLayout'->new(1, 1));
        if ($size > 255) {
            my $y = 550;
            $error->setSize($x, $y);
            $error->getContentPane()->add('javax::swing::JScrollPane'->new('javax::swing::JTextArea'->new($msg)));
        } elsif ($size > 0) {
            my $y = 50;
            $error->setSize($x, $y);
            $error->getContentPane()->add('javax::swing::JScrollPane'->new('javax::swing::JLabel'->new($msg)));
        }
        $error->show();
}


sub put_j3_1 {
    my ($self, $specialMessage, $anyType, $functionName) = @_;
        return $self->put($specialMessage, $anyType, $functionName, undef);
}
BEGIN { *put_jsig_String_Object_String = \&put_j3_1; }


sub put_j4_1 {
    my ($self, $specialMessage, $anyType, $functionName, $exception) = @_;
        try {
            my $data = $self->{logFormatUtil}->get($specialMessage, ref($anyType), $functionName, $exception);
            $self->showDialog($data);
            print($data, "\n");
            return $data;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self, "put", $e);
            return "Logging Error";
            } else { die $jexception; }}
}
BEGIN { *put_jsig_String_Object_String_Exception = \&put_j4_1; }


sub put_j3_2 {
    my ($self, $specialMessage, $className, $functionName) = @_;
        return $self->put($specialMessage, $className, $functionName, undef);
}
BEGIN { *put_jsig_String_String_String = \&put_j3_2; }


sub put_j4_2 {
    my ($self, $specialMessage, $className, $functionName, $exception) = @_;
        try {
            my $data = $self->{logFormatUtil}->get($specialMessage, $className, $functionName, $exception);
            $self->showDialog($data);
            print($data, "\n");
            return $data;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self, "put", $e);
            return "Logging Error";
            } else { die $jexception; }}
}
BEGIN { *put_jsig_String_String_String_Exception = \&put_j4_2; }

sub put {
    my ($invocant, @arguments) = @_;
    return put_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return put_j4($invocant, @arguments) if scalar(@arguments) == 4;
    die "No method put takes " . scalar(@arguments) . " arguments";
}

sub put_j3 {
    my ($invocant, @arguments) = @_;
    return put_j3_1($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY')) && !ref($arguments[2]);
    return put_j3_2($invocant, @arguments);
}

sub put_j4 {
    my ($invocant, @arguments) = @_;
    return put_j4_1($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY')) && !ref($arguments[2]) && (!defined($arguments[3]) || (ref($arguments[3]) && ref($arguments[3]) ne 'ARRAY'));
    return put_j4_2($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::awt::GridLayout ();
# use javax::swing::JDialog ();
# lazy: use org::allbinary::string::CommonStrings ();
# use javax::swing::JLabel ();
# use javax::swing::JScrollPane ();
# use javax::swing::JTextArea ();
# lazy: use org::allbinary::logic::communication::log::LogFormatUtil ();
use java::lang::System ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();

1;

