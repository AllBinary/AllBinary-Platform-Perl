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

package org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{TOP_RIGHT} = undef unless exists $self->{TOP_RIGHT};
    $self->{TOP_LEFT} = undef unless exists $self->{TOP_LEFT};
    $self->{SECOND_FROM_TOP_LEFT} = undef unless exists $self->{SECOND_FROM_TOP_LEFT};
    $self->{SECOND_FROM_TOP_RIGHT} = undef unless exists $self->{SECOND_FROM_TOP_RIGHT};
    $self->{TOP_SECOND_FROM_LEFT} = undef unless exists $self->{TOP_SECOND_FROM_LEFT};
    $self->{TOP_SECOND_FROM_RIGHT} = undef unless exists $self->{TOP_SECOND_FROM_RIGHT};
    $self->{BOTTOM_RIGHT} = undef unless exists $self->{BOTTOM_RIGHT};
    $self->{BOTTOM_SECOND_FROM_RIGHT} = undef unless exists $self->{BOTTOM_SECOND_FROM_RIGHT};
    $self->{SECOND_FROM_BOTTOM_RIGHT} = undef unless exists $self->{SECOND_FROM_BOTTOM_RIGHT};
    $self->{THIRD_FROM_BOTTOM_RIGHT} = undef unless exists $self->{THIRD_FROM_BOTTOM_RIGHT};
    $self->{FOURTH_FROM_BOTTOM_RIGHT} = undef unless exists $self->{FOURTH_FROM_BOTTOM_RIGHT};
    $self->{SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT} = undef unless exists $self->{SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT};
    $self->{SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT} = undef unless exists $self->{SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT};
    $self->{SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT} = undef unless exists $self->{SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT};
    $self->{BOTTOM_THIRD_FROM_RIGHT} = undef unless exists $self->{BOTTOM_THIRD_FROM_RIGHT};
    $self->{BOTTOM_FOURTH_FROM_RIGHT} = undef unless exists $self->{BOTTOM_FOURTH_FROM_RIGHT};
    $self->{BOTTOM_SECOND_FROM_LEFT} = undef unless exists $self->{BOTTOM_SECOND_FROM_LEFT};
    $self->{SECOND_FROM_BOTTOM_LEFT} = undef unless exists $self->{SECOND_FROM_BOTTOM_LEFT};
    $self->{THIRD_FROM_BOTTOM_LEFT} = undef unless exists $self->{THIRD_FROM_BOTTOM_LEFT};
    $self->{BOTTOM_LEFT} = undef unless exists $self->{BOTTOM_LEFT};
    $self->{SECOND_FROM_BOTTOM_SECOND_FROM_LEFT} = undef unless exists $self->{SECOND_FROM_BOTTOM_SECOND_FROM_LEFT};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        my $touchButtonLocationHelper = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonLocationHelper'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonLocationHelper'))->new();
        my $cellPositionFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::CellPositionFactory'} // java::lang::Object::jload('org::allbinary::graphics::CellPositionFactory'))->getInstance();
        $cellPositionFactory->init($touchButtonLocationHelper->getTotalColumns(), $touchButtonLocationHelper->getTotalRows());
        $self->{TOP_LEFT} = $cellPositionFactory->getInstanceColRow(0, 0);
        $self->{TOP_RIGHT} = $cellPositionFactory->getInstanceColRow((((($touchButtonLocationHelper->getTotalColumns() - 1) & 4294967295) ^ 2147483648) - 2147483648), 0);
        $self->{BOTTOM_LEFT} = $cellPositionFactory->getInstanceColRow(0, (((($touchButtonLocationHelper->getTotalRows() - 1) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{BOTTOM_RIGHT} = $cellPositionFactory->getInstanceColRow((((($touchButtonLocationHelper->getTotalColumns() - 1) & 4294967295) ^ 2147483648) - 2147483648), (((($touchButtonLocationHelper->getTotalRows() - 1) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{BOTTOM_SECOND_FROM_RIGHT} = $cellPositionFactory->getInstanceColRow((((($touchButtonLocationHelper->getTotalColumns() - 2) & 4294967295) ^ 2147483648) - 2147483648), (((($touchButtonLocationHelper->getTotalRows() - 1) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{SECOND_FROM_BOTTOM_RIGHT} = $cellPositionFactory->getInstanceColRow((((($touchButtonLocationHelper->getTotalColumns() - 1) & 4294967295) ^ 2147483648) - 2147483648), (((($touchButtonLocationHelper->getTotalRows() - 2) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT} = $cellPositionFactory->getInstanceColRow((((($touchButtonLocationHelper->getTotalColumns() - 2) & 4294967295) ^ 2147483648) - 2147483648), (((($touchButtonLocationHelper->getTotalRows() - 2) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{BOTTOM_SECOND_FROM_LEFT} = $cellPositionFactory->getInstanceColRow(1, (((($touchButtonLocationHelper->getTotalRows() - 1) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{SECOND_FROM_BOTTOM_LEFT} = $cellPositionFactory->getInstanceColRow(0, (((($touchButtonLocationHelper->getTotalRows() - 2) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{SECOND_FROM_BOTTOM_SECOND_FROM_LEFT} = $cellPositionFactory->getInstanceColRow(1, (((($touchButtonLocationHelper->getTotalRows() - 2) & 4294967295) ^ 2147483648) - 2147483648));
        if ($touchButtonLocationHelper->getTotalRows() > 2) {
            $self->{SECOND_FROM_TOP_LEFT} = $cellPositionFactory->getInstanceColRow(0, 1);
            $self->{SECOND_FROM_TOP_RIGHT} = $cellPositionFactory->getInstanceColRow((((($touchButtonLocationHelper->getTotalColumns() - 1) & 4294967295) ^ 2147483648) - 2147483648), 1);
        } else {
            $self->{SECOND_FROM_TOP_LEFT} = $cellPositionFactory->{NONE};
            $self->{SECOND_FROM_TOP_RIGHT} = $cellPositionFactory->{NONE};
        }
        if ($touchButtonLocationHelper->getTotalRows() >= 4) {
            $self->{THIRD_FROM_BOTTOM_RIGHT} = $cellPositionFactory->getInstanceColRow((((($touchButtonLocationHelper->getTotalColumns() - 1) & 4294967295) ^ 2147483648) - 2147483648), (((($touchButtonLocationHelper->getTotalRows() - 3) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{FOURTH_FROM_BOTTOM_RIGHT} = $cellPositionFactory->getInstanceColRow((((($touchButtonLocationHelper->getTotalColumns() - 1) & 4294967295) ^ 2147483648) - 2147483648), (((($touchButtonLocationHelper->getTotalRows() - 4) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{THIRD_FROM_BOTTOM_LEFT} = $cellPositionFactory->getInstanceColRow(0, (((($touchButtonLocationHelper->getTotalRows() - 3) & 4294967295) ^ 2147483648) - 2147483648));
        } else {
            $self->{THIRD_FROM_BOTTOM_RIGHT} = $cellPositionFactory->{NONE};
            $self->{FOURTH_FROM_BOTTOM_RIGHT} = $cellPositionFactory->{NONE};
            $self->{THIRD_FROM_BOTTOM_LEFT} = $cellPositionFactory->{NONE};
        }
        if ($touchButtonLocationHelper->getTotalColumns() >= 4) {
            $self->{SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT} = $cellPositionFactory->getInstanceColRow((((($touchButtonLocationHelper->getTotalColumns() - 3) & 4294967295) ^ 2147483648) - 2147483648), (((($touchButtonLocationHelper->getTotalRows() - 2) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT} = $cellPositionFactory->getInstanceColRow((((($touchButtonLocationHelper->getTotalColumns() - 4) & 4294967295) ^ 2147483648) - 2147483648), (((($touchButtonLocationHelper->getTotalRows() - 2) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{BOTTOM_THIRD_FROM_RIGHT} = $cellPositionFactory->getInstanceColRow((((($touchButtonLocationHelper->getTotalColumns() - 3) & 4294967295) ^ 2147483648) - 2147483648), (((($touchButtonLocationHelper->getTotalRows() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{BOTTOM_FOURTH_FROM_RIGHT} = $cellPositionFactory->getInstanceColRow((((($touchButtonLocationHelper->getTotalColumns() - 4) & 4294967295) ^ 2147483648) - 2147483648), (((($touchButtonLocationHelper->getTotalRows() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{TOP_SECOND_FROM_LEFT} = $cellPositionFactory->getInstanceColRow(1, 0);
            $self->{TOP_SECOND_FROM_RIGHT} = $cellPositionFactory->getInstanceColRow((((($touchButtonLocationHelper->getTotalColumns() - 2) & 4294967295) ^ 2147483648) - 2147483648), 0);
        } else {
            $self->{SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT} = $cellPositionFactory->{NONE};
            $self->{SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT} = $cellPositionFactory->{NONE};
            $self->{BOTTOM_THIRD_FROM_RIGHT} = $cellPositionFactory->{NONE};
            $self->{BOTTOM_FOURTH_FROM_RIGHT} = $cellPositionFactory->{NONE};
            $self->{TOP_SECOND_FROM_LEFT} = $cellPositionFactory->{NONE};
            $self->{TOP_SECOND_FROM_RIGHT} = $cellPositionFactory->{NONE};
        }
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::CellPosition ();
# lazy: use org::allbinary::graphics::CellPositionFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::input::motion::button::TouchButtonLocationHelper ();

1;

