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

package org::allbinary::logic::java::number::LongUtil;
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


sub fillIn {
    my ($class, $end) = @_;
        my $frameStringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        if (java::lang::Object::jstring_call($frameStringBuffer, 'length') < ($org::allbinary::logic::java::number::LongData::MAX_LONG_LENGTH // java::lang::Object::jstatic('org::allbinary::logic::java::number::LongData', 'MAX_LONG_LENGTH'))) {
            my $commonPhoneStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance();
            my $size = ((((($org::allbinary::logic::java::number::LongData::MAX_LONG_LENGTH // java::lang::Object::jstatic('org::allbinary::logic::java::number::LongData', 'MAX_LONG_LENGTH')) - java::lang::Object::jstring_call($frameStringBuffer, 'length')) & 4294967295) ^ 2147483648) - 2147483648);
            for (my $index = 0; $index < $size; $index++) {
                $frameStringBuffer->append($commonPhoneStrings->{ZERO});
            }
        }
        $frameStringBuffer->append($end);
        return java::lang::Object::jstring($frameStringBuffer);
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
use org::allbinary::logic::java::number::LongData ();

1;

