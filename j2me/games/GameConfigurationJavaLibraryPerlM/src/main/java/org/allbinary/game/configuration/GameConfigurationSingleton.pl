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

package org::allbinary::game::configuration::GameConfigurationSingleton;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::configuration::GameConfigurationSingleton'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{list} = undef unless exists $self->{list};
    $self->{hashtable} = undef unless exists $self->{hashtable};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::configuration::GameConfigurationSingleton::SINGLETON;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->{hashtable} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
    return $self;
}


sub getInstanceByName {
    my ($self, $name) = @_;
        return $self->{hashtable}->get($name);
}


sub getOptionsBasicArrayList {
    my ($self) = @_;
        return $self->{list};
}


sub add {
    my ($self, $gameConfiguration) = @_;
        $self->{list}->add($gameConfiguration);
}


sub getHashtable {
    my ($self) = @_;
        return $self->{hashtable};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

