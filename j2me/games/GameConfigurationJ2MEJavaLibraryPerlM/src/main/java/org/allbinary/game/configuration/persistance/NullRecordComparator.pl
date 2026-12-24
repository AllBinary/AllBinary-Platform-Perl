# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::game::configuration::persistance::NullRecordComparator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','javax::microedition::rms::RecordComparator';

tie our $NULL_RECORD_COMPARATOR, 'java::lang::LazyStatic', sub { 'org::allbinary::game::configuration::persistance::NullRecordComparator'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub compare {
    my ($self, $rec1, $rec2) = @_;
        return 0;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::rms::RecordComparator ();

1;

