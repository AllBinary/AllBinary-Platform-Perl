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

package org::allbinary::graphics::form::CommandCurrentSelectionFormFactory;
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
    my ($class, $title, $items, $rectangle, $formType, $border, $moveForSmallScreen, $backgroundBasicColor, $foregroundBasicColor) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::TouchFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::TouchFeatureFactory'))->getInstance()->{TOUCH_ENABLED})) {
            my $scrollSelectionForm = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::CommandCurrentSelectionForm'} // java::lang::Object::jload('org::allbinary::graphics::form::CommandCurrentSelectionForm'))->new($title, $items, $border, $moveForSmallScreen, $backgroundBasicColor, $foregroundBasicColor);
            $scrollSelectionForm->init($rectangle, $formType);
            return $scrollSelectionForm;
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScrollSelectionFormNoneFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::ScrollSelectionFormNoneFactory'))->getInstance();
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::TouchFeatureFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionFormNoneFactory ();
# lazy: use org::allbinary::graphics::form::CommandCurrentSelectionForm ();

1;

