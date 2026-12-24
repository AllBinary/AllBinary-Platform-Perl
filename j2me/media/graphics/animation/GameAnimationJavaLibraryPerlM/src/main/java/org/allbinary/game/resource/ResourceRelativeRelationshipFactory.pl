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

package org::allbinary::game::resource::ResourceRelativeRelationshipFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::resource::ResourceRelativeRelationshipFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{basicArrayListUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance();
    $self->{hashtable} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
    $self->{initialized} = 0 unless exists $self->{initialized};
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub init {
    my ($self, $level) = @_;
        $self->setInitialized(1);
}


# throws Exception
sub getResourceRelativeRelationshipList {
    my ($self, $resource) = @_;
        my $listCanBeNull = $self->{hashtable}->get($resource);
        if (!defined($listCanBeNull)) {
            return $self->{basicArrayListUtil}->getImmutableInstance();
        }
        return $listCanBeNull;
}


# throws Exception
sub addResourceRelativeRelationship {
    my ($self, $resource, $hardPoint) = @_;
        my $list = $self->getResourceRelativeRelationshipList($resource);
        if (java::lang::Object::jsame($list, $self->{basicArrayListUtil}->getImmutableInstance())
            ) {
            $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        }
        $list->add($hardPoint);
        $self->{hashtable}->put($resource, $list);
}


sub isLoadingLevel {
    my ($self, $level) = @_;
        return 0;
}


sub isFeature {
    my ($self) = @_;
        return 0;
}


sub setInitialized {
    my ($self, $initialized) = @_;
        $self->{initialized} = $initialized;
}


sub isInitialized {
    my ($self) = @_;
        return $self->{initialized};
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::RelativeRelationship ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::game::resource::ResourceRelativeRelationshipFactoryInterface ();

1;

