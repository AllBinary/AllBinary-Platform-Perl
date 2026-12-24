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

package org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $gameFeatureChoiceGroupsExclusive, 'java::lang::LazyStatic', sub { 'org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups'->new() };
tie our $gameFeatureChoiceGroupsMultiple, 'java::lang::LazyStatic', sub { 'org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{hashtable} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getExclusiveInstance {
    my ($class) = @_;
        return $org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups::gameFeatureChoiceGroupsExclusive;
}


sub getMultipleInstance {
    my ($class) = @_;
        return $org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups::gameFeatureChoiceGroupsMultiple;
}


sub get {
    my ($self) = @_;
        return $self->{hashtable};
}


sub add {
    my ($self, $name, $list) = @_;
        $self->{hashtable}->put($name, $list);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

