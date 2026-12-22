# Generated Code Do Not Modify

package org::allbinary::graphics::OpenGLBitmapFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::platform::graphics::PlatformBitmapBaseFactory';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::OpenGLBitmapFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{ARGB_8888} = ($java::lang::Object::jloaded{'org::allbinary::graphics::OpenGLBitmapConfig'} // java::lang::Object::jload('org::allbinary::graphics::OpenGLBitmapConfig'))->new(undef);
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::OpenGLBitmapFactory::instance;
}


sub createBitmap_j3 {
    my ($self, $width, $height, $config) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::OpenGLBitmap'} // java::lang::Object::jload('org::allbinary::graphics::OpenGLBitmap'))->new(($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createImage($width, $height));
}


# throws Exception
sub decodeStream {
    my ($self, $inputStream) = @_;
    return $self->SUPER::decodeStream(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::decodeStream');
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::OpenGLBitmap'} // java::lang::Object::jload('org::allbinary::graphics::OpenGLBitmap'))->new(($java::lang::Object::jloaded{'org::allbinary::image::ImageFactory'} // java::lang::Object::jload('org::allbinary::image::ImageFactory'))->getInstance()->createImageFromInputStream($inputStream));
}


sub createBitmap_j1 {
    my ($self, $image) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::OpenGLBitmap'} // java::lang::Object::jload('org::allbinary::graphics::OpenGLBitmap'))->new($image);
}

sub createBitmap {
    my ($invocant, @arguments) = @_;
    return createBitmap_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return createBitmap_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::createBitmap(@arguments) if __PACKAGE__->can('SUPER::createBitmap');
    die "No method createBitmap takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::io::IOException ();
use java::io::InputStream ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::image::ImageFactory ();
use org::allbinary::platform::graphics::PlatformBitmapBaseFactory ();
# lazy: use org::allbinary::platform::graphics::PlatformBitmapBase ();
# lazy: use org::allbinary::graphics::OpenGLBitmapConfig ();
# lazy: use org::allbinary::graphics::OpenGLBitmap ();

1;

