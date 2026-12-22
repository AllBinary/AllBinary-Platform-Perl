# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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

package org::allbinary::input::motion::button::UpgradeDowngradeTouchButtonsBuilder;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::motion::button::BaseTouchInput';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getList {
    my ($self) = @_;
    return $self->SUPER::getList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getList');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
            my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $touchButtonLocationHelper = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonLocationHelper'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonLocationHelper'))->new();
            my $cellPositionFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::CellPositionFactory'} // java::lang::Object::jload('org::allbinary::graphics::CellPositionFactory'))->getInstance();
            my $basicTouchButtonCellPositionFactory = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory'))->new();
            if (!java::lang::Object::jsame($basicTouchButtonCellPositionFactory->{SECOND_FROM_TOP_LEFT}, $cellPositionFactory->{NONE})
             && !java::lang::Object::jsame($basicTouchButtonCellPositionFactory->{SECOND_FROM_TOP_RIGHT}, $cellPositionFactory->{NONE})
            ) {
                my $commonButtons = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::CommonButtons'} // java::lang::Object::jload('org::allbinary::input::motion::button::CommonButtons'))->getInstance();
                my $UP = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButton'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButton'))->createButton(($java::lang::Object::jloaded{'org::allbinary::input::motion::button::BasicTouchInputFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::BasicTouchInputFactory'))->getInstance()->{SPECIAL_BUTTON_TWO}, ($java::lang::Object::jloaded{'org::allbinary::game::input::resource::TouchButtonUpgradeResource'} // java::lang::Object::jload('org::allbinary::game::input::resource::TouchButtonUpgradeResource'))->getInstance(), $commonButtons->{NORMAL_BUTTON}, $basicTouchButtonCellPositionFactory->{SECOND_FROM_TOP_LEFT}, $touchButtonLocationHelper->getColumnsRemainderHalf(), $touchButtonLocationHelper->getRowsRemainderHalf());
                my $DOWN = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButton'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButton'))->createButton(($java::lang::Object::jloaded{'org::allbinary::input::motion::button::BasicTouchInputFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::BasicTouchInputFactory'))->getInstance()->{SPECIAL_BUTTON_ONE}, ($java::lang::Object::jloaded{'org::allbinary::game::input::resource::TouchButtonDowngradeResource'} // java::lang::Object::jload('org::allbinary::game::input::resource::TouchButtonDowngradeResource'))->getInstance(), $commonButtons->{NORMAL_BUTTON}, $basicTouchButtonCellPositionFactory->{SECOND_FROM_TOP_RIGHT}, $touchButtonLocationHelper->getColumnsRemainderHalf(), $touchButtonLocationHelper->getRowsRemainderHalf());
                $list->add($UP);
                $list->add($DOWN);
            }
            return $list;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CONSTRUCTOR}, $e);
            return ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance();
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::resource::TouchButtonDowngradeResource ();
# lazy: use org::allbinary::game::input::resource::TouchButtonUpgradeResource ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::graphics::CellPositionFactory ();
use org::allbinary::input::motion::button::BaseTouchInput ();
# lazy: use org::allbinary::input::motion::button::TouchButtonLocationHelper ();
# lazy: use org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory ();
# lazy: use org::allbinary::input::motion::button::CommonButtons ();
# lazy: use org::allbinary::input::motion::button::TouchButton ();
# lazy: use org::allbinary::input::motion::button::BasicTouchInputFactory ();

1;

