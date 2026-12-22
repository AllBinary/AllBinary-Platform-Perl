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

package org::allbinary::logic::util::cache::BasicArrayListPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::cache::AbstractArrayListPool';



sub new {
    my ($class, $cacheableInterfaceFactoryInterface) = @_;
    my $self = $class->SUPER::new($cacheableInterfaceFactoryInterface);
        # super(...) made $self above
    return $self;
}


sub clear {
    my ($self) = @_;
    return $self->SUPER::clear(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clear');
        $self->{buffers}->clear();
}


# throws Exception
sub remove {
    my ($self, $key) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::remove');
        my $size = $self->{buffers}->size();
        if ($size > 0) {
            return $self->{buffers}->removeAt((((($size - 1) & 4294967295) ^ 2147483648) - 2147483648));
        } else {
            return $self->{cacheableInterfaceFactoryInterface}->getInstance($key);
        }
}


# throws Exception
sub addAll {
    my ($self, $usedList) = @_;
    return $self->SUPER::addAll(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::addAll');
        for (my $index = $usedList->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            my $anyType = $usedList->{objectArray}->[$index];
            $self->add($anyType);
        }
        $usedList->clear();
}


# throws Exception
sub releaseUsedBackToPool {
    my ($self, $usedList) = @_;
    return $self->SUPER::releaseUsedBackToPool(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::releaseUsedBackToPool');
        for (my $index = $usedList->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            my $list = $usedList->{objectArray}->[$index];
            if ($list->size() == 0) {
                $usedList->removeAt($index);
                $self->add($list);
            }
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::logic::util::cache::AbstractArrayListPool ();

1;

