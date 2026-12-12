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

package org::allbinary::graphics::RelativeRelationship;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NULL_RELATIVE_RELATIONSHIP, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::RelativeRelationship'->new(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO}, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance()) };

sub _init_fields {
    my ($self) = @_;
    $self->{typesAllowedList} = undef unless exists $self->{typesAllowedList};
    $self->{x} = 0 unless exists $self->{x};
    $self->{y} = 0 unless exists $self->{y};
    $self->{z} = 0 unless exists $self->{z};
}


sub new {
    my ($class, $point, $typesAllowedList) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{x} = $point->getX();
        $self->{y} = $point->getY();
        $self->{z} = $point->getZ();
        $self->{typesAllowedList} = $typesAllowedList;
    return $self;
}


sub getX {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{x}) & 0xffffffff));
}


sub getY {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{y}) & 0xffffffff));
}


sub getZ {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{z}) & 0xffffffff));
}


sub getTypesAllowedList {
    my ($self) = @_;
        return $self->{typesAllowedList};
}


sub setTypesAllowedList {
    my ($self, $typesAllowedList) = @_;
        $self->{typesAllowedList} = $typesAllowedList;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
# lazy: use org::allbinary::graphics::PointFactory ();

1;

