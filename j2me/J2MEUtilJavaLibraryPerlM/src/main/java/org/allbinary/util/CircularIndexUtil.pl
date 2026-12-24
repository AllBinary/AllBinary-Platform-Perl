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

package org::allbinary::util::CircularIndexUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NULL_CIRCULAR_INDEX_UTIL, 'java::lang::LazyStatic', sub { 'org::allbinary::util::CircularIndexUtil'->new(0, 0) };

sub _init_fields {
    my ($self) = @_;
    $self->{index} = 0;
    $self->{lastIndex} = 0;
    $self->{size} = 0;
}


sub new {
    my ($class, $index, $size) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setSize($size);
        $self->setIndex($index);
    return $self;
}


sub next {
    my ($self) = @_;
        if ($self->{index} >= $self->{lastIndex}) {
            $self->{index} = 0;
        } else {
            (++$self->{index} > 2147483647 && ($self->{index} = -2147483648));
        }
        return $self->{index};
}


sub previous {
    my ($self) = @_;
        if ($self->{index} < 1) {
            $self->{index} = $self->{lastIndex};
        } else {
            (--$self->{index} < -2147483648 && ($self->{index} = 2147483647));
        }
        return $self->{index};
}


sub setIndex {
    my ($self, $index) = @_;
        if ($index > $self->{lastIndex}) {
            return;
        }
        $self->{index} = $index;
}


sub getIndex {
    my ($self) = @_;
        return $self->{index};
}


sub createInstance {
    my ($class, $max) = @_;
        return 'org::allbinary::util::CircularIndexUtil'->new(0, $max);
}


sub createInstanceAt {
    my ($class, $index, $max) = @_;
        return 'org::allbinary::util::CircularIndexUtil'->new($index, $max);
}


sub setSize {
    my ($self, $size) = @_;
        $self->{size} = $size;
        $self->{lastIndex} = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{index} = 0;
}


sub getSize {
    my ($self) = @_;
        return $self->{size};
}


sub toString {
    my ($self) = @_;
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{INDEX_LABEL})->appendint($self->{index})->append("lastIndex: ")->appendint($self->{lastIndex})->append("size: ")->appendint($self->{size}));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use jsinterop::annotations::JsType ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonLabels ();
# use jsinterop::annotations::JsMethod ();
# use jsinterop::annotations::JsConstructor ();
# use jsinterop::annotations::JsProperty ();

1;

