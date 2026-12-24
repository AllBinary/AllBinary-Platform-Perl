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

package org::allbinary::game::configuration::feature::MainFeatureFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::configuration::feature::MainFeatureFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{FULL_SCREEN} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Feature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Feature'))->new("Full Screen");
    $self->{TITLE_BAR} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Feature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Feature'))->new("Title Bar");
    $self->{STATIC} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Feature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Feature'))->new("Static Dependent Feature");
    $self->{LOAD_ONDEMAND} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Feature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Feature'))->new("Load OnDemand");
    $self->{LOAD_ALL} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Feature'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Feature'))->new("Load All");
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::configuration::feature::MainFeatureFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::feature::Feature ();

1;

