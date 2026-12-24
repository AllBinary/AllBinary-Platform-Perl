#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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

package org::allbinary::android::input::motion::ActivityFractureInputUtilFactory;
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


sub getInstance {
    my ($class) = @_;
        my $SDK_VERSION = ($java::lang::Object::jloaded{'org::allbinary::android::AndroidInfoFactory'} // java::lang::Object::jload('org::allbinary::android::AndroidInfoFactory'))->getInstance()->getVersion();
        if ($SDK_VERSION <= 4) {
            return ($java::lang::Object::jloaded{'org::allbinary::android::api1::ActivityFractureUtilAPI1'} // java::lang::Object::jload('org::allbinary::android::api1::ActivityFractureUtilAPI1'))->getInstance();
        } elsif ($SDK_VERSION <= 15) {
            return ($java::lang::Object::jloaded{'org::allbinary::android::api5::ActivityFractureUtilAPI5'} // java::lang::Object::jload('org::allbinary::android::api5::ActivityFractureUtilAPI5'))->getInstance();
        } elsif ($SDK_VERSION <= 16) {
            return ($java::lang::Object::jloaded{'org::allbinary::android::api16::ActivityFractureUtilAPI16'} // java::lang::Object::jload('org::allbinary::android::api16::ActivityFractureUtilAPI16'))->getInstance();
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::android::api19::ActivityFractureUtilAPI19'} // java::lang::Object::jload('org::allbinary::android::api19::ActivityFractureUtilAPI19'))->getInstance();
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::android::ActivityFractureUtil ();
# lazy: use org::allbinary::android::AndroidInfoFactory ();
# lazy: use org::allbinary::android::api1::ActivityFractureUtilAPI1 ();
# lazy: use org::allbinary::android::api16::ActivityFractureUtilAPI16 ();
# lazy: use org::allbinary::android::api19::ActivityFractureUtilAPI19 ();
# lazy: use org::allbinary::android::api5::ActivityFractureUtilAPI5 ();

1;

