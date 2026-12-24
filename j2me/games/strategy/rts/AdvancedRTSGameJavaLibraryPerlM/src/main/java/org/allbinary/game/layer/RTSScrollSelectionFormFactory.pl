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

package org::allbinary::game::layer::RTSScrollSelectionFormFactory;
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


# throws Exception
sub getInstance {
    my ($class, $formLabel, $items) = @_;
        my $basicColorFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
        my $touchButtonLocationHelper = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonLocationHelper'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonLocationHelper'))->new();
        my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        my $menuX = ((((($java::lang::Object::jloaded{'org::allbinary::input::motion::button::CommonButtons'} // java::lang::Object::jload('org::allbinary::input::motion::button::CommonButtons'))->getInstance()->{STANDARD_BUTTON_SIZE} + $touchButtonLocationHelper->getColumnsRemainderHalf()) & 4294967295) ^ 2147483648) - 2147483648);
        my $width = (((($displayInfo->getLastWidth() - ((((($menuX * 2) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        my $menuRectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY($menuX, 16), $width, ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::CommonButtons'} // java::lang::Object::jload('org::allbinary::input::motion::button::CommonButtons'))->getInstance()->{STANDARD_BUTTON_SIZE});
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::form::MultipleScrollSelectionHorizontalForm'} // java::lang::Object::jload('org::allbinary::graphics::form::MultipleScrollSelectionHorizontalForm'))->createForm($formLabel, $items, $menuRectangle, ($java::lang::Object::jloaded{'org::allbinary::graphics::form::FormTypeFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::FormTypeFactory'))->getInstance()->{HORIZONTAL_FORM}, 0, $basicColorFactory->{BLACK}, $basicColorFactory->{WHITE});
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::form::FormTypeFactory ();
# lazy: use org::allbinary::graphics::form::MultipleScrollSelectionHorizontalForm ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionForm ();
# lazy: use org::allbinary::input::motion::button::CommonButtons ();
# lazy: use org::allbinary::input::motion::button::TouchButtonLocationHelper ();

1;

