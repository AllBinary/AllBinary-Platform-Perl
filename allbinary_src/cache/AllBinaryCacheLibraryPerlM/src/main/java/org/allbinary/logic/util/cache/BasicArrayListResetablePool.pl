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

package org::allbinary::logic::util::cache::BasicArrayListResetablePool;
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

use java::lang::Object ();
use org::allbinary::logic::util::cache::AbstractArrayListPool ();

1;

