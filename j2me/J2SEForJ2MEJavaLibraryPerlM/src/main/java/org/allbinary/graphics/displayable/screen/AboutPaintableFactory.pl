#
# AllBinary Open License Version 1
# Copyright (c) 2022 AllBinary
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

package org::allbinary::graphics::displayable::screen::AboutPaintableFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::displayable::screen::AboutPaintableFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{paintableArray} = [($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance()];
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::displayable::screen::AboutPaintableFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $INFO = ["Built with the", "AllBinary Platform", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, "Comments or Questions:", "support\@allbinary.com"];
        my $DEVELOPERS = ["Developed By:", "Travis Berthelot"];
        $self->{paintableArray} = ($java::lang::Object::jloaded{'org::allbinary::game::paint::AboutPaintable'} // java::lang::Object::jload('org::allbinary::game::paint::AboutPaintable'))->getInstance($INFO, $DEVELOPERS)->getPaintableArrayInstance();
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::paint::AboutPaintable ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

