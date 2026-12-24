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


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::communication::log::LogUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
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
        ($java::lang::Object::jloaded{'org::allbinary::log::FileLog'} // java::lang::Object::jload('org::allbinary::log::FileLog'))->put($specialMessage, $anyType, $functionName);
}


sub putFS {
    my ($self, $specialMessage, $className, $functionName) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::log::FileLog'} // java::lang::Object::jload('org::allbinary::log::FileLog'))->put($specialMessage, $className, $functionName);
}


sub put {
    my ($self, $specialMessage, $anyType, $functionName, $exception) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::log::FileLog'} // java::lang::Object::jload('org::allbinary::log::FileLog'))->put($specialMessage, $anyType, $functionName, $exception);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::log::FileLog ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();

1;

