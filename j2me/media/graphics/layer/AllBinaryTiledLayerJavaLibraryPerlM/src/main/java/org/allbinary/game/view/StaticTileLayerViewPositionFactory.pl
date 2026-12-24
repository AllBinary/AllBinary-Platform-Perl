# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::view::StaticTileLayerViewPositionFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::view::ViewPositionFactoryInterface';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getInstance {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition'} // java::lang::Object::jload('org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition'))->new();
}

use java::lang::Object ();
# lazy: use org::allbinary::view::ViewPositionBase ();
use org::allbinary::view::ViewPositionFactoryInterface ();
# lazy: use org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition ();

1;

