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

package org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction::instance = 'org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction'->new();
        }
        return $org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new("Diagonal Down Right Action", ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance()->{DIAGONAL_DOWN_RIGHT}, ($java::lang::Object::jloaded{'org::allbinary::game::input::PlatformInputMappingFactory'} // java::lang::Object::jload('org::allbinary::game::input::PlatformInputMappingFactory'))->getInstance()->getPersistentInputMappingInstance()->getInputMapping());
        # super(...) made $self above
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::PlatformInputMappingFactory ();
use org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::logic::NullUtil ();

1;

