# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::PostGameCommandFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::PostGameCommandFactory'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::PostGameCommandFactory::instance;
}


sub addCommands {
    my ($self, $canvas) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MultiPlayerGameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MultiPlayerGameFeatureFactory'))->getInstance()->addCommands($canvas);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::feature::MultiPlayerGameFeatureFactory ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();

1;

