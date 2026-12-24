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

package org::allbinary::graphics::form::ScrollSelectionForm;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::graphics::form::PaintableForm';

tie our $NULL_SCROLL_SELECTION_FORM, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };
tie our $NULL_SCROLL_SELECTION_HORIZONTAL_FORM, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };
our $INSIDE_FORM = " inside form";
our $IS_IN_FORM = "isInForm";
our $GET_SELECTED_INDEX = "getSelectedIndexForPoint";

sub _init_fields {
    my ($self) = @_;
    $self->{rectangleCollisionUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))->getInstance();
    $self->{border} = 0 unless exists $self->{border};
    $self->{halfBorder} = 0 unless exists $self->{halfBorder};
    $self->{buttonBasicColor} = undef unless exists $self->{buttonBasicColor};
    $self->{scrollSelectionFormFormTypeItemIndexPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ItemIndexPaintable'} // java::lang::Object::jload('org::allbinary::graphics::form::ItemIndexPaintable'))->getInstance();
    $self->{formTypeItemIndexDx} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ItemIndexDx'} // java::lang::Object::jload('org::allbinary::graphics::form::ItemIndexDx'))->getInstance();
    $self->{paintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ItemPaintableFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::ItemPaintableFactory'))->getInstance();
    $self->{adjustedExtraBorder} = 0 unless exists $self->{adjustedExtraBorder};
}


sub createForm {
    my ($class, $title, $items, $formPaintableFactory, $border, $backgroundBasicColor, $foregroundBasicColor) = @_;
        try {
            if (java::lang::Object::jsame($formPaintableFactory, ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ItemPaintableFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::ItemPaintableFactory'))->getInstance())
            ) {
                return 'org::allbinary::graphics::form::ScrollSelectionForm'->new($title, $items, $formPaintableFactory, $border, -3, $backgroundBasicColor, $foregroundBasicColor);
            } else {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                $logUtil->putF($commonStrings->{EXCEPTION}, $logUtil, $commonStrings->{EXCEPTION});
                return 'org::allbinary::graphics::form::PaintableForm'->getNullPaintableForm();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            $logUtil->put($commonStrings->{EXCEPTION}, $logUtil, $commonStrings->{EXCEPTION}, $e);
            return 'org::allbinary::graphics::form::PaintableForm'->getNullPaintableForm();
            } else { die $jexception; }}
}


sub getNullScrollSelectionForm {
    my ($class) = @_;
        if (java::lang::Object::jsame($org::allbinary::graphics::form::ScrollSelectionForm::NULL_SCROLL_SELECTION_FORM, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::graphics::form::ScrollSelectionForm::NULL_SCROLL_SELECTION_FORM = 'org::allbinary::graphics::form::ScrollSelectionForm'->createForm(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, [(undef) x (0)], ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ItemPaintableFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::ItemPaintableFactory'))->getInstance(), 0, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE});
        }
        return $org::allbinary::graphics::form::ScrollSelectionForm::NULL_SCROLL_SELECTION_FORM;
}


sub getNullScrollSelectionFormHorizontal {
    my ($class) = @_;
        if (java::lang::Object::jsame($org::allbinary::graphics::form::ScrollSelectionForm::NULL_SCROLL_SELECTION_HORIZONTAL_FORM, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::graphics::form::ScrollSelectionForm::NULL_SCROLL_SELECTION_HORIZONTAL_FORM = 'org::allbinary::graphics::form::ScrollSelectionForm'->createForm(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, [(undef) x (0)], ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ItemPaintableFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::ItemPaintableFactory'))->getInstance(), 0, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE});
        }
        return $org::allbinary::graphics::form::ScrollSelectionForm::NULL_SCROLL_SELECTION_HORIZONTAL_FORM;
}


sub new {
    my ($class, $title, $items, $formPaintableFactory, $border, $adjustedExtraBorder, $backgroundBasicColor, $foregroundBasicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'border', 'halfBorder', 'adjustedExtraBorder'} = (0, 0, 0); my $self = $class->SUPER::new($title, $items, $backgroundBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{adjustedExtraBorder} = $adjustedExtraBorder;
        $self->{buttonBasicColor} = $foregroundBasicColor;
        $self->{border} = $border;
        $self->{halfBorder} = (do { use integer; $border >> 1 });
        $self->{paintable} = $formPaintableFactory->getInstanceItemPaintable($self);
    return $self;
}


# throws Exception
sub init {
    my ($self, $rectangle, $formType) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::Rectangle'))) && __PACKAGE__->can('SUPER::init');
        $self->SUPER::init($rectangle, $formType);
        my $formTypeFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::FormTypeFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::FormTypeFactory'))->getInstance();
        if (java::lang::Object::jsame($formType, $formTypeFactory->{HORIZONTAL_FORM})
            ) {
            $self->{scrollSelectionFormFormTypeItemIndexPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScrollSelectionFormHorizontalPaintable'} // java::lang::Object::jload('org::allbinary::graphics::form::ScrollSelectionFormHorizontalPaintable'))->new($self);
            $self->{formTypeItemIndexDx} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScrollSelectionFormHorizontalDx'} // java::lang::Object::jload('org::allbinary::graphics::form::ScrollSelectionFormHorizontalDx'))->new($self);
        } elsif (java::lang::Object::jsame($formType, $formTypeFactory->{VERTICAL_CENTER_FORM})
            ) {
            $self->{scrollSelectionFormFormTypeItemIndexPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScrollSelectionFormVerticalPaintable'} // java::lang::Object::jload('org::allbinary::graphics::form::ScrollSelectionFormVerticalPaintable'))->new($self);
            $self->{formTypeItemIndexDx} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScrollSelectionFormVericalDx'} // java::lang::Object::jload('org::allbinary::graphics::form::ScrollSelectionFormVericalDx'))->new($self);
        } elsif (java::lang::Object::jsame($formType, $formTypeFactory->{TEMP_HORIZONTAL_FORM})
            ) {
            $self->{scrollSelectionFormFormTypeItemIndexPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalPaintable'} // java::lang::Object::jload('org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalPaintable'))->new($self);
            $self->{formTypeItemIndexDx} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalDx'} // java::lang::Object::jload('org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalDx'))->new($self);
        } elsif (java::lang::Object::jsame($formType, $formTypeFactory->{NULL_FORM_TYPE})
            ) {
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', $formTypeFactory->{UNK});
        }
}


sub paintItemHorizontal {
    my ($self, $graphics, $index, $item, $x, $y) = @_;
    return $self->SUPER::paintItemHorizontal(@_[1..$#_]) if (@_ != 6 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::paintItemHorizontal');
        my $width = $item->getMinimumWidth();
        return (((($x + $width + $self->{border}) & 4294967295) ^ 2147483648) - 2147483648);
}


sub paintItemVertical {
    my ($self, $graphics, $index, $item, $x, $y) = @_;
    return $self->SUPER::paintItemVertical(@_[1..$#_]) if (@_ != 6 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::paintItemVertical');
        my $height = $item->getMinimumHeight();
        return (((($y + $height + $self->{border}) & 4294967295) ^ 2147483648) - 2147483648);
}


sub paintItemTempHorizontal {
    my ($self, $graphics, $index, $item, $x, $y) = @_;
    return $self->SUPER::paintItemTempHorizontal(@_[1..$#_]) if (@_ != 6 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::paintItemTempHorizontal');
        return 0;
}


sub getSelectedIndexForPointHorizontalDx {
    my ($self, $index, $item, $dx, $dy) = @_;
    return $self->SUPER::getSelectedIndexForPointHorizontalDx(@_[1..$#_]) if (@_ != 5 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::getSelectedIndexForPointHorizontalDx');
        return (((($dx - $self->{halfBorder}) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getSelectedIndexForPointVerticalDx {
    my ($self, $index, $item, $dx, $dy) = @_;
    return $self->SUPER::getSelectedIndexForPointVerticalDx(@_[1..$#_]) if (@_ != 5 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::getSelectedIndexForPointVerticalDx');
        return (((($dx + $self->getDiffX($item)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getSelectedIndexForPointTempHorizontalDx {
    my ($self, $index, $item, $dx, $dy) = @_;
    return $self->SUPER::getSelectedIndexForPointTempHorizontalDx(@_[1..$#_]) if (@_ != 5 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::getSelectedIndexForPointTempHorizontalDx');
        return (((($dx + $self->getDiffX($item)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub append {
    my ($self, $item) = @_;
    return $self->SUPER::append(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::append');
        return (((($self->SUPER::append($item)) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub getSelectedItem {
    my ($self, $point) = @_;
    return $self->SUPER::getSelectedItem(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::GPoint'))) && __PACKAGE__->can('SUPER::getSelectedItem');
        my $index = $self->getSelectedIndexForPoint($point);
        if ($index != -1) {
            return $self->get($index);
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::graphics::form::item::ABCustomItem'} // java::lang::Object::jload('org::allbinary::graphics::form::item::ABCustomItem'))->getNullInstance();
        }
}


# throws Exception
sub getItemIndex {
    my ($self, $item) = @_;
    return $self->SUPER::getItemIndex(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::getItemIndex');
        my $nextItem = undef;
        my $size = $self->size();
        for (my $index = 0; $index < $size; $index++) {
            $nextItem = $self->get($index);
            if (java::lang::Object::jsame($nextItem, $item)
            ) {
                return $index;
            }
        }
        return -1;
}


sub getStartIndex {
    my ($self) = @_;
    return $self->SUPER::getStartIndex(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStartIndex');
        return 0;
}


# throws Exception
sub getSelectedIndexForPoint {
    my ($self, $point) = @_;
    return $self->SUPER::getSelectedIndexForPoint(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::GPoint'))) && __PACKAGE__->can('SUPER::getSelectedIndexForPoint');
        my $start = $self->getStartIndex();
        my $size = $self->size();
        my $dx = $self->getDx();
        my $dy = $self->getDy();
        my $formTypeFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::FormTypeFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::FormTypeFactory'))->getInstance();
        my $commonLabels = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($commonLabels->{START_LABEL});
        $stringBuffer->appendint($start);
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append($commonLabels->{TOTAL_LABEL});
        $stringBuffer->appendint($size);
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $org::allbinary::graphics::form::ScrollSelectionForm::GET_SELECTED_INDEX);
        my $item = undef;
        my $width = 0;
        my $height = 0;
        my $diffX = 0;
        for (my $index = $start; $index < $size; $index++) {
            $item = $self->get($index);
            $width = $item->getMinimumWidth();
            $height = $item->getMinimumHeight();
            $diffX = $self->{formTypeItemIndexDx}->getDx($index, $item, $dx, $dy);
            if ($self->{rectangleCollisionUtil}->isInside($diffX, (((($dy - $self->{halfBorder}) & 4294967295) ^ 2147483648) - 2147483648), (((($diffX + $width + $self->{border}) & 4294967295) ^ 2147483648) - 2147483648), (((($dy + $height + $self->{halfBorder} + 1) & 4294967295) ^ 2147483648) - 2147483648), $point->getX(), $point->getY())) {
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append($commonLabels->{ITEM_LABEL});
                $stringBuffer->append($item->getLabel());
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
                $stringBuffer->append($commonLabels->{INDEX_LABEL});
                $stringBuffer->appendint($index);
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $org::allbinary::graphics::form::ScrollSelectionForm::GET_SELECTED_INDEX);
                return $index;
            }
            if (java::lang::Object::jsame($self->{formType}, $formTypeFactory->{HORIZONTAL_FORM})
            ) {
                $dx = (((($dx + $width + $self->{border}) & 4294967295) ^ 2147483648) - 2147483648);
                if ($dx > $self->{rectangle}->getMaxX()) {
                    last;
                }
            } elsif (java::lang::Object::jsame($self->{formType}, $formTypeFactory->{VERTICAL_CENTER_FORM})
            ) {
                $dy = (((($dy + $height + $self->{border}) & 4294967295) ^ 2147483648) - 2147483648);
                if ($dy > $self->{rectangle}->getMaxY()) {
                    last;
                }
            } elsif (java::lang::Object::jsame($self->{formType}, $formTypeFactory->{NULL_FORM_TYPE})
            ) {
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', $formTypeFactory->{UNK});
            }
        }
        return -1;
}


# throws Exception
sub processInputKey {
    my ($self, $gameKeyCode) = @_;
    return $self->SUPER::processInputKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::processInputKey');
        my $formTypeFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::FormTypeFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::FormTypeFactory'))->getInstance();
        if ($self->size() == 0) {
            return -1;
        }
        my $index = $self->getSelectedIndex();
        if (java::lang::Object::jsame($self->{formType}, $formTypeFactory->{HORIZONTAL_FORM})
             || java::lang::Object::jsame($self->{formType}, $formTypeFactory->{TEMP_HORIZONTAL_FORM})
            ) {
            if ($gameKeyCode == ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'))) {
                (++$index > 2147483647 && ($index = -2147483648));
            } elsif ($gameKeyCode == ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'))) {
                (--$index < -2147483648 && ($index = 2147483647));
            }
        } elsif (java::lang::Object::jsame($self->{formType}, $formTypeFactory->{VERTICAL_CENTER_FORM})
            ) {
            if ($gameKeyCode == ($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN'))) {
                (++$index > 2147483647 && ($index = -2147483648));
            } elsif ($gameKeyCode == ($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP'))) {
                (--$index < -2147483648 && ($index = 2147483647));
            }
        } elsif (java::lang::Object::jsame($self->{formType}, $formTypeFactory->{NULL_FORM_TYPE})
            ) {
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', $formTypeFactory->{UNK});
        }
        my $max = (((($self->size() - 1) & 4294967295) ^ 2147483648) - 2147483648);
        if ($index < 0) {
            $self->setSelectedIndex(0);
        } elsif ($index > $max) {
            $self->setSelectedIndex($max);
        } else {
            $self->setSelectedIndex($index);
        }
        return -1;
}


sub isInForm {
    my ($self, $point) = @_;
    return $self->SUPER::isInForm(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::GPoint'))) && __PACKAGE__->can('SUPER::isInForm');
        if ($self->{rectangleCollisionUtil}->isInside($self->{x}, (((($self->{y} - $self->{halfBorder}) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{rectangle}->getMaxX() + $self->{border}) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{rectangle}->getMaxY() + $self->{border}) & 4294967295) ^ 2147483648) - 2147483648), $point->getX(), $point->getY())) {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($point))->append($org::allbinary::graphics::form::ScrollSelectionForm::INSIDE_FORM)), $self, $org::allbinary::graphics::form::ScrollSelectionForm::IS_IN_FORM);
            return 1;
        }
        return 0;
}


# throws Exception
sub paintItem {
    my ($self, $graphics, $index, $item, $x, $y) = @_;
    return $self->SUPER::paintItem(@_[1..$#_]) if (@_ != 6 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::paintItem');
        $item->paintXY($graphics, $x, $y);
        my $width = $item->getMinimumWidth();
        my $height = $item->getMinimumHeight();
        $graphics->setColor(int($self->getButtonBasicColor() // java::lang::Object::jnpe()));
        my $adjustedBorder = 3;
        $graphics->drawRect((((($x - $self->{halfBorder} - $adjustedBorder) & 4294967295) ^ 2147483648) - 2147483648), (((($y - $self->{halfBorder} - $adjustedBorder) & 4294967295) ^ 2147483648) - 2147483648), (((($width + $self->{border} + $self->{adjustedExtraBorder}) & 4294967295) ^ 2147483648) - 2147483648), (((($height + $self->{border} + $self->{adjustedExtraBorder}) & 4294967295) ^ 2147483648) - 2147483648));
        return $self->{scrollSelectionFormFormTypeItemIndexPaintable}->paint($graphics, $index, $item, $x, $y);
}


# throws Exception
sub paintUnselectedItem {
    my ($self, $graphics, $index, $item, $x, $y) = @_;
    return $self->SUPER::paintUnselectedItem(@_[1..$#_]) if (@_ != 6 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::paintUnselectedItem');
        $graphics->setColor(int($self->getButtonBasicColor() // java::lang::Object::jnpe()));
        $item->paintUnselected($graphics, $x, $y);
        return $self->{scrollSelectionFormFormTypeItemIndexPaintable}->paint($graphics, $index, $item, $x, $y);
}


sub getDiffX {
    my ($self, $item) = @_;
    return $self->SUPER::getDiffX(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::getDiffX');
        return 0;
}


sub getDx {
    my ($self) = @_;
    return $self->SUPER::getDx(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDx');
        return $self->{x};
}


sub getDy {
    my ($self) = @_;
    return $self->SUPER::getDy(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDy');
        return $self->{y};
}


sub setButtonBasicColor {
    my ($self, $buttonBasicColor) = @_;
    return $self->SUPER::setButtonBasicColor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setButtonBasicColor');
        $self->{buttonBasicColor} = $buttonBasicColor;
}


sub getButtonBasicColor {
    my ($self) = @_;
    return $self->SUPER::getButtonBasicColor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getButtonBasicColor');
        return $self->{buttonBasicColor};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Canvas ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::math::RectangleCollisionUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::graphics::form::PaintableForm ();
# lazy: use org::allbinary::graphics::form::ItemPaintableFactory ();
# lazy: use org::allbinary::graphics::form::ItemIndexPaintable ();
# lazy: use org::allbinary::graphics::form::ItemIndexDx ();
# lazy: use org::allbinary::graphics::form::FormTypeFactory ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalPaintable ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalDx ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionFormVerticalPaintable ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionFormVericalDx ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionFormHorizontalPaintable ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionFormHorizontalDx ();

1;

