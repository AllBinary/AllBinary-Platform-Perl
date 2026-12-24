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

package org::allbinary::graphics::opengles::OpenGLESStrings;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub set {
    my ($self, $gl) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub initFont {
    my ($self, $gl, $width, $height) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub update {
    my ($self, $gl, $width, $height) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub drawChar {
    my ($self, $gl, $graphics, $character, $x, $y, $anchor) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub drawChars {
    my ($self, $gl, $graphics, $data, $offset, $length, $x, $y, $anchor) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub drawString {
    my ($self, $gl, $graphics, $string, $x, $y, $anchor) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub drawSubstring {
    my ($self, $gl, $graphics, $string, $offset, $len, $x, $y, $anchor) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub charWidth {
    my ($self, $ch) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub charsWidth {
    my ($self, $ch, $offset, $length) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub stringWidth_j1 {
    my ($self, $string) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub stringWidth_j3 {
    my ($self, $string, $offset, $len) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

sub stringWidth {
    my ($invocant, @arguments) = @_;
    return stringWidth_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return stringWidth_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method stringWidth takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();

1;

