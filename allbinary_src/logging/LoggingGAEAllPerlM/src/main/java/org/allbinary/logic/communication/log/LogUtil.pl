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

#ActualPlatform
package org::allbinary::logic::communication::log::LogUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::communication::log::LogUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logger} = 'java::util::logging::Logger'->getLogger((('org::allbinary::logic::communication::log::LogUtil') =~ s/::/./gr));
    $self->{logFormatUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogFormatUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogFormatUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::communication::log::LogUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub putL {
    my ($self, $log) = @_;
        my $specialMessage = $log->getSpecialMessage();
        my $anyType = $log->getObject();
        my $functionName = $log->getFunctionName();
        my $exception = $log->getThrowable();
        $self->put($specialMessage, $anyType, $functionName, $exception);
}


sub putF {
    my ($self, $specialMessage, $anyType, $functionName) = @_;
        $self->put($specialMessage, $anyType, $functionName, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT});
}


sub putFS {
    my ($self, $specialMessage, $className, $functionName) = @_;
        $self->putS($specialMessage, $className, $functionName, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT});
}


sub put {
    my ($self, $specialMessage, $anyType, $functionName, $exception) = @_;
        try {
            my $className = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{EMPTY};
            my $clazz = ref($anyType);
            if (defined((($clazz) =~ s/::/./gr))) {
                $className = (($clazz) =~ s/::/./gr);
            }
            my $message = $self->{logFormatUtil}->getS($className, $functionName, $specialMessage);
            if (defined($exception)) {
                $self->{logger}->log(($java::util::logging::Level::SEVERE // java::lang::Object::jstatic('java::util::logging::Level', 'SEVERE')), $message, $exception);
            } else {
                $self->{logger}->log(($java::util::logging::Level::INFO // java::lang::Object::jstatic('java::util::logging::Level', 'INFO')), $message);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            } else { die $jexception; }}
}


sub putS {
    my ($self, $specialMessage, $className, $functionName, $exception) = @_;
        try {
            my $message = $self->{logFormatUtil}->getS($className, $functionName, $specialMessage);
            if (defined($exception)) {
                $self->{logger}->log(($java::util::logging::Level::SEVERE // java::lang::Object::jstatic('java::util::logging::Level', 'SEVERE')), $message, $exception);
            } else {
                $self->{logger}->log(($java::util::logging::Level::INFO // java::lang::Object::jstatic('java::util::logging::Level', 'INFO')), $message);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::util::logging::Level ();
# use java::util::logging::Logger ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogFormatUtil ();

1;

