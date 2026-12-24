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

package org::allbinary::image::ChoiceGroupImageUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::image::ChoiceGroupImageUtil'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::image::ChoiceGroupImageUtil::instance;
}


sub init {
    my ($self) = @_;
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $choiceGroupFactory = ($java::lang::Object::jloaded{'javax::microedition::lcdui::ChoiceGroupImageFactory'} // java::lang::Object::jload('javax::microedition::lcdui::ChoiceGroupImageFactory'))->getInstance();
        my $imageArray = $choiceGroupFactory->getImageArray();
        if ($features->isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL})) {
            my $preResourceImageUtil = ($java::lang::Object::jloaded{'org::allbinary::image::PreResourceImageUtil'} // java::lang::Object::jload('org::allbinary::image::PreResourceImageUtil'))->getInstance();
            my $size = scalar(@{$imageArray});
            for (my $index = 0; $index < $size; $index++) {
                $imageArray->[$index] = $preResourceImageUtil->encapsulate($imageArray->[$index]);
            }
            $choiceGroupFactory->init($imageArray);
        }
}


sub update_j1_1 {
    my ($self, $gl) = @_;
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $choiceGroupFactory = ($java::lang::Object::jloaded{'javax::microedition::lcdui::ChoiceGroupImageFactory'} // java::lang::Object::jload('javax::microedition::lcdui::ChoiceGroupImageFactory'))->getInstance();
        my $imageArray = $choiceGroupFactory->getImageArray();
        if ($features->isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL})) {
            my $preResourceImageUtil = ($java::lang::Object::jloaded{'org::allbinary::image::PreResourceImageUtil'} // java::lang::Object::jload('org::allbinary::image::PreResourceImageUtil'))->getInstance();
            my $size = scalar(@{$imageArray});
            for (my $index = 0; $index < $size; $index++) {
                $preResourceImageUtil->updateGL($gl, $imageArray->[$index]);
            }
        }
        $choiceGroupFactory->init($imageArray);
}
BEGIN { *update_jsig_GL = \&update_j1_1; }


sub update_j1_2 {
    my ($self, $graphics) = @_;
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $choiceGroupFactory = ($java::lang::Object::jloaded{'javax::microedition::lcdui::ChoiceGroupImageFactory'} // java::lang::Object::jload('javax::microedition::lcdui::ChoiceGroupImageFactory'))->getInstance();
        my $imageArray = $choiceGroupFactory->getImageArray();
        if ($features->isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL})) {
            my $preResourceImageUtil = ($java::lang::Object::jloaded{'org::allbinary::image::PreResourceImageUtil'} // java::lang::Object::jload('org::allbinary::image::PreResourceImageUtil'))->getInstance();
            my $size = scalar(@{$imageArray});
            for (my $index = 0; $index < $size; $index++) {
                $preResourceImageUtil->update($graphics, $imageArray->[$index]);
            }
        }
        $choiceGroupFactory->init($imageArray);
}
BEGIN { *update_jsig_Graphics = \&update_j1_2; }

sub update {
    my ($invocant, @arguments) = @_;
    return update_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method update takes " . scalar(@arguments) . " arguments";
}

sub update_j1 {
    my ($invocant, @arguments) = @_;
    return update_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'javax::microedition::khronos::opengles::GL'));
    return update_j1_2($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::khronos::opengles::GL ();
# lazy: use javax::microedition::lcdui::ChoiceGroupImageFactory ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::image::PreResourceImageUtil ();

1;

