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

package org::allbinary::graphics::form::ScrollCurrentSelectionForm;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::graphics::form::ScrollSelectionForm','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{moveForSmallScreen} = 0 unless exists $self->{moveForSmallScreen};
    $self->{updateMyFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{myFontProcessor} = $self->{updateMyFontProcessor};
    $self->{processor} = ($java::lang::Object::jloaded{'org::allbinary::canvas::Processor'} // java::lang::Object::jload('org::allbinary::canvas::Processor'))->getInstance();
    $self->{preItemIndexDx} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ItemIndexDx'} // java::lang::Object::jload('org::allbinary::graphics::form::ItemIndexDx'))->getInstance();
    $self->{dx} = 0 unless exists $self->{dx};
    $self->{dy} = 0 unless exists $self->{dy};
    $self->{maxWidth} = 0;
}


sub new {
    my ($class, $title, $items, $formPaintableFactory, $border, $adjustedExtraBorder, $moveForSmallScreen, $backgroundBasicColor, $foregroundBasicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'moveForSmallScreen', 'dx', 'dy', 'maxWidth'} = (0, 0, 0, 0); my $self = $class->SUPER::new($title, $items, $formPaintableFactory, $border, $adjustedExtraBorder, $backgroundBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{moveForSmallScreen} = $moveForSmallScreen;
    return $self;
}


# throws Exception
sub init {
    my ($self, $rectangle, $formType) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::Rectangle'))) && __PACKAGE__->can('SUPER::init');
        $self->SUPER::init($rectangle, $formType);
        my $formTypeFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::FormTypeFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::FormTypeFactory'))->getInstance();
        if (java::lang::Object::jsame($formType, $formTypeFactory->{TEMP_HORIZONTAL_FORM})
            ) {
            $self->{processor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::TempHorizontalFormProcessor'} // java::lang::Object::jload('org::allbinary::graphics::form::TempHorizontalFormProcessor'))->new($self);
            $self->{preItemIndexDx} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::TempHorizontalItemIndexDx'} // java::lang::Object::jload('org::allbinary::graphics::form::TempHorizontalItemIndexDx'))->new($self);
        } elsif (java::lang::Object::jsame($formType, $formTypeFactory->{HORIZONTAL_FORM})
            ) {
            $self->{processor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::HorizontalFormProcessor'} // java::lang::Object::jload('org::allbinary::graphics::form::HorizontalFormProcessor'))->new($self);
            $self->{preItemIndexDx} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::HorizontalItemIndexDx'} // java::lang::Object::jload('org::allbinary::graphics::form::HorizontalItemIndexDx'))->new($self);
        } elsif (java::lang::Object::jsame($formType, $formTypeFactory->{VERTICAL_CENTER_FORM})
            ) {
            $self->{processor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::VerticalFormProcessor'} // java::lang::Object::jload('org::allbinary::graphics::form::VerticalFormProcessor'))->new($self);
            $self->{preItemIndexDx} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::VerticalItemIndexDx'} // java::lang::Object::jload('org::allbinary::graphics::form::VerticalItemIndexDx'))->new($self);
        } elsif (java::lang::Object::jsame($formType, $formTypeFactory->{NULL_FORM_TYPE})
            ) {
        } else {
            $self->{logUtil}->putF($formTypeFactory->{UNK}, $self, $self->{commonStrings}->{INIT});
        }
        $self->{myFontProcessor} = $self->{updateMyFontProcessor};
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


sub processTempHorizontalForm {
    my ($self) = @_;
    return $self->SUPER::processTempHorizontalForm(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processTempHorizontalForm');
        $self->{dx} = (((($self->{x} - 30 + (do { use integer; $self->{rectangle}->getWidth() >> 1 })) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{dy} = $self->{y};
}


sub processHorizontalForm {
    my ($self) = @_;
    return $self->SUPER::processHorizontalForm(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processHorizontalForm');
        my $size = $self->size();
        my $totalWidth = 0;
        my $item = undef;
        for (my $index = 0; $index < $size; $index++) {
            $item = $self->get($index);
            $totalWidth = (((($totalWidth + ((((($item->getMinimumWidth() + $self->{border}) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        }
        $self->{dx} = (((((0 + $self->{x}) + (do { use integer; $self->{rectangle}->getWidth() >> 1 }) - (do { use integer; $totalWidth >> 1 })) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{dy} = (((((0 + $self->{y}) + (do { use integer; $self->{rectangle}->getHeight() >> 1 })) & 4294967295) ^ 2147483648) - 2147483648);
        if ($self->{moveForSmallScreen}) {
            my $maxTitleHeight = 175;
            if ($self->{dy} < $maxTitleHeight) {
                $self->{dy} = $maxTitleHeight;
            }
        }
}


sub processVerticalForm {
    my ($self) = @_;
    return $self->SUPER::processVerticalForm(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processVerticalForm');
        my $totalHeight = 0;
        my $size = $self->size();
        my $item2 = undef;
        for (my $index = 0; $index < $size; $index++) {
            $item2 = $self->get($index);
            if ((0 + $self->{maxWidth}) < $item2->getMinimumWidth()) {
                $self->{maxWidth} = $item2->getMinimumWidth();
            }
            $totalHeight = (((($totalHeight + ((((($item2->getMinimumHeight() + $self->{border}) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        }
        $self->{dx} = (int(((((($self->{rectangle}->getWidth() - $self->{maxWidth}) & 4294967295) ^ 2147483648) - 2147483648)) / 2));
        if ($self->size() > 0) {
            $self->{dy} = (((((0 + $self->{y}) + (int(((((($self->{rectangle}->getHeight() - $totalHeight) & 4294967295) ^ 2147483648) - 2147483648)) / 2))) & 4294967295) ^ 2147483648) - 2147483648);
            if ($self->{moveForSmallScreen}) {
                my $maxTitleHeight = 175;
                if ($self->{dy} < $maxTitleHeight) {
                    $self->{dy} = $maxTitleHeight;
                }
            }
        } else {
            $self->{dy} = $self->{y};
        }
}


sub getXTempHorizontalForm {
    my ($self, $index, $item, $dx, $dy) = @_;
    return $self->SUPER::getXTempHorizontalForm(@_[1..$#_]) if (@_ != 5 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::getXTempHorizontalForm');
        return $self->getDiffX($item);
}


sub getXHorizontalForm {
    my ($self, $index, $item, $dx, $dy) = @_;
    return $self->SUPER::getXHorizontalForm(@_[1..$#_]) if (@_ != 5 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::getXHorizontalForm');
        return 0;
}


sub getXVerticalForm {
    my ($self, $index, $item, $dx, $dy) = @_;
    return $self->SUPER::getXVerticalForm(@_[1..$#_]) if (@_ != 5 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::getXVerticalForm');
        return (((($self->getDiffX($item) + $self->{halfBorder}) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getDiffX {
    my ($self, $item) = @_;
    return $self->SUPER::getDiffX(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::getDiffX');
        return (do { use integer; ((((((0 + $self->{maxWidth}) - $item->getMinimumWidth()) & 4294967295) ^ 2147483648) - 2147483648)) >> 1 });
}


sub getDx {
    my ($self) = @_;
    return $self->SUPER::getDx(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDx');
        return $self->{dx};
}


sub getDy {
    my ($self) = @_;
    return $self->SUPER::getDy(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDy');
        return $self->{dy};
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        try {
            $self->{processor}->process();
            my $delta = 0;
            my $deltaX = $self->getDx();
            my $deltaY = $self->getDy();
            my $size = $self->size();
            my $formTypeFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::FormTypeFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::FormTypeFactory'))->getInstance();
            my $item = undef;
            for (my $index = 0; $index < $size; $index++) {
                $item = $self->get($index);
                my $diffX = $self->{preItemIndexDx}->getDx($index, $item, $self->{dx}, $self->{dy});
                if ($index == $self->getSelectedIndex()) {
                    $delta = $self->paintItem($graphics, $index, $item, (((($deltaX + $diffX) & 4294967295) ^ 2147483648) - 2147483648), $deltaY);
                    $self->{paintable}->paint($graphics, $index, (((($deltaX + $diffX) & 4294967295) ^ 2147483648) - 2147483648), $deltaY);
                } else {
                    $delta = $self->paintUnselectedItem($graphics, $index, $item, (((($deltaX + $diffX) & 4294967295) ^ 2147483648) - 2147483648), $deltaY);
                    $self->{paintable}->paint($graphics, $index, (((($deltaX + $diffX) & 4294967295) ^ 2147483648) - 2147483648), $deltaY);
                }
                if (java::lang::Object::jsame($self->{formType}, $formTypeFactory->{TEMP_HORIZONTAL_FORM})
            ) {
                } elsif (java::lang::Object::jsame($self->{formType}, $formTypeFactory->{HORIZONTAL_FORM})
            ) {
                    $deltaX = $delta;
                } elsif (java::lang::Object::jsame($self->{formType}, $formTypeFactory->{VERTICAL_CENTER_FORM})
            ) {
                    $deltaY = $delta;
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', $formTypeFactory->{UNK});
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{canvasStrings}->{PAINT}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::canvas::Processor ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
use org::allbinary::graphics::form::ScrollSelectionForm ();
# lazy: use org::allbinary::graphics::form::ItemIndexDx ();
# lazy: use org::allbinary::graphics::form::FormTypeFactory ();
# lazy: use org::allbinary::graphics::form::VerticalFormProcessor ();
# lazy: use org::allbinary::graphics::form::VerticalItemIndexDx ();
# lazy: use org::allbinary::graphics::form::HorizontalFormProcessor ();
# lazy: use org::allbinary::graphics::form::HorizontalItemIndexDx ();
# lazy: use org::allbinary::graphics::form::TempHorizontalFormProcessor ();
# lazy: use org::allbinary::graphics::form::TempHorizontalItemIndexDx ();

1;

