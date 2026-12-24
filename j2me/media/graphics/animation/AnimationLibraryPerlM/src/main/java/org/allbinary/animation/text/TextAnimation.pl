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

package org::allbinary::animation::text::TextAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::IndexedAnimation','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{updateMyFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{myFontProcessor} = $self->{updateMyFontProcessor};
    $self->{textArrayP} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{ONE_EMPTY_STRING_ARRAY};
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
    $self->{fontHeight} = 0;
    $self->{offsetY} = 0;
    $self->{textChangeListener} = ($java::lang::Object::jloaded{'org::allbinary::animation::text::TextChangeListener'} // java::lang::Object::jload('org::allbinary::animation::text::TextChangeListener'))->getInstance();
}


sub new {
    my ($class, $text, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'anchor', 'fontHeight', 'offsetY'} = (0, 0, 0); my $self = $class->SUPER::new($animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->setText($text);
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{fontHeight} = $font->getHeight();
        my $adjustedFontHeight = java::lang::Object::jd2i(-($self->{fontHeight} * 2.00));
        $self->{offsetY} = (($java::lang::Object::jloaded{'org::allbinary::graphics::threed::SWTJOGLProcessor'} // java::lang::Object::jload('org::allbinary::graphics::threed::SWTJOGLProcessor'))->getInstance()->isJOGL() ? $adjustedFontHeight : 0);
        $self->{textChangeListener}->onMeasure();
        $self->{textChangeListener} = ($java::lang::Object::jloaded{'org::allbinary::animation::text::TextChangeListener'} // java::lang::Object::jload('org::allbinary::animation::text::TextChangeListener'))->getInstance();
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


# throws Exception
sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{myFontProcessor}->process($graphics);
        $self->paintXYNoUpdate($graphics, $x, $y);
}


sub paintXYNoUpdate {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXYNoUpdate(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXYNoUpdate');
        $self->{basicSetColorUtil}->setBasicColorP3($graphics, $self->getBasicColorP(), $self->getColor());
        my $size = scalar(@{$self->{textArrayP}});
        for (my $index = 0; $index < $size; $index++) {
            $graphics->drawString($self->{textArrayP}->[$index], $x, (((($y + $self->{offsetY} + ((((($index * $self->{fontHeight}) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648), $self->{anchor});
        }
}


sub setTextWithOnMeasure {
    my ($self, $text, $textChangeListener) = @_;
    return $self->SUPER::setTextWithOnMeasure(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setTextWithOnMeasure');
        $self->setText($text);
        $self->{textChangeListener} = $textChangeListener;
}


sub setText {
    my ($self, $text) = @_;
    return $self->SUPER::setText(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setText');
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        if (length($text) > 0) {
            my $index = 0;
            my $startIndex = 0;
            my $endIndex = 0;
            while ($index >= 0) {
                $startIndex = $index;
                $index = index($text, "\n", $startIndex);
                $endIndex = $index;
                if ($index < 0) {
                    $endIndex = length($text);
                }
                $list->add((($startIndex) >= 0 && ($endIndex) <= length($text) && ($startIndex) <= ($endIndex) ? substr($text, ($startIndex), ($endIndex) - ($startIndex)) : java::lang::Object::jsubstring($text, ($startIndex), ($endIndex))));
                if ($index < 0) {
                    last;
                }
                (++$index > 2147483647 && ($index = -2147483648));
            }
        }
        if ($list->size() > 0) {
            my $textArray = [(undef) x ($list->size())];
            my $size = $list->size();
            for (my $index = 0; $index < $size; $index++) {
                $textArray->[$index] = $list->get($index);
            }
            $self->{textArrayP} = $textArray;
        } else {
            $self->{textArrayP} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{ONE_EMPTY_STRING_ARRAY};
        }
        $self->{myFontProcessor} = $self->{updateMyFontProcessor};
}


sub getTextArray {
    my ($self) = @_;
    return $self->SUPER::getTextArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTextArray');
        return $self->{textArrayP};
}


sub getFontHeight {
    my ($self) = @_;
    return $self->SUPER::getFontHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFontHeight');
        return $self->{fontHeight};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::IndexedAnimation ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
# lazy: use org::allbinary::graphics::threed::SWTJOGLProcessor ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::animation::text::TextChangeListener ();

1;

