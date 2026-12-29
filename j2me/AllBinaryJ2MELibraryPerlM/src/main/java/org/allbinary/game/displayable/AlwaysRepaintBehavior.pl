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

package org::allbinary::game::displayable::AlwaysRepaintBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::displayable::RepaintBehavior';

tie our $instanceC, 'java::lang::LazyStatic', sub { 'org::allbinary::game::displayable::AlwaysRepaintBehavior'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NAME_pAlwaysRepaintBehavior} = "AlwaysRepaintBehavior";
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::displayable::AlwaysRepaintBehavior::instanceC;
}


sub repaint {
    my ($self, $canvas) = @_;
    return $self->SUPER::repaint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::repaint');
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $openGLFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance();
        if ($features->isFeature($openGLFeatureFactory->{OPENGL})) {
            ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance()->process();
        } else {
            my $thread = 'java::lang::Thread'->new(($java::lang::Object::jloaded{'org::allbinary::game::displayable::RepaintRunnable'} // java::lang::Object::jload('org::allbinary::game::displayable::RepaintRunnable'))->new($canvas), $self->{NAME_pAlwaysRepaintBehavior});
            $thread->start();
        }
}


sub onChangeRepaint {
    my ($self, $canvas) = @_;
    return $self->SUPER::onChangeRepaint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onChangeRepaint');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::thread::NullRunnable ();
use org::allbinary::game::displayable::RepaintBehavior ();
use java::lang::Thread ();
# lazy: use org::allbinary::game::displayable::RepaintRunnable ();

1;

