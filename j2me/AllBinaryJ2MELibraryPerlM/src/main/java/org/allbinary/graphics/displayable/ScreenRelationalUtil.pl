# Generated Code Do Not Modify

package org::allbinary::graphics::displayable::ScreenRelationalUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::displayable::ScreenRelationalUtil'->new() };

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::displayable::ScreenRelationalUtil::instance;
}


sub getScaleImage {
    my ($self, $image) = @_;
        return $self->getScaleWH($image->getWidth(), $image->getHeight());
}


sub getScaleWH {
    my ($self, $aWidth, $aHeight) = @_;
        return $self->getScaleWHA($aWidth, $aHeight, 20);
}


sub getScaleWHA {
    my ($self, $aWidth, $aHeight, $add) = @_;
        my $displayInfoSingleton = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        my $last = $displayInfoSingleton->getLast();
        my $width = $last->[$displayInfoSingleton->{WIDTH}];
        my $height = $last->[$displayInfoSingleton->{HEIGHT}];
        my $largestSize = $width;
        if ($largestSize < $height) {
            $largestSize = $height;
        }
        my $scale = ($largestSize) / $aWidth;
        return $scale;
}


sub getScaledHeight {
    my ($self, $aWidth, $aHeight) = @_;
        return unpack('l', pack('L', (int(($self->getScaleWH($aWidth, $aHeight) * $aHeight))) & 0xffffffff));
}


sub getScaledHeightAdd {
    my ($self, $aWidth, $aHeight, $add) = @_;
        return unpack('l', pack('L', (int(($self->getScaleWHA($aWidth, $aHeight, $add) * $aHeight))) & 0xffffffff));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();

1;

