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

package org::allbinary::game::score::HighScoresPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::graphics::paint::Paintable','org::allbinary::graphics::color::ColorChangeListener','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{displayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
    $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{basicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE};
    $self->{highScores} = ($java::lang::Object::jloaded{'org::allbinary::game::score::NullHighScoresSingletonFactory'} // java::lang::Object::jload('org::allbinary::game::score::NullHighScoresSingletonFactory'))->getInstance();
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
    $self->{charHeight} = 0 unless exists $self->{charHeight};
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'anchor', 'charHeight'} = (0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{charHeight} = $font->getHeight();
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        my $colorChangeEvent = $eventObject;
        $self->{basicColor} = $colorChangeEvent->getBasicColorP();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{myFontProcessor}->process($graphics);
        my $width = $self->{displayInfoSingleton}->getLastWidth();
        my $height = $self->{displayInfoSingleton}->getLastHeight();
        $graphics->setColor(int($self->getBasicColorP() // java::lang::Object::jnpe()));
        my $heading = $self->{highScores}->getHeading();
        my $topScoresWidth = (do { use integer; $graphics->getFont()->stringWidth($heading) >> 1 });
        my $charHeight = $self->{charHeight};
        $graphics->drawString($heading, (((((do { use integer; $width >> 1 }) - $topScoresWidth) & 4294967295) ^ 2147483648) - 2147483648), $charHeight, $self->{anchor});
        $graphics->drawString($self->{highScores}->getColumnOneHeading(), 10, (((($charHeight * 3) & 4294967295) ^ 2147483648) - 2147483648), $self->{anchor});
        my $columnTwoHeading = $self->{highScores}->getColumnTwoHeading();
        my $columnTwoHeadingWidth = $graphics->getFont()->stringWidth($columnTwoHeading);
        $graphics->drawString($columnTwoHeading, (((($width - 10 - $columnTwoHeadingWidth) & 4294967295) ^ 2147483648) - 2147483648), (((($charHeight * 3) & 4294967295) ^ 2147483648) - 2147483648), $self->{anchor});
        my $index = 4;
        my $largestSecondColumnWidth = $columnTwoHeadingWidth;
        my $list = $self->{highScores}->getList();
        my $size = $list->size();
        my $vectorIndex = 0;
        my $highScore = undef;
        while ($vectorIndex < $size && (((($charHeight * $index) & 4294967295) ^ 2147483648) - 2147483648) < (((($height - ((((($charHeight * 2) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) {
            $highScore = $list->{objectArray}->[$vectorIndex];
            my $nextScoreWidth = $graphics->getFont()->stringWidth($highScore->getScoreString());
            if ($nextScoreWidth > $largestSecondColumnWidth) {
                $largestSecondColumnWidth = $nextScoreWidth;
            }
            (++$vectorIndex > 2147483647 && ($vectorIndex = -2147483648));
        }
        $vectorIndex = 0;
        while ($vectorIndex < $size && (((($charHeight * $index) & 4294967295) ^ 2147483648) - 2147483648) < (((($height - ((((($charHeight * 2) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) {
            $highScore = $list->{objectArray}->[$vectorIndex];
            $graphics->drawString($highScore->getName(), 10, (((($charHeight * $index) & 4294967295) ^ 2147483648) - 2147483648), $self->{anchor});
            $graphics->drawString($highScore->getScoreString(), (((($width - 10 - $largestSecondColumnWidth) & 4294967295) ^ 2147483648) - 2147483648), (((($charHeight * $index) & 4294967295) ^ 2147483648) - 2147483648), $self->{anchor});
            (++$index > 2147483647 && ($index = -2147483648));
            (++$vectorIndex > 2147483647 && ($vectorIndex = -2147483648));
        }
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBasicColorP');
        $self->{basicColor} = $basicColor;
}


sub getBasicColorP {
    my ($self) = @_;
    return $self->SUPER::getBasicColorP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBasicColorP');
        return $self->{basicColor};
}


sub setHighScores {
    my ($self, $highScores) = @_;
    return $self->SUPER::setHighScores(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHighScores');
        $self->{highScores} = $highScores;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::ColorChangeEvent ();
use org::allbinary::graphics::color::ColorChangeListener ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::game::score::NullHighScoresSingletonFactory ();

1;

