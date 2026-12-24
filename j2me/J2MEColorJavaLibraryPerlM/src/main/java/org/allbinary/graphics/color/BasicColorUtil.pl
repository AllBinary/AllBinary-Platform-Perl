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

package org::allbinary::graphics::color::BasicColorUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::color::BasicColorUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{ZERO_ARRAY} = [(undef) x (0)];
    $self->{ALPHA} = ((((0xFF000000) & 4294967295) ^ 2147483648) - 2147483648);
    $self->{isAlpha} = 1;
    $self->{ffOpaque} = 1;
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::color::BasicColorUtil::instance;
}


sub getRGB {
    my ($self, $red, $green, $blue) = @_;
        my $value = 0;
        if ($self->{isAlpha}) {
            if ($self->{ffOpaque}) {
                $value = $self->{ALPHA};
            }
        }
        $value = ((((((((($red << 16) & 4294967295) ^ 2147483648) - 2147483648)) | $value) & 4294967295) ^ 2147483648) - 2147483648);
        $value = ((((((((($green << 8) & 4294967295) ^ 2147483648) - 2147483648)) | $value) & 4294967295) ^ 2147483648) - 2147483648);
        $value = (((($blue | $value) & 4294967295) ^ 2147483648) - 2147483648);
        return $value;
}


sub getARGB {
    my ($self, $alphaValue, $r, $g, $b) = @_;
        return (((((((((((((($alphaValue << 24) & 4294967295) ^ 2147483648) - 2147483648)) & $self->{ALPHA}) & 4294967295) ^ 2147483648) - 2147483648)) + (((((((((($r << 16) & 4294967295) ^ 2147483648) - 2147483648)) & 0x00FF0000) & 4294967295) ^ 2147483648) - 2147483648)) + (((((((((($g << 8) & 4294967295) ^ 2147483648) - 2147483648)) & 0x0000FF00) & 4294967295) ^ 2147483648) - 2147483648)) + ((((($b & 0x000000FF) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
}


sub get {
    my ($self, $alphaValue, $color) = @_;
        return (((((((((((((($alphaValue << 24) & 4294967295) ^ 2147483648) - 2147483648)) & $self->{ALPHA}) & 4294967295) ^ 2147483648) - 2147483648)) + $color) & 4294967295) ^ 2147483648) - 2147483648);
}


sub invert {
    my ($self, $color) = @_;
        return (((((((((0xFFFFFF - $color) & 4294967295) ^ 2147483648) - 2147483648)) | $self->{ALPHA}) & 4294967295) ^ 2147483648) - 2147483648);
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

