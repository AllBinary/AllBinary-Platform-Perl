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

package org::allbinary::game::part::CountedLayersHudPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::graphics::paint::PaintableInterface','org::allbinary::graphics::font::UpdateMyFontInterface';

our $XXStringWidth = 0;

sub _init_fields {
    my ($self) = @_;
    $self->{displayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
    $self->{partInterfaceArray} = undef unless exists $self->{partInterfaceArray};
    $self->{countedTotalStringColor} = 0 unless exists $self->{countedTotalStringColor};
    $self->{countedPartsBorder} = 0 unless exists $self->{countedPartsBorder};
    $self->{startIndex} = 0 unless exists $self->{startIndex};
    $self->{dropSize} = 0 unless exists $self->{dropSize};
    $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{height} = 0 unless exists $self->{height};
}


sub new {
    my ($class, $partInterfaceArray, $dropSize, $startIndex, $countedTotalStringColor, $countedPartsBorder) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{partInterfaceArray} = $partInterfaceArray;
        $self->{startIndex} = $startIndex;
        $self->{countedTotalStringColor} = $countedTotalStringColor;
        $self->{countedPartsBorder} = $countedPartsBorder;
        $self->{dropSize} = $dropSize;
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
        my $font = $graphics->getFont();
        $self->{height} = $font->getHeight();
        if ((0 + $self->{dropSize}) > $font->getHeight()) {
            $self->{height} = $self->{dropSize};
        }
        if ($org::allbinary::game::part::CountedLayersHudPaintable::XXStringWidth == 0) {
            my $XXString = "XX";
            $org::allbinary::game::part::CountedLayersHudPaintable::XXStringWidth = $font->stringWidth($XXString);
        }
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


sub paint {
    my ($self, $graphics) = @_;
        $self->{myFontProcessor}->process($graphics);
        my $lastWidth = $self->{displayInfoSingleton}->getLastWidth();
        my $widthEdge = (((($lastWidth - $self->{dropSize}) & 4294967295) ^ 2147483648) - 2147483648);
        my $size = scalar(@{$self->{partInterfaceArray}});
        my $count = 0;
        my $y = 0;
        my $countedLayerInterfaceFactory = undef;
        my $pickedUpLayerInterfaceFactoryInterface = undef;
        my $layerInterface = undef;
        my $charArray = undef;
        for (my $index = $self->{startIndex}; $index < $size; $index++) {
            $countedLayerInterfaceFactory = $self->{partInterfaceArray}->[$index];
            if ($countedLayerInterfaceFactory->getTotal() > 0) {
                $pickedUpLayerInterfaceFactoryInterface = $countedLayerInterfaceFactory->getCountedPickedUpLayerInterfaceFactory();
                $layerInterface = $pickedUpLayerInterfaceFactoryInterface->getIconLayer();
                $y = ((((40 + ((((($count * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
                $layerInterface->setPosition($widthEdge, $y, $layerInterface->getZP());
                $layerInterface->paint($graphics);
                $graphics->setColor($self->{countedTotalStringColor});
                $countedLayerInterfaceFactory->paint($graphics);
                $charArray = $countedLayerInterfaceFactory->getTotalString();
                $graphics->drawChars($charArray, 0, scalar(@{$charArray}), (((($widthEdge - $countedLayerInterfaceFactory->getXOffset()) & 4294967295) ^ 2147483648) - 2147483648), $y, 0);
                (++$count > 2147483647 && ($count = -2147483648));
            }
        }
        if ($count > 0) {
            $graphics->setColor($self->{countedPartsBorder});
            $graphics->drawRect($lastWidth - ($org::allbinary::game::part::CountedLayersHudPaintable::XXStringWidth + $self->{dropSize}), 40, $org::allbinary::game::part::CountedLayersHudPaintable::XXStringWidth + $self->{dropSize}, ((((((((($count * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648)) + 3) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub paintThreed {
    my ($self, $graphics) = @_;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
use org::allbinary::graphics::paint::PaintableInterface ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();

1;

