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

package org::allbinary::input::motion::button::EndLevelTouchButtonsBuilder;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::motion::button::TouchButtonsListBuilder';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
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
            my $list = 'org::allbinary::util::BasicArrayListD'->new();
            $list->addAllList('org::allbinary::input::motion::button::BasicTouchButtonsBuilder'->new()->getList());
            $list->addAllList('org::allbinary::input::motion::button::BuildingScrollTouchButtonsBuilder'->new()->getList());
            $list->addAllList('org::allbinary::input::motion::button::UpgradeDowngradeTouchButtonsBuilder'->new()->getList());
            $self->addList($list);
            return $list;
        } catch ($e) {
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CONSTRUCTOR}, $e);
            return 'org::allbinary::util::BasicArrayListUtil'->getInstance()->getImmutableInstance();
        }
}

use java::lang::Object ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::input::motion::button::TouchButtonsListBuilder ();
use org::allbinary::input::motion::button::BasicTouchButtonsBuilder ();
use org::allbinary::input::motion::button::BuildingScrollTouchButtonsBuilder ();
use org::allbinary::input::motion::button::UpgradeDowngradeTouchButtonsBuilder ();

1;

