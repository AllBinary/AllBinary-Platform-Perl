# Generated Code Do Not Modify

package org::allbinary::graphics::form::item::ABCustomItem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NULL_CUSTOM_ITEM, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };


sub getNullInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame($org::allbinary::graphics::form::item::ABCustomItem::NULL_CUSTOM_ITEM, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::graphics::form::item::ABCustomItem::NULL_CUSTOM_ITEM = 'org::allbinary::graphics::form::item::ABCustomItem'->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE});
        }
        return $org::allbinary::graphics::form::item::ABCustomItem::NULL_CUSTOM_ITEM;
}


sub new {
    my ($class, $label, $backgroundBasicColor, $foregroundBasicColor) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub setOwner {
    my ($self, $owner) = @_;
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
}


sub paintUnselected {
    my ($self, $graphics, $x, $y) = @_;
}


sub isFocusable {
    my ($self) = @_;
        return 0;
}


sub getLabel {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub setLabel {
    my ($self, $label) = @_;
}


sub getHeight {
    my ($self) = @_;
        return 0;
}


sub setHeight {
    my ($self, $height) = @_;
}


sub getValue {
    my ($self) = @_;
        return 0.0;
}


sub setValue {
    my ($self, $value) = @_;
}


sub getMinimumWidth {
    my ($self) = @_;
        return 0;
}


sub getMinimumHeight {
    my ($self) = @_;
        return 0;
}


sub preMeasurement {
    my ($self, $graphics) = @_;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Screen ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

