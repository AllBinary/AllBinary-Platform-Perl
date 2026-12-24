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

package org::allbinary::game::ag::ai::InputProbability;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $INPUT_PROBABILITY, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(0) };

sub _init_fields {
    my ($self) = @_;
    $self->{likelyhoodIntegerArray} = undef unless exists $self->{likelyhoodIntegerArray};
    $self->{repeatLikelyhoodIntegerArray} = undef unless exists $self->{repeatLikelyhoodIntegerArray};
    $self->{max} = 0 unless exists $self->{max};
    $self->{timeDelayHelper} = undef unless exists $self->{timeDelayHelper};
}


sub new {
    my ($class, $likelyhoodIntegerArray, $repeatLikelyhoodIntegerArray, $max, $timeDelayHelper) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{likelyhoodIntegerArray} = $likelyhoodIntegerArray;
        $self->{repeatLikelyhoodIntegerArray} = $repeatLikelyhoodIntegerArray;
        $self->{max} = $max;
        $self->{timeDelayHelper} = $timeDelayHelper;
    return $self;
}


sub getLikelyhoodIntegerArray {
    my ($self) = @_;
        return $self->{likelyhoodIntegerArray};
}


sub getRepeatLikelyhoodIntegerArray {
    my ($self) = @_;
        return $self->{repeatLikelyhoodIntegerArray};
}


sub getMax {
    my ($self) = @_;
        return $self->{max};
}


sub getTimeDelayHelper {
    my ($self) = @_;
        return $self->{timeDelayHelper};
}


sub toHashtable {
    my ($self) = @_;
        my $hashtable = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
        $hashtable->put($org::allbinary::game::ag::ai::InputProbability::INPUT_PROBABILITY, $self);
        return $hashtable;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::ABHashtable ();

1;

