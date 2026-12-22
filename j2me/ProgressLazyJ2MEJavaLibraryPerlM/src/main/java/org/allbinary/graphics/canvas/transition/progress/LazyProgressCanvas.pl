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

package org::allbinary::graphics::canvas::transition::progress::LazyProgressCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::canvas::transition::progress::ProgressCanvas';



sub new {
    my ($class, $title, $backgroundBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new($title, $backgroundBasicColor, $foregroundBasicColor);
        # super(...) made $self above
    return $self;
}


sub start {
    my ($self) = @_;
    return $self->SUPER::start(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::start');
        $self->SUPER::start();
        $self->{hasPainted} = 0;
}


sub end {
    my ($self) = @_;
    return $self->SUPER::end(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::end');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{END_METHOD_NAME});
            $self->endActual();
            $self->{paintable} = $self->{GAUGE_PAINTABLE};
            ($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance()->runTask();
            ($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance()->progressEnded();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->putF($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{END_METHOD_NAME});
            } else { die $jexception; }}
}


sub inGame {
    my ($self) = @_;
    return $self->SUPER::inGame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::inGame');
        $self->{inGameProcessor} = ($java::lang::Object::jloaded{'org::allbinary::canvas::Processor'} // java::lang::Object::jload('org::allbinary::canvas::Processor'))->getInstance();
}


sub endFromInitialLazyLoadingComplete {
    my ($self) = @_;
    return $self->SUPER::endFromInitialLazyLoadingComplete(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::endFromInitialLazyLoadingComplete');
        $self->SUPER::endFromInitialLazyLoadingComplete();
        $self->{paintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
}


sub endIfPaintedSinceStart {
    my ($self) = @_;
    return $self->SUPER::endIfPaintedSinceStart(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::endIfPaintedSinceStart');
        if (java::lang::Object::jsame($self->{paintable}, $self->{GAUGE_PAINTABLE})
             && $self->{hasPainted}) {
            $self->endFromInitialLazyLoadingComplete();
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::canvas::Processor ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();

1;

