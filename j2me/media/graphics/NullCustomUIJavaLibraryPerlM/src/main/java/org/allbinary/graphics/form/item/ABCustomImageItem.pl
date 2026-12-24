# Generated Code Do Not Modify

package org::allbinary::graphics::form::item::ABCustomImageItem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::item::ABCustomItem';


sub _init_fields {
    my ($self) = @_;
    $self->{yOffset} = 0;
}


sub new {
    my ($class, $label, $image, $layout, $altText, $basicColor, $yOffset) = @_;
    @{$java::lang::Object::jpre{$class}}{'yOffset'} = (0); my $self = $class->SUPER::new($label, $basicColor, $basicColor);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getImage {
    my ($self) = @_;
    return $self->SUPER::getImage(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getImage');
        return ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE'));
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::graphics::form::item::ABCustomItem ();

1;

