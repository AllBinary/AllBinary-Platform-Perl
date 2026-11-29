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
    $self->{ALPHA} = 0xFF000000;
    $self->{isAlpha} = 1;
    $self->{ffOpaque} = 1;
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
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
        $value = ($red << 16) | $value;
        $value = ($green << 8) | $value;
        $value = $blue | $value;
        return unpack('l', pack('L', ($value) & 0xffffffff));
}


sub getARGB {
    my ($self, $alphaValue, $r, $g, $b) = @_;
        return unpack('l', pack('L', ((($alphaValue << 24) & $self->{ALPHA}) + (($r << 16) & 0x00FF0000) + (($g << 8) & 0x0000FF00) + ($b & 0x000000FF)) & 0xffffffff));
}


sub get {
    my ($self, $alphaValue, $color) = @_;
        return unpack('l', pack('L', ((($alphaValue << 24) & $self->{ALPHA}) + $color) & 0xffffffff));
}


sub invert {
    my ($self, $color) = @_;
        return unpack('l', pack('L', ((0xFFFFFF - $color) | $self->{ALPHA}) & 0xffffffff));
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

