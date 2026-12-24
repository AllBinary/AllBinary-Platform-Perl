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

package org::allbinary::graphics::form::item::LimitCommandsVisitor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::visitor::Visitor';


sub _init_fields {
    my ($self) = @_;
    $self->{isNotSmallDisplay} = 0 unless exists $self->{isNotSmallDisplay};
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'isNotSmallDisplay'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        $self->{isNotSmallDisplay} = ($displayInfo->isPortrait() && $displayInfo->getLastHeight() > ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScreenInfo'} // java::lang::Object::jload('org::allbinary::graphics::form::ScreenInfo'))->getInstance()->{SMALL_WIDTH}) || (!($displayInfo->isPortrait()) && $displayInfo->getLastHeight() > ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScreenInfo'} // java::lang::Object::jload('org::allbinary::graphics::form::ScreenInfo'))->getInstance()->{SMALL_HEIGHT});
    return $self;
}


sub visit {
    my ($self, $anyType) = @_;
    return $self->SUPER::visit(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::visit');
        my $command = $anyType;
        my $booleanFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance();
        if ($self->{isNotSmallDisplay} || $command->getPriority() == 1 || java::lang::Object::jsame($command, ($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance()->{EXIT_COMMAND})
             || java::lang::Object::jsame($command, ($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance()->{EXIT_WITHOUT_PROGRESS_COMMAND})
            ) {
            return $booleanFactory->{TRUE};
        } else {
            return $booleanFactory->{FALSE};
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::form::ScreenInfo ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
use org::allbinary::logic::util::visitor::Visitor ();

1;

