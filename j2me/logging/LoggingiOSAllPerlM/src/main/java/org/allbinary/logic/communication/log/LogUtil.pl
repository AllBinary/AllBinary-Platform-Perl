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
our $LOG_SUCCESS = "org.allbinary: ";

sub _init_fields {
    my ($self) = @_;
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
        my $className = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{EMPTY};
        if (defined(ref($anyType))) {
            $className = ("" . java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(ref($anyType))->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON})->append(sprintf("%x", (($java::lang::Object::jloaded{'org::allbinary::logic::TsUtil'} // java::lang::Object::jload('org::allbinary::logic::TsUtil'))->getInstance()->hashCode($anyType)) & 4294967295))));
        }
        my $message = $self->{logFormatUtil}->getS($className, $functionName, $specialMessage);
        print($org::allbinary::logic::communication::log::LogUtil::LOG_SUCCESS);
        print($message, "\n");
}


sub putFS {
    my ($self, $specialMessage, $className, $functionName) = @_;
        $className = ("" . java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($className)->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON})->append(sprintf("%x", (($java::lang::Object::jloaded{'org::allbinary::logic::TsUtil'} // java::lang::Object::jload('org::allbinary::logic::TsUtil'))->getInstance()->hashCode($self->{anyType})) & 4294967295))));
        my $message = $self->{logFormatUtil}->getS($className, $functionName, $specialMessage);
        print($org::allbinary::logic::communication::log::LogUtil::LOG_SUCCESS);
        print($message, "\n");
}


sub put {
    my ($self, $specialMessage, $anyType, $functionName, $exception) = @_;
        my $className = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{EMPTY};
        if (defined(ref($anyType))) {
            $className = ("" . java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(ref($anyType))->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON})->append(sprintf("%x", (($java::lang::Object::jloaded{'org::allbinary::logic::TsUtil'} // java::lang::Object::jload('org::allbinary::logic::TsUtil'))->getInstance()->hashCode($anyType)) & 4294967295))));
        }
        my $message = $self->{logFormatUtil}->get($className, $functionName, $specialMessage, $exception);
        print($org::allbinary::logic::communication::log::LogUtil::LOG_SUCCESS);
        print($message, "\n");
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::TsUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogFormatUtil ();
use java::lang::System ();

1;

