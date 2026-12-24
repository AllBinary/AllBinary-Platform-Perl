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
package org::allbinary::logic::communication::log::LogFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $LOG, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::Log'} // java::lang::Object::jload('org::allbinary::logic::communication::log::Log'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT}) };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstanceD {
    my ($class) = @_;
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $nullUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance();
        return ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::Log'} // java::lang::Object::jload('org::allbinary::logic::communication::log::Log'))->new($stringUtil->{EMPTY_STRING}, $nullUtil->{NULL_OBJECT}, $stringUtil->{EMPTY_STRING}, $nullUtil->{NULL_OBJECT});
}


sub getInstance {
    my ($class, $specialMessage, $anyType, $functionName, $exception) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::Log'} // java::lang::Object::jload('org::allbinary::logic::communication::log::Log'))->new($specialMessage, $anyType, $functionName, $exception);
}


sub getInstanceF {
    my ($class, $specialMessage, $anyType, $functionName) = @_;
        return $org::allbinary::logic::communication::log::LogFactory::LOG;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::Log ();

1;

