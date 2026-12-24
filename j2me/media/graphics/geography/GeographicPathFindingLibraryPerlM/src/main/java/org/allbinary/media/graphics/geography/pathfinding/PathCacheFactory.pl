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

package org::allbinary::media::graphics::geography::pathfinding::PathCacheFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $pathFactory, 'java::lang::LazyStatic', sub { 'org::allbinary::media::graphics::geography::pathfinding::PathCacheFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{basicArrayListUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance();
    $self->{hashtable} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::graphics::geography::pathfinding::PathCacheFactory::pathFactory;
}


sub getSize {
    my ($self) = @_;
        return $self->{hashtable}->size();
}


sub add {
    my ($self, $pathId, $list) = @_;
        $self->{hashtable}->put($pathId, $list);
}


sub remove {
    my ($self, $pathId) = @_;
        $self->{hashtable}->remove($pathId);
}


# throws Exception
sub removeAll {
    my ($self) = @_;
        $self->{hashtable}->clear();
        if ($self->{hashtable}->size() > 0) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Did not clear");
        }
}


# throws Exception
sub getOrCreate {
    my ($self, $pathIdInteger) = @_;
        my $listCanBeNull = $self->{hashtable}->get($pathIdInteger);
        if (!defined($listCanBeNull)) {
            $listCanBeNull = $self->{basicArrayListUtil}->getImmutableInstance();
        }
        return $listCanBeNull;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();

1;

