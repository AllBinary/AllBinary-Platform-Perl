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

package org::allbinary::game::displayable::canvas::DemoCanvasProgressUtil;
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


sub showProgress {
    my ($class, $demoCanvas) = @_;
        'org::allbinary::game::displayable::canvas::DemoCanvasProgressUtil'->showProgressOptionallyInTheBackground($demoCanvas, 0);
}


sub showProgressOptionallyInTheBackground {
    my ($class, $demoCanvas, $background) = @_;
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
        $progressCanvas->startBackground($background);
        my $paintableArray = [(undef) x (2)];
        $paintableArray->[0] = $progressCanvas;
        $paintableArray->[1] = $demoCanvas->getDefaultPaintableInterface();
        $demoCanvas->setDefaultPaintableInterface(($java::lang::Object::jloaded{'org::allbinary::graphics::paint::PaintableComposite'} // java::lang::Object::jload('org::allbinary::graphics::paint::PaintableComposite'))->new($paintableArray));
        $demoCanvas->setPaintableInterface($demoCanvas->getDefaultPaintableInterface());
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::graphics::paint::PaintableComposite ();
# lazy: use org::allbinary::graphics::paint::PaintableInterface ();

1;

