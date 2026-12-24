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

package org::allbinary::game::identification::GroupFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::identification::GroupFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{NULL_GROUP_ARRAY} = [(undef) x (0)];
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{index} = 0;
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::identification::GroupFactory::instance;
}


sub getNextGroup {
    my ($self) = @_;
        my $group = $self->{list}->{objectArray}->[$self->{index}];
        (++$self->{index} > 2147483647 && ($self->{index} = -2147483648));
        return $group;
}


sub getNextGroupByName {
    my ($self, $name) = @_;
        my $group = $self->getNextGroup();
        $group->setName($name);
        return $group;
}


sub init {
    my ($self, $groups, $nameArray) = @_;
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $TEAM = "Team ";
        $self->{list}->clear();
        $self->{index} = 0;
        my $size = $self->{list}->size();
        my $name = undef;
        while ($size < $groups) {
            $name = $stringUtil->{EMPTY_STRING};
            if ($size < scalar(@{$nameArray})) {
                $name = $nameArray->[$size];
            } else {
                $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                $name = java::lang::Object::jstring($stringMaker->append($TEAM)->appendint($size));
            }
            $self->{list}->add(($java::lang::Object::jloaded{'org::allbinary::game::identification::Group'} // java::lang::Object::jload('org::allbinary::game::identification::Group'))->new($name, ((int(((((($size + 3) & 4294967295) ^ 2147483648) - 2147483648))) + 32768) % 65536 - 32768)));
            (++$size > 2147483647 && ($size = -2147483648));
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::game::identification::Group ();

1;

