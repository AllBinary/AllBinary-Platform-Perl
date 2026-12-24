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

package org::allbinary::input::motion::button::TouchButtonsPaintableCompositeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class, $inputMappingInterface, $basicColor) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonsPaintableComposite'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonsPaintableComposite'))->new($inputMappingInterface, $basicColor);
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::mapping::InputMappingInterface ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::paint::ProcessPaintable ();
# lazy: use org::allbinary::input::motion::button::TouchButtonsPaintableComposite ();

1;

