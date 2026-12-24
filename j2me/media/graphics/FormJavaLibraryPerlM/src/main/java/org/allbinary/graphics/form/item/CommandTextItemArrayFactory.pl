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

package org::allbinary::graphics::form::item::CommandTextItemArrayFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{visitorInterface} = undef unless exists $self->{visitorInterface};
}


sub new {
    my ($class, $visitorInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{visitorInterface} = $visitorInterface;
    return $self;
}


sub getInstance {
    my ($self, $vector, $backgroundBasicColor, $foregroundBasicColor) = @_;
        my $vectorUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::VectorUtil'} // java::lang::Object::jload('org::allbinary::logic::VectorUtil'))->getInstance();
        my $size = $vectorUtil->getSize($vector);
        $self->{list}->clear();
        my $textItem = undef;
        my $priorityLimit = 7;
        my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        my $isLargeEnoughDisplayForBigMenu = ($displayInfo->isPortrait() && $displayInfo->getLastHeight() >= ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScreenInfo'} // java::lang::Object::jload('org::allbinary::graphics::form::ScreenInfo'))->getInstance()->{MEDIUM_WIDTH}) || (!($displayInfo->isPortrait()) && $displayInfo->getLastWidth() >= ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScreenInfo'} // java::lang::Object::jload('org::allbinary::graphics::form::ScreenInfo'))->getInstance()->{MEDIUM_WIDTH});
        if (!($isLargeEnoughDisplayForBigMenu) && $size > 3) {
            $priorityLimit = 3;
        }
        my $command = undef;
        for (my $index = 0; $index < $size; $index++) {
            $command = $vectorUtil->elementAt($vector, $index);
            if ($command->getPriority() < $priorityLimit) {
                my $aBoolean = $self->{visitorInterface}->visit($command);
                if (($aBoolean // java::lang::Object::jnpe())) {
                    $textItem = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::item::CommandTextItem'} // java::lang::Object::jload('org::allbinary::graphics::form::item::CommandTextItem'))->new($command, ($javax::microedition::lcdui::ImageItem::LAYOUT_DEFAULT // java::lang::Object::jstatic('javax::microedition::lcdui::ImageItem', 'LAYOUT_DEFAULT')), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, $backgroundBasicColor, $foregroundBasicColor);
                    $self->{list}->add($textItem);
                }
            }
        }
        my $textItemArray = [(undef) x ($self->{list}->size())];
        my $size2 = scalar(@{$textItemArray});
        for (my $index = 0; $index < $size2; $index++) {
            $textItemArray->[$index] = $self->{list}->{objectArray}->[$index];
        }
        return $textItemArray;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Command ();
use javax::microedition::lcdui::ImageItem ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::form::ScreenInfo ();
# lazy: use org::allbinary::logic::VectorUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::util::visitor::Visitor ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::graphics::form::item::CommandTextItem ();

1;

