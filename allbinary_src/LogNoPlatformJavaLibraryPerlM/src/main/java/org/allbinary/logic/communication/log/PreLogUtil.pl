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

#NoPlatform
package org::allbinary::logic::communication::log::PreLogUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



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
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub putSE {
    my ($class, $specialMessage, $className, $functionName, $exception) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::NullUtil ();

1;

