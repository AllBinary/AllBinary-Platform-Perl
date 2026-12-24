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
    $self->{logFormatUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogFormatUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogFormatUtil'))->getInstance();
    $self->{LOG_SUCCESS} = "org.allbinary: ";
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
        if (!defined($log)) {
            return;
        }
        my $specialMessage = $log->getSpecialMessage();
        my $anyType = $log->getObject();
        my $functionName = $log->getFunctionName();
        my $exception = $log->getThrowable();
        $self->put($specialMessage, $anyType, $functionName, $exception);
}


sub putF {
    my ($self, $specialMessage, $anyType, $functionName) = @_;
        my $className = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->getClassName($anyType);
        if (!defined($className)) {
            $className = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{EMPTY};
        }
        my $message = $self->{logFormatUtil}->getS($className, $functionName, $specialMessage);
        my $playN = 'playn::core::PlayN'->getInstance();
        $playN->log()->debug(($self->{LOG_SUCCESS} // 'null') . ($message // 'null'));
}


sub putFS {
    my ($self, $specialMessage, $className, $functionName) = @_;
        my $message = $self->{logFormatUtil}->getS($className, $functionName, $specialMessage);
        my $playN = 'playn::core::PlayN'->getInstance();
        $playN->log()->debug(($self->{LOG_SUCCESS} // 'null') . ($message // 'null'));
}


sub put {
    my ($self, $specialMessage, $anyType, $functionName, $exception) = @_;
        my $className = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->getClassName($anyType);
        if (!defined($className)) {
            $className = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{EMPTY};
        }
        my $message = $self->{logFormatUtil}->get($className, $functionName, $specialMessage, $exception);
        my $playN = 'playn::core::PlayN'->getInstance();
        if (defined($exception)) {
            $playN->log()->error(($self->{LOG_SUCCESS} // 'null') . ($message // 'null'), $exception);
        } else {
            $playN->log()->debug(($self->{LOG_SUCCESS} // 'null') . ($message // 'null'));
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use jsinterop::annotations::JsType ();
# lazy: use org::allbinary::string::CommonStrings ();
use playn::core::PlayN ();
# use jsinterop::annotations::JsMethod ();
# use jsinterop::annotations::JsConstructor ();
# lazy: use org::allbinary::logic::communication::log::LogFormatUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();

1;

