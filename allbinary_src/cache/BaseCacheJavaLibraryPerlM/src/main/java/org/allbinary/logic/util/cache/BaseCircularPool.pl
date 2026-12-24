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

package org::allbinary::logic::util::cache::BaseCircularPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{circularIndexUtil} = ($org::allbinary::util::CircularIndexUtil::NULL_CIRCULAR_INDEX_UTIL // java::lang::Object::jstatic('org::allbinary::util::CircularIndexUtil', 'NULL_CIRCULAR_INDEX_UTIL'));
    $self->{OBJECT_ARRAY} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT_ARRAY};
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getNextInstance {
    my ($self) = @_;
        my $anyType = $self->{OBJECT_ARRAY}->[$self->{circularIndexUtil}->getIndex()];
        $self->{circularIndexUtil}->next();
        return $anyType;
}


sub init {
    my ($self, $allBinaryObjectFactoryInterface) = @_;
        $self->{circularIndexUtil}->setIndex(0);
        my $size = $self->{circularIndexUtil}->getSize();
        for (my $index = 0; $index < $size; $index++) {
            do { my $ja = $self->{OBJECT_ARRAY}; my $ji = $index; $ja->[$ji] = $allBinaryObjectFactoryInterface->getInstance() };
        }
}


# throws Exception
sub getInstance {
    my ($self, $index) = @_;
        return $self->{OBJECT_ARRAY}->[$index];
}

use java::lang::Object ();
# use jsinterop::annotations::JsType ();
# lazy: use org::allbinary::logic::NullUtil ();
use org::allbinary::util::CircularIndexUtil ();
# use jsinterop::annotations::JsMethod ();
# use jsinterop::annotations::JsProperty ();

1;

