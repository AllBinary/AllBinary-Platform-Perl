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
package org::allbinary::logic::communication::log::PreLogUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $LOG_SUCCESS = "org.allbinary: ";


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub put {
    my ($class, $specialMessage, $anyType, $functionName) = @_;
        'org::allbinary::logic::communication::log::PreLogUtil'->putOE($specialMessage, $anyType, $functionName, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT});
}


sub putOE {
    my ($class, $specialMessage, $anyType, $functionName, $exception) = @_;
        my $className = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{EMPTY};
        if (defined(ref($anyType))) {
            $className = ("" . ref($anyType));
        }
        my $message = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogFormatUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogFormatUtil'))->getInstance()->get($className, $functionName, $specialMessage, $exception);
        print($org::allbinary::logic::communication::log::PreLogUtil::LOG_SUCCESS);
        print($message, "\n");
}


sub putS {
    my ($class, $specialMessage, $className, $functionName) = @_;
        'org::allbinary::logic::communication::log::PreLogUtil'->putSE($specialMessage, $className, $functionName, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT});
}


sub putSE {
    my ($class, $specialMessage, $className, $functionName, $exception) = @_;
        my $message = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogFormatUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogFormatUtil'))->getInstance()->get($className, $functionName, $specialMessage, $exception);
        print($org::allbinary::logic::communication::log::PreLogUtil::LOG_SUCCESS);
        print($message, "\n");
}


sub getClassName {
    my ($class, $anyType) = @_;
        return ref($anyType);
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogFormatUtil ();
use java::lang::System ();

1;

