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
    $self->{ARGB_8888} = ($java::lang::Object::jloaded{'org::allbinary::graphics::OpenGLBitmapConfig'} // java::lang::Object::jload('org::allbinary::graphics::OpenGLBitmapConfig'))->new(($android::graphics::Bitmap::Config // java::lang::Object::jstatic('android::graphics::Bitmap', 'Config'))->{ARGB_8888});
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
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::OpenGLBitmap'} // java::lang::Object::jload('org::allbinary::graphics::OpenGLBitmap'))->new('android::graphics::Bitmap'->createBitmap($width, $height, $config->{bitmapConfig}));
}


# throws IOException
sub decodeStream {
    my ($self, $inputStream) = @_;
    return $self->SUPER::decodeStream(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::decodeStream');
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::OpenGLBitmap'} // java::lang::Object::jload('org::allbinary::graphics::OpenGLBitmap'))->new('android::graphics::BitmapFactory'->decodeStream($inputStream));
}


sub createBitmap_j1 {
    my ($self, $image) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::OpenGLBitmap'} // java::lang::Object::jload('org::allbinary::graphics::OpenGLBitmap'))->new(($image)->getBitmap());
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
use java::io::InputStream ();
# lazy: use javax::microedition::lcdui::Image ();
# use android::graphics::Bitmap ();
# use android::graphics::BitmapFactory ();
# use java::io::IOException ();
use org::allbinary::platform::graphics::PlatformBitmapBaseFactory ();
# lazy: use org::allbinary::platform::graphics::PlatformBitmapBase ();
# lazy: use org::microemu::android::device::AndroidImageInterface ();
# lazy: use org::allbinary::graphics::OpenGLBitmapConfig ();
# lazy: use org::allbinary::graphics::OpenGLBitmap ();

1;

