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

package org::allbinary::game::configuration::event::ChangedGameFeatureListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::configuration::event::BaseChangedGameFeatureListener';

tie our $gameFeatureListener, 'java::lang::LazyStatic', sub { 'org::allbinary::game::configuration::event::ChangedGameFeatureListener'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::configuration::event::ChangedGameFeatureListener::gameFeatureListener;
}


sub isChangedGameConfiguration {
    my ($self, $gameConfiguration) = @_;
    return $self->SUPER::isChangedGameConfiguration(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::configuration::GameConfiguration'))) && __PACKAGE__->can('SUPER::isChangedGameConfiguration');
        return $self->{list}->contains($gameConfiguration);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::GameConfiguration ();
use org::allbinary::game::configuration::event::BaseChangedGameFeatureListener ();

1;

