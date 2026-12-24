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

#import org.allbinary.logic.communication.log.PreLogUtil;
package org::allbinary::AppletUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $applet = 0;


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub setApplet {
    my ($class) = @_;
        $org::allbinary::AppletUtil::applet = 1;
}


sub isAppletLoader {
    my ($class, $anyType) = @_;
        return $org::allbinary::AppletUtil::applet;
}

use java::lang::Object ();

1;

