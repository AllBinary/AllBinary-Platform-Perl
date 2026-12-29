# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

package org::allbinary::game::layer::MultiSelectPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::SelectionHudPaintable';


sub _init_fields {
    my ($self) = @_;
    $self->{rootNameList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{totalCharArray} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_CHAR_ARRAY};
    $self->{rootNamesString} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{TOTAL} = "Total Selected: ";
    $self->{backgroundColor_pMultiSelectPaintable} = int(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{GREY} // java::lang::Object::jnpe());
    $self->{totalWidth} = 0 unless exists $self->{totalWidth};
    $self->{textLine2Y} = 0 unless exists $self->{textLine2Y};
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'backgroundColor_pMultiSelectPaintable', 'totalWidth', 'textLine2Y'} = (0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        $self->SUPER::updateMeasurement($graphics);
        my $font = $graphics->getFont();
        $self->{totalWidth} = $font->stringWidth($self->{TOTAL});
        $self->{textLine2Y} = ((((((0 + $self->{y}) + $font->getHeight()) & 4294967295) ^ 2147483648) - 2147483648));
}


sub update {
    my ($self, $list) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::update');
        $self->clear();
        my $size = $list->size();
        $self->{totalCharArray} = $self->getPrimitiveLongUtil()->getCharArray($size);
        for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $rtsLayer = $list->get($index);
            if (!($self->{rootNameList}->contains($rtsLayer->getRootName()))) {
                $self->{rootNameList}->add($rtsLayer->getRootName());
            }
        }
        my $COMMA_SEP = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COMMA_SEP};
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        for (my $index = (((($self->{rootNameList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $rootName = $self->{rootNameList}->get($index);
            $stringBuffer->append($rootName);
            if ($index != 0) {
                $stringBuffer->append($COMMA_SEP);
            }
        }
        $self->{rootNamesString} = java::lang::Object::jstring($stringBuffer);
}


sub clear {
    my ($self) = @_;
    return $self->SUPER::clear(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clear');
        $self->{rootNameList}->clear();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $graphics->setColor($self->{backgroundColor_pMultiSelectPaintable});
        $graphics->drawRect($self->getX(), $self->{y}, $self->getWidth(), $self->getHeight());
        $graphics->setColor($self->getColor());
        $graphics->drawString($self->{TOTAL}, $self->{textX}, $self->{y}, 0);
        $graphics->drawChars($self->{totalCharArray}, 0, $self->getPrimitiveLongUtil()->getCurrentTotalDigits(), (((($self->{textX} + $self->{totalWidth}) & 4294967295) ^ 2147483648) - 2147483648), $self->{y}, 0);
        $graphics->drawString($self->{rootNamesString}, $self->{textX}, $self->{textLine2Y}, 0);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
use org::allbinary::game::layer::SelectionHudPaintable ();

1;

