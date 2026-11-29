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

package org::allbinary::media::AllBinaryNoVibration;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::AllBinaryVibrationME';

tie our $NO_VIBRATION, 'java::lang::LazyStatic', sub { 'org::allbinary::media::AllBinaryNoVibration'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub vibrate {
    my ($self, $duration, $type, $volume) = @_;
    return $self->SUPER::vibrate(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::vibrate');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::media::AllBinaryVibrationME ();

1;

