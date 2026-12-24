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

package org::allbinary::game::resource::ResourceLoadingLevelFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::resource::ResourceLoadingLevelFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{LOAD_EARLY} = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevel'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevel'))->new("Load Early", 2147483647);
    $self->{LOAD_TOUCH} = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevel'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevel'))->new("Load Touch", ((((2147483647 - 1) & 4294967295) ^ 2147483648) - 2147483648));
    $self->{LOAD_GAME} = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevel'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevel'))->new("Load Game", ((((2147483647 - 2) & 4294967295) ^ 2147483648) - 2147483648));
    $self->{LEVEL} = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevel'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevel'))->new("Level", ((((2147483647 - 99) & 4294967295) ^ 2147483648) - 2147483648));
    $self->{MAX_LEVEL} = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevel'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevel'))->new("Max Level", ((((2147483647 - 100) & 4294967295) ^ 2147483648) - 2147483648));
    $self->{LOAD_ALL} = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevel'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevel'))->new("Load All", -1);
    $self->{RESOURCE_LOADING_LEVEL_ARRAY} = [$self->{LOAD_ALL}, $self->{MAX_LEVEL}, $self->{LEVEL}, $self->{LOAD_GAME}, $self->{LOAD_TOUCH}, $self->{LOAD_EARLY}];
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::resource::ResourceLoadingLevelFactory::instance;
}


sub getLevelString {
    my ($self, $level) = @_;
        for (my $index = 0; $index < scalar(@{$self->{RESOURCE_LOADING_LEVEL_ARRAY}}); $index++) {
            if ($level == $self->{RESOURCE_LOADING_LEVEL_ARRAY}->[$index]->getLevel()) {
                return $self->{RESOURCE_LOADING_LEVEL_ARRAY}->[$index]->getName();
            }
        }
        return ("" . ($level));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::resource::ResourceLoadingLevel ();

1;

