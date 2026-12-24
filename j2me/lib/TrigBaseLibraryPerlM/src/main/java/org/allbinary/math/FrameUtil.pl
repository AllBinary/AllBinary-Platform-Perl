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

package org::allbinary::math::FrameUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::math::FrameUtil'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::math::FrameUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getFrameForAngle {
    my ($self, $angle, $angleIncrement) = @_;
        return ((((int($self->adjustAngleToFrameAngle($angle) / $angleIncrement)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getFrameAngle {
    my ($self, $frame, $angleIncrement) = @_;
        my $frameAngle = (((((((($angleIncrement * $frame) & 4294967295) ^ 2147483648) - 2147483648) - 90) & 4294967295) ^ 2147483648) - 2147483648);
        return $self->adjustAngleToFrameAngle($frameAngle);
}


sub adjustAngleToFrameAngle {
    my ($self, $currentAngle) = @_;
        my $angleFactory = ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance();
        if ($currentAngle > 359) {
            $currentAngle = ((((($currentAngle - $angleFactory->{TOTAL_ANGLE}) & 4294967295) ^ 2147483648) - 2147483648));
            while ($currentAngle > 359) {
                $currentAngle = ((((($currentAngle - $angleFactory->{TOTAL_ANGLE}) & 4294967295) ^ 2147483648) - 2147483648));
            }
        }
        if ($currentAngle < 0) {
            $currentAngle = ((((($currentAngle + $angleFactory->{TOTAL_ANGLE}) & 4294967295) ^ 2147483648) - 2147483648));
            while ($currentAngle < 0) {
                $currentAngle = ((((($currentAngle + $angleFactory->{TOTAL_ANGLE}) & 4294967295) ^ 2147483648) - 2147483648));
            }
        }
        return $currentAngle;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use jsinterop::annotations::JsType ();
# use jsinterop::annotations::JsMethod ();
# use jsinterop::annotations::JsConstructor ();
# lazy: use org::allbinary::math::AngleFactory ();

1;

