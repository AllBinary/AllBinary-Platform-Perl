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
package org::allbinary::logic::communication::log::LogFormatUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::communication::log::LogFormatUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{timeStampUtil} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeStampUtil'} // java::lang::Object::jload('org::allbinary::time::TimeStampUtil'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{NONE} = "None";
    $self->{LOG_ERROR} = "\nLog-Error: ";
    $self->{EMPTY} = "Empty";
    $self->{STACK_TRACE} = "\nStack Trace: ";
    $self->{TIME} = "Time: ";
    $self->{CLASS_NAME} = $self->{commonSeps}->{SPACE};
    $self->{FUNCTION_CALL} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{COLON_SEP};
    $self->{SPECIAL_MESSAGE} = "> ";
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
    $self->{exceptionUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::java::exception::ExceptionUtil'} // java::lang::Object::jload('org::allbinary::logic::java::exception::ExceptionUtil'))->getInstance();
    $self->{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::communication::log::LogFormatUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub get {
    my ($self, $className, $functionName, $specialMessage, $exception) = @_;
        my $stringBuffer = $self->getF($className, $functionName);
        $stringBuffer->append($self->getO($exception));
        $stringBuffer->append($self->{SPECIAL_MESSAGE});
        $stringBuffer->append($specialMessage);
        $stringBuffer->append($self->{commonSeps}->{NEW_LINE});
        return java::lang::Object::jstring($stringBuffer);
}


sub getS {
    my ($self, $className, $functionName, $specialMessage) = @_;
        my $stringBuffer = $self->getF($className, $functionName);
        $stringBuffer->append($self->{SPECIAL_MESSAGE});
        $stringBuffer->append($specialMessage);
        $stringBuffer->append($self->{commonSeps}->{NEW_LINE});
        return java::lang::Object::jstring($stringBuffer);
}


sub getF {
    my ($self, $className, $functionName) = @_;
        if (!defined($functionName)) {
            $functionName = $self->{NONE};
        }
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{TIME});
        $stringBuffer->append($self->{timeStampUtil}->getAsString());
        $stringBuffer->append($self->{CLASS_NAME});
        $stringBuffer->append($className);
        $stringBuffer->append($self->{FUNCTION_CALL});
        $stringBuffer->append($functionName);
        return $stringBuffer;
}


sub getO {
    my ($self, $exception) = @_;
        if (!java::lang::Object::jsame($exception, $self->{nullUtil}->{NULL_OBJECT})
            ) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append($self->{LOG_ERROR});
            my $exceptionAsString = java::lang::Object::jstring($exception);
            if (defined($exceptionAsString)) {
                $stringBuffer->append($exceptionAsString);
            } else {
                $stringBuffer->append($self->{EMPTY});
            }
            $stringBuffer->append($self->{STACK_TRACE});
            if (!java::lang::Object::jsame($exception, $self->{nullUtil}->{NULL_OBJECT})
            ) {
                $stringBuffer->append($self->{exceptionUtil}->getStackTrace($exception));
            } else {
                $stringBuffer->append($self->{stringUtil}->{NULL_STRING});
            }
            return java::lang::Object::jstring($stringBuffer);
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::java::exception::ExceptionUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::time::TimeStampUtil ();

1;

