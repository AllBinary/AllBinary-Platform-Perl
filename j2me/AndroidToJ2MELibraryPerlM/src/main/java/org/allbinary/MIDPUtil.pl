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

#like microemu-playn, so the languages without overloading can be generated. The J2ME version uses the MIDP overloads.
package org::allbinary::MIDPUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::MIDPUtil'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::MIDPUtil::instance;
}


sub createImageWH {
    my ($self, $width, $height) = @_;
        return ($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createImageWH($width, $height);
}


sub createImageFromByteArray {
    my ($self, $imageData, $imageOffset, $imageLength) = @_;
        return ($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createImageFromByteArray($imageData, $imageOffset, $imageLength);
}


# throws IOException
sub createImageFromInputStream {
    my ($self, $inputStream) = @_;
        return ($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createImageFromInputStream($inputStream);
}


# throws IOException, MediaException
sub createPlayerFromInputStream {
    my ($self, $inputStream, $type) = @_;
        return ($java::lang::Object::jloaded{'javax::microedition::media::Manager'} // java::lang::Object::jload('javax::microedition::media::Manager'))->createPlayerFromInputStream($inputStream, $type);
}


sub appendItem {
    my ($self, $form, $item) = @_;
        return $form->appendItem($item);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::io::IOException ();
use java::io::InputStream ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use javax::microedition::lcdui::Item ();
# lazy: use javax::microedition::media::Manager ();
# lazy: use javax::microedition::media::MediaException ();
# lazy: use javax::microedition::media::Player ();
# lazy: use org::allbinary::graphics::displayable::screen::CommandForm ();

1;

