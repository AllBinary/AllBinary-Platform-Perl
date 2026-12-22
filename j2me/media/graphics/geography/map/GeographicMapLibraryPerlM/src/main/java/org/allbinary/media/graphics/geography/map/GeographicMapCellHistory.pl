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

package org::allbinary::media::graphics::geography::map::GeographicMapCellHistory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object','org::allbinary::graphics::font::UpdateMyFontInterface';

our $NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = [(undef) x (0)];

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{booleanFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance();
    $self->{list} = undef unless exists $self->{list};
    $self->{visitedList} = undef unless exists $self->{visitedList};
    $self->{MISSED_INFO} = "Missed";
    $self->{animation} = ($java::lang::Object::jloaded{'org::allbinary::animation::text::TextAnimation'} // java::lang::Object::jload('org::allbinary::animation::text::TextAnimation'))->new($self->{MISSED_INFO}, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))->getInstance());
    $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{totalVisited} = 0 unless exists $self->{totalVisited};
    $self->{halfWidth} = 0;
    $self->{fontHeight} = 0;
    $self->{RED} = int(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{RED});
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->{visitedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->init();
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
        my $font = $graphics->getFont();
        $self->{fontHeight} = $font->getHeight();
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


sub getTotalVisited {
    my ($self) = @_;
        return $self->{totalVisited};
}


sub getTotalNotVisited {
    my ($self) = @_;
        return (((($self->getSize() - $self->{totalVisited}) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getSize {
    my ($self) = @_;
        return $self->{list}->size();
}


sub trackAll {
    my ($self, $list) = @_;
        my $size = $list->size();
        $self->{list}->ensureCapacity($size);
        $self->{visitedList}->ensureCapacity($size);
        my $geographicMapCellPosition = undef;
        for (my $index = 0; $index < $size; $index++) {
            $geographicMapCellPosition = $list->get($index);
            $self->track($geographicMapCellPosition);
        }
}


sub track {
    my ($self, $geographicMapCellPosition) = @_;
        if (!($self->{list}->contains($geographicMapCellPosition))) {
            $self->{list}->add($geographicMapCellPosition);
            $self->{visitedList}->add($self->{booleanFactory}->{FALSE});
        }
}


sub getTracked {
    my ($self) = @_;
        return $self->{list};
}


sub getVisited {
    my ($self) = @_;
        return $self->{visitedList};
}


sub getAfterIfNotLast {
    my ($self, $geographicMapCellPosition) = @_;
        my $localList = $self->{list};
        my $index = $localList->indexOf($geographicMapCellPosition);
        if ($localList->size() > (((($index + 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            return $localList->get((((($index + 1) & 4294967295) ^ 2147483648) - 2147483648));
        }
        return $geographicMapCellPosition;
}


sub getFirstUnvisited {
    my ($self) = @_;
        my $localList = $self->{list};
        my $localVisitedList = $self->{visitedList};
        my $size = $localVisitedList->size();
        my $value = undef;
        for (my $index = 0; $index < $size; $index++) {
            $value = $self->{visitedList}->get($index);
            if (java::lang::Object::jsame($value, $self->{booleanFactory}->{FALSE})
            ) {
                return $localList->get($index);
            }
        }
        return $localList->get(0);
}


sub getFirstUnvisitedIndex {
    my ($self) = @_;
        my $localVisitedList = $self->{visitedList};
        my $size = $localVisitedList->size();
        my $value = undef;
        for (my $index = 0; $index < $size; $index++) {
            $value = $self->{visitedList}->get($index);
            if (java::lang::Object::jsame($value, $self->{booleanFactory}->{FALSE})
            ) {
                return $index;
            }
        }
        return 0;
}


sub getInPathButNotTracked {
    my ($self, $pathList) = @_;
        my $inPathButNotTrackedList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $localList = $self->{list};
        my $size = $pathList->size();
        my $geographicMapCellPosition = undef;
        for (my $index = 0; $index < $size; $index++) {
            $geographicMapCellPosition = $pathList->get($index);
            if (!($localList->contains($geographicMapCellPosition))) {
                $inPathButNotTrackedList->add($geographicMapCellPosition);
            }
        }
        return $inPathButNotTrackedList;
}


sub isVisited {
    my ($self, $geographicMapCellPosition) = @_;
        my $index = $self->{list}->indexOf($geographicMapCellPosition);
        if ($index != -1) {
            my $value = $self->{visitedList}->get($index);
            if (java::lang::Object::jsame($value, $self->{booleanFactory}->{TRUE})
            ) {
                return 1;
            }
        } else {
        }
        return 0;
}


sub visit {
    my ($self, $geographicMapCellPosition) = @_;
        my $index = $self->{list}->indexOf($geographicMapCellPosition);
        my $value = undef;
        if ($index != -1) {
            $value = $self->{visitedList}->get($index);
            my $TRUE = $self->{booleanFactory}->{TRUE};
            if (!java::lang::Object::jsame($value, $TRUE)
            ) {
                $self->{visitedList}->set($index, $TRUE);
                (++$self->{totalVisited} > 2147483647 && ($self->{totalVisited} = -2147483648));
                return 1;
            }
        } else {
        }
        return 0;
}


# throws Exception
sub isAllVisited {
    my ($self) = @_;
        if ((0 + $self->{totalVisited}) == (((($self->getSize() - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub isAllVisited2 {
    my ($self) = @_;
        if ((0 + $self->{totalVisited}) == $self->getSize()) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub isPortionVisited {
    my ($self, $basicDecimal) = @_;
        my $size = $self->getSize();
        my $numberRequired = ((((int(((((($size << (($basicDecimal->getScaledFactor()) & 31)) & 4294967295) ^ 2147483648) - 2147483648)) / (((($basicDecimal->getUnscaled()) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        my $numberNotVisited = (((($self->getSize() - 1 - $self->{totalVisited}) & 4294967295) ^ 2147483648) - 2147483648);
        if ((((($size - $numberNotVisited) & 4294967295) ^ 2147483648) - 2147483648) > $numberRequired) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub reset {
    my ($self) = @_;
        my $localVisitedList = $self->{visitedList};
        my $localFalseBoolean = $self->{booleanFactory}->{FALSE};
        my $size = $localVisitedList->size();
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $localVisitedList->set($index, $localFalseBoolean);
        }
        $self->{totalVisited} = 0;
}


sub paintNotVisitedRelativeToPoint {
    my ($self, $graphics, $tiledLayer, $point) = @_;
        my $x = (((($point->getX() - $tiledLayer->getXP()) & 4294967295) ^ 2147483648) - 2147483648);
        my $y = (((($point->getY() - $tiledLayer->getYP()) & 4294967295) ^ 2147483648) - 2147483648);
        if ($self->{halfWidth} == 0) {
            $self->{halfWidth} = (do { use integer; $graphics->getFont()->stringWidth($self->{MISSED_INFO}) >> 1 });
        }
        my $height = ((((2 * $self->{fontHeight}) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{animation}->paintXY($graphics, (((($x + $self->{halfWidth}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + ($height)) & 4294967295) ^ 2147483648) - 2147483648));
}


sub paintNotVisited {
    my ($self, $graphics, $geographicMapInterface) = @_;
        try {
            $self->{myFontProcessor}->process($graphics);
            $graphics->setColor($self->{RED});
            my $localVisitedList = $self->{visitedList};
            my $size = $localVisitedList->size();
            my $geographicMapCellPosition = undef;
            my $isCellVisitedBoolean = undef;
            for (my $index = $size; (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
                $geographicMapCellPosition = $self->{list}->get($index);
                $isCellVisitedBoolean = $localVisitedList->get($index);
                if (!($isCellVisitedBoolean)) {
                    $self->paintNotVisitedRelativeToPoint($graphics, $geographicMapInterface->getAllBinaryTiledLayer(), $geographicMapCellPosition->getPoint());
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "paintNotVisited", $e);
            } else { die $jexception; }}
}


sub init {
    my ($self) = @_;
        $self->{list}->clear();
        $self->{visitedList}->clear();
        $self->{totalVisited} = 0;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::text::TextAnimation ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
# lazy: use org::allbinary::logic::math::BasicDecimal ();

1;

