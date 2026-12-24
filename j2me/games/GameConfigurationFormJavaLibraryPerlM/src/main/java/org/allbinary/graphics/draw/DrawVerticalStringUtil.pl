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

package org::allbinary::graphics::draw::DrawVerticalStringUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::draw::DrawVerticalStringUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{EMPTY_STRING} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
    $self->{charHeight} = 0 unless exists $self->{charHeight};
    $self->{offsetY} = 0 unless exists $self->{offsetY};
    $self->{offsetXArray} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_INT_ARRAY};
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::draw::DrawVerticalStringUtil::instance;
}


sub updateMeasurement {
    my ($self, $graphics, $string) = @_;
        my $openGLFeatureUtil = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureUtil'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureUtil'))->getInstance();
        my $font = $graphics->getFont();
        $self->{charHeight} = $font->getHeight();
        $self->{offsetY} = 0;
        if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
            $self->{charHeight} = (((($self->{charHeight} + (1)) & 4294967295) ^ 2147483648) - 2147483648);
        } elsif ($openGLFeatureUtil->isAnyThreed()) {
            $self->{charHeight} = (((($self->{charHeight} + (2)) & 4294967295) ^ 2147483648) - 2147483648);
            if (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
            } else {
                $self->{offsetY} = ((((2 + (int((((($self->{charHeight} * 2) & 4294967295) ^ 2147483648) - 2147483648) / 3))) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
        my $size = length($string);
        my $aChar = "\0";
        my $offsetXArray = [(0) x ($size)];
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $aChar = (($index) >= 0 && ($index) < length($string) ? substr($string, $index, 1) : java::lang::Object::jsioobe($index, $string));
            if ($openGLFeatureUtil->isAnyThreed()) {
                $offsetXArray->[$index] = int($font->charWidth($aChar) / 2);
            }
        }
        $self->{offsetXArray} = $offsetXArray;
}


sub paintVerticle {
    my ($self, $graphics, $string, $x, $y, $anchor) = @_;
        my $size = length($string);
        my $aChar = "\0";
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $aChar = (($index) >= 0 && ($index) < length($string) ? substr($string, $index, 1) : java::lang::Object::jsioobe($index, $string));
            $graphics->drawChar($aChar, (((($x + $self->{offsetXArray}->[$index]) & 4294967295) ^ 2147483648) - 2147483648), (((($y + ((((($self->{charHeight} * $index) & 4294967295) ^ 2147483648) - 2147483648)) + $self->{offsetY}) & 4294967295) ^ 2147483648) - 2147483648), $anchor);
        }
}


sub drawCenterString {
    my ($self, $graphics, $string, $offset, $length, $x, $y) = @_;
        my $width = (do { use integer; $graphics->getFont()->substringWidth($string, $offset, $length) >> 1 });
        try {
            $graphics->drawSubstring($string, $offset, $length, (((($x - $width) & 4294967295) ^ 2147483648) - 2147483648), $y, $self->{anchor});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Exception: stringLength: ")->appendint(length($string))->append(" offset: ")->appendint($offset)->append(" currentLength: ")->appendint($length)), $self, "drawCenterString");
            } else { die $jexception; }}
}


sub drawCenterStrings {
    my ($self, $graphics, $stringArray, $maxWidth, $x, $y) = @_;
        my $extraLines = 0;
        for (my $index = 0; $index < scalar(@{$stringArray}); $index++) {
            my $string = $stringArray->[$index];
            if (($string // "\x{110000}") ne ($self->{EMPTY_STRING} // "\x{110000}")) {
                my $width = $graphics->getFont()->stringWidth($string);
                my $minTotalLines = 1;
                if ($width > $maxWidth) {
                    $minTotalLines = (((((((((int($width / $maxWidth)) & 4294967295) ^ 2147483648) - 2147483648)) + 1) & 4294967295) ^ 2147483648) - 2147483648);
                }
                my $linePortion = ((((int(length($string) / $minTotalLines)) & 4294967295) ^ 2147483648) - 2147483648);
                my $offset = 0;
                my $currentLength = $linePortion;
                my $size = length($string);
                while ($offset < $size) {
                    if ((((($offset + $currentLength) & 4294967295) ^ 2147483648) - 2147483648) > $size) {
                        $currentLength = (((($size - $offset) & 4294967295) ^ 2147483648) - 2147483648);
                    }
                    if ((((($offset + $currentLength) & 4294967295) ^ 2147483648) - 2147483648) != $size) {
                        while ($currentLength > 0 && java::lang::Object::jchar_at($stringArray->[$index], $offset + $currentLength) ne " ") {
                            (--$currentLength < -2147483648 && ($currentLength = 2147483647));
                        }
                        if ($currentLength <= 4) {
                            $currentLength = $linePortion;
                        }
                    }
                    $self->drawCenterString(do { my $jc = $graphics; $jc }, do { my $jc = $string; $jc }, do { my $jc = $offset; $jc }, do { my $jc = $currentLength; $jc }, do { my $jc = $x; $jc }, ((((do { my $jc = $y; $jc } + ((((((((((do { my $jc = $index; $jc } + ($extraLines++ + 0 * ($extraLines > 2147483647 && ($extraLines = -2147483648)))) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{charHeight}) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648));
                    $offset = (((($offset + $currentLength) & 4294967295) ^ 2147483648) - 2147483648);
                    $currentLength = $linePortion;
                }
                (--$extraLines < -2147483648 && ($extraLines = 2147483647));
            }
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

