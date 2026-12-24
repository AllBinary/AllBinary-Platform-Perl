# Generated Code Do Not Modify

package org::allbinary::logic::visual::media::ImageIOUtil;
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
sub read {
    my ($class, $file) = @_;
        return 'javax::imageio::ImageIO'->read(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFileNativeUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFileNativeUtil'))->get($file));
}


# throws Exception
sub write {
    my ($class, $renderedImage, $name, $file) = @_;
        return 'javax::imageio::ImageIO'->write($renderedImage, $name, ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFileNativeUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFileNativeUtil'))->get($file));
}

use java::lang::Object ();
# use java::awt::image::BufferedImage ();
# use java::awt::image::RenderedImage ();
# use javax::imageio::ImageIO ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::AbFileNativeUtil ();

1;

