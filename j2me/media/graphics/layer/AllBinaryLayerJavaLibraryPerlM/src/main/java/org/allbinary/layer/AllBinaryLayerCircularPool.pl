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

package org::allbinary::layer::AllBinaryLayerCircularPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::cache::BaseCircularPool';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


# throws Exception
sub initAllBinaryLayerCircularPool {
    my ($self, $allbinaryLayerFactoryInterface, $total) = @_;
    return $self->SUPER::initAllBinaryLayerCircularPool(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::initAllBinaryLayerCircularPool');
        $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance($total);
        $self->{OBJECT_ARRAY} = [(undef) x ($total)];
        for (my $localIndex = 0; $localIndex < $total; $localIndex++) {
            do { my $ja = $self->{OBJECT_ARRAY}; my $ji = $localIndex; $ja->[$ji] = $allbinaryLayerFactoryInterface->getInstance() };
        }
}

use java::lang::Object ();
use org::allbinary::logic::util::cache::BaseCircularPool ();
# lazy: use org::allbinary::util::CircularIndexUtil ();

1;

