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

package org::allbinary::graphics::opengles::OpenGLOptions;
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


sub init {
    my ($self) = @_;
        my $openGLFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance();
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature($openGLFeatureFactory->{OPENGL_OPTIONS})) {
            my $openGLMultipleList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $openGLMultipleList->add($openGLFeatureFactory->{OPENGL});
            ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureChoiceGroups'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups'))->getMultipleInstance()->add("OpenGL (Complete Restart)", $openGLMultipleList);
            my $openGLVersionSelectorMultipleList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $openGLVersionSelectorMultipleList->add($openGLFeatureFactory->{OPENGL_AUTO_SELECT});
            $openGLVersionSelectorMultipleList->add($openGLFeatureFactory->{OPENGL_MINIMUM});
            ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureChoiceGroups'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups'))->getExclusiveInstance()->add("OpenGL Version Selector", $openGLVersionSelectorMultipleList);
            my $openGLImageColorMultipleList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $openGLImageColorMultipleList->add($openGLFeatureFactory->{IMAGE_COLOR_DEPTH_4444});
            $openGLImageColorMultipleList->add($openGLFeatureFactory->{IMAGE_COLOR_DEPTH_8888});
            ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureChoiceGroups'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups'))->getExclusiveInstance()->add("OpenGL Image Color RGBA", $openGLImageColorMultipleList);
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureChoiceGroups ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();

1;

