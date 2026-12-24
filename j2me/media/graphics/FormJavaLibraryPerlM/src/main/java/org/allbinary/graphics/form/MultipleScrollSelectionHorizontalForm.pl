# Generated Code Do Not Modify

package org::allbinary::graphics::form::MultipleScrollSelectionHorizontalForm;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::ScrollSelectionForm','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{rectPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
    $self->{multipleScrollSelectionHorizontalFormTypeItemIndexPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ItemIndexPaintable'} // java::lang::Object::jload('org::allbinary::graphics::form::ItemIndexPaintable'))->getInstance();
    $self->{backgroundColor} = int(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{TRANSPARENT_GREY} // java::lang::Object::jnpe());
    $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{logged} = 0;
    $self->{fontHeight} = 0;
}


# throws Exception
sub createForm {
    my ($class, $title, $items, $rectangle, $formType, $border, $backgroundBasicColor, $foregroundBasicColor) = @_;
        my $scrollSelectionForm = 'org::allbinary::graphics::form::MultipleScrollSelectionHorizontalForm'->new($title, $items, ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ItemPaintableFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::ItemPaintableFactory'))->getInstance(), $border, $backgroundBasicColor, $foregroundBasicColor);
        $scrollSelectionForm->init($rectangle, $formType);
        return $scrollSelectionForm;
}


sub new {
    my ($class, $title, $items, $formPaintableFactory, $border, $backgroundBasicColor, $foregroundBasicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'backgroundColor', 'logged', 'fontHeight'} = (0, 0, 0); my $self = $class->SUPER::new($title, $items, $formPaintableFactory, $border, 3, $backgroundBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
        if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isJ2ME() || ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
        } else {
            $self->{rectPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::MultipleScrollSelectionFormRectPaintable'} // java::lang::Object::jload('org::allbinary::graphics::form::MultipleScrollSelectionFormRectPaintable'))->new($self);
        }
    return $self;
}


sub fillRect {
    my ($self, $graphics) = @_;
    return $self->SUPER::fillRect(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::fillRect');
        $graphics->setColor($self->{backgroundColor});
        $graphics->fillRect($self->{x}, $self->{y}, $self->{rectangle}->getWidth(), $self->{rectangle}->getHeight());
}


# throws Exception
sub init {
    my ($self, $rectangle, $formType) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::Rectangle'))) && __PACKAGE__->can('SUPER::init');
        $self->SUPER::init($rectangle, $formType);
        my $formTypeFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::FormTypeFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::FormTypeFactory'))->getInstance();
        if (java::lang::Object::jsame($formType, $formTypeFactory->{HORIZONTAL_FORM})
            ) {
            $self->{multipleScrollSelectionHorizontalFormTypeItemIndexPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::MultipleScrollSelectionFormHorizontalPaintable'} // java::lang::Object::jload('org::allbinary::graphics::form::MultipleScrollSelectionFormHorizontalPaintable'))->new($self);
        } elsif (java::lang::Object::jsame($formType, $formTypeFactory->{VERTICAL_CENTER_FORM})
            ) {
            $self->{multipleScrollSelectionHorizontalFormTypeItemIndexPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::MultipleScrollSelectionFormVerticalPaintable'} // java::lang::Object::jload('org::allbinary::graphics::form::MultipleScrollSelectionFormVerticalPaintable'))->new($self);
        } elsif (java::lang::Object::jsame($formType, $formTypeFactory->{NULL_FORM_TYPE})
            ) {
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', $formTypeFactory->{UNK});
        }
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{fontHeight} = $font->getHeight();
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


# throws Exception
sub paintHorizontal {
    my ($self, $graphics, $index, $item, $dx, $dy) = @_;
    return $self->SUPER::paintHorizontal(@_[1..$#_]) if (@_ != 6 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::paintHorizontal');
        my $dx2 = (((($self->paintItem($graphics, $index, $item, $dx, $dy) + $self->{border}) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{paintable}->paint($graphics, $index, $dx, $dy);
        $dx = $dx2;
        return $dx;
}


# throws Exception
sub paintVertical {
    my ($self, $graphics, $index, $item, $dx, $dy) = @_;
    return $self->SUPER::paintVertical(@_[1..$#_]) if (@_ != 6 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::paintVertical');
        $self->paintItem($graphics, $index, $item, $dx, $dy);
        $self->{paintable}->paint($graphics, $index, $dx, $dy);
        return $dx;
}


sub getStartIndex {
    my ($self) = @_;
    return $self->SUPER::getStartIndex(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStartIndex');
        return $self->getSelectedIndex();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        try {
            $self->{myFontProcessor}->process($graphics);
            my $start = $self->getStartIndex();
            my $size = $self->size();
            my $dx = $self->{x};
            my $dy = $self->{y};
            $self->{rectPaintable}->paint($graphics);
            $graphics->drawString($self->getTitle(), $self->{x}, (((($self->{y} - $self->{fontHeight}) & 4294967295) ^ 2147483648) - 2147483648), 0);
            my $item = undef;
            for (my $index = $start; $index < $size; $index++) {
                $item = $self->get($index);
                if ($dx >= $self->{rectangle}->getMaxX()) {
                    if ($self->{logged}) {
                    } else {
                        $self->{logged} = 1;
                        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("painting beyond maxx: ")->appendint($self->{rectangle}->getMaxX())), $self, $self->{canvasStrings}->{PAINT});
                    }
                }
                $dx = $self->{multipleScrollSelectionHorizontalFormTypeItemIndexPaintable}->paint($graphics, $index, $item, $dx, $dy);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{canvasStrings}->{PAINT});
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::graphics::form::ScrollSelectionForm ();
# lazy: use org::allbinary::graphics::form::ItemPaintableFactory ();
# lazy: use org::allbinary::graphics::form::ItemIndexPaintable ();
# lazy: use org::allbinary::graphics::form::MultipleScrollSelectionFormRectPaintable ();
# lazy: use org::allbinary::graphics::form::FormTypeFactory ();
# lazy: use org::allbinary::graphics::form::MultipleScrollSelectionFormVerticalPaintable ();
# lazy: use org::allbinary::graphics::form::MultipleScrollSelectionFormHorizontalPaintable ();

1;

