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

package org::allbinary::graphics::j2me::workarea::tools::MouseStrings;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::j2me::workarea::tools::MouseStrings'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{MOUSE_PRESSED} = "mousePressed";
    $self->{MOUSE_RELEASED} = "mouseReleased";
    $self->{MOUSE_CLICKED} = "mouseClicked";
    $self->{MOUSE_DRAGGED} = "mouseDragged";
    $self->{MOUSE_MOVED} = "mouseMoved";
    $self->{MOUSE_PRESSED_LABEL} = "MousePressed" . (($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON_SEP} // 'null');
    $self->{MOUSE_RELEASED_LABEL} = "MouseReleased" . (($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON_SEP} // 'null');
    $self->{MOUSE_CLICKED_LABEL} = "MouseClicked" . (($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON_SEP} // 'null');
    $self->{MOUSE_DRAGGED_LABEL} = "MouseDragged" . (($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON_SEP} // 'null');
    $self->{MOUSE_MOVED_LABEL} = "MouseMoved" . (($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON_SEP} // 'null');
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::j2me::workarea::tools::MouseStrings::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

