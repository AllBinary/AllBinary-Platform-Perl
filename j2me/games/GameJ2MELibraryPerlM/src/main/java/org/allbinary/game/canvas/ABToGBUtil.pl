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

package org::allbinary::game::canvas::ABToGBUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::ABToGBUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{abCanvas} = ($javax::microedition::lcdui::NullCanvas::NULL_CANVAS // java::lang::Object::jstatic('javax::microedition::lcdui::NullCanvas', 'NULL_CANVAS'));
    $self->{allBinaryGameLayerManager} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::AllBinaryGameLayerManager'} // java::lang::Object::jload('org::allbinary::game::layer::AllBinaryGameLayerManager'))->getNullInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::ABToGBUtil::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Canvas ();
use javax::microedition::lcdui::NullCanvas ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();

1;

