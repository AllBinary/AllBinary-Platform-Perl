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

package org::allbinary::view::CenterStaticViewPositionFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($self, $z) = @_;
        my $displayInfoSingleton = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        return ($java::lang::Object::jloaded{'org::allbinary::view::StaticViewPosition'} // java::lang::Object::jload('org::allbinary::view::StaticViewPosition'))->new((do { use integer; $displayInfoSingleton->getLastWidth() >> 1 }), (do { use integer; $displayInfoSingleton->getLastHeight() >> 1 }), $z);
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::view::StaticViewPosition ();

1;

