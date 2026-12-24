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

package org::allbinary::image::opengles::OpenGLESImageExclusionUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::image::opengles::OpenGLESImageExclusionUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{EXCLUSION} = "font";
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::image::opengles::OpenGLESImageExclusionUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub isCustomScaling {
    my ($self, $image) = @_;
        my $imageName = $image->getName();
        my $isNormalScaling = $self->{list}->size() == 0 || (index($imageName, $self->{EXCLUSION}) == 0);
        if ($isNormalScaling) {
            return 0;
        } else {
            my $size = $self->{list}->size();
            my $name = undef;
            for (my $index = 0; $index < $size; $index++) {
                $name = $self->{list}->get($index);
                if ((index($imageName, $name) == 0)) {
                    $isNormalScaling = 1;
                }
            }
        }
        if ($isNormalScaling) {
            return 0;
        } else {
            return 1;
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

