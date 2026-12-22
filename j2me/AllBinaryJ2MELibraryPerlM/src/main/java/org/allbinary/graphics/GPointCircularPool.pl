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

package org::allbinary::graphics::GPointCircularPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::cache::BaseCircularPool';



sub new {
    my ($class, $size) = @_;
    my $self = $class->SUPER::new();
        $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance($size);
        $self->{OBJECT_ARRAY} = [(undef) x ($size)];
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            do { my $ja = $self->{OBJECT_ARRAY}; my $ji = $index; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::graphics::CustomGPoint'} // java::lang::Object::jload('org::allbinary::graphics::CustomGPoint'))->getInstance3(0, 0) };
        }
    return $self;
}

use java::lang::Object ();
use org::allbinary::logic::util::cache::BaseCircularPool ();
# lazy: use org::allbinary::util::CircularIndexUtil ();
# lazy: use org::allbinary::graphics::CustomGPoint ();

1;

