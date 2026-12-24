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

package org::allbinary::logic::math::permutations::OrderedObjectArrayPermutationUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::math::permutations::OrderedObjectArrayPermutationUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{TOTAL_ITERATIONS_TABLE} = "Total Iterations: ";
    $self->{FINISHED} = "\nFINISHED";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::math::permutations::OrderedObjectArrayPermutationUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getNext {
    my ($self, $data) = @_;
        my $length = scalar(@{$data});
        my $i = (((($length - 1) & 4294967295) ^ 2147483648) - 2147483648);
        my $tsUtil = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
        while ($tsUtil->hashCode($data->[$i - 1]) >= $tsUtil->hashCode($data->[$i])) {
            $i = (((($i - 1) & 4294967295) ^ 2147483648) - 2147483648);
        }
        my $j = $length;
        while ($tsUtil->hashCode($data->[$j - 1]) <= $tsUtil->hashCode($data->[$i - 1])) {
            $j = (((($j - 1) & 4294967295) ^ 2147483648) - 2147483648);
        }
        $self->swap($data, (((($i - 1) & 4294967295) ^ 2147483648) - 2147483648), (((($j - 1) & 4294967295) ^ 2147483648) - 2147483648));
        (++$i > 2147483647 && ($i = -2147483648));
        $j = $length;
        while ($i < $j) {
            $self->swap($data, (((($i - 1) & 4294967295) ^ 2147483648) - 2147483648), (((($j - 1) & 4294967295) ^ 2147483648) - 2147483648));
            (++$i > 2147483647 && ($i = -2147483648));
            (--$j < -2147483648 && ($j = 2147483647));
        }
}


sub swap {
    my ($self, $data, $a, $b) = @_;
        my $temp = $data->[$a];
        $data->[$a] = $data->[$b];
        $data->[$b] = $temp;
}


sub factorial {
    my ($self, $dataLength) = @_;
        my $temp = 1;
        if ($dataLength > 1) {
            for (my $i = 1; $i <= $dataLength; $i++) {
                $temp = do { use integer; $temp * ($i) };
            }
        }
        return $temp;
}


sub generate {
    my ($self, $data, $visitor) = @_;
        my $iterations = $self->factorial(scalar(@{$data}));
        print($self->{TOTAL_ITERATIONS_TABLE});
        print($iterations, "\n");
        for (my $count = 0; $count < do { use integer; $iterations - 1 }; $count = do { use integer; $count + 1 }) {
            $self->getNext($data);
            $visitor->visit($self);
        }
        print($self->{FINISHED}, "\n");
}


sub main {
    my ($class, $args) = @_;
        my $TOTAL = 7;
        my $data = [(undef) x ($TOTAL)];
        for (my $i = 0; $i < $TOTAL; $i++) {
            $data->[$i] = ($java::lang::Object::jloaded{'org::allbinary::logic::math::permutations::ComparableObject'} // java::lang::Object::jload('org::allbinary::logic::math::permutations::ComparableObject'))->new();
        }
        'java::util::Arrays'->sort($data);
        my $permutationVisitor = ($java::lang::Object::jloaded{'org::allbinary::logic::math::permutations::ObjectPermutationVisitor'} // java::lang::Object::jload('org::allbinary::logic::math::permutations::ObjectPermutationVisitor'))->new($data);
        my $ORIGINAL_DATA_LABEL = "Original Data: ";
        print($ORIGINAL_DATA_LABEL);
        $permutationVisitor->visit($data);
        'org::allbinary::logic::math::permutations::OrderedObjectArrayPermutationUtil'->getInstance()->generate($data, $permutationVisitor);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::util::Arrays ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::util::visitor::Visitor ();
use java::lang::System ();
# lazy: use org::allbinary::logic::math::permutations::ComparableObject ();
# lazy: use org::allbinary::logic::math::permutations::ObjectPermutationVisitor ();

1;

