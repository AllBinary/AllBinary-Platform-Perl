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

package org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder;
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


sub getInstance {
    my ($class) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::data::tables::transform::info::TransformInfoEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::transform::info::TransformInfoEntityFactory'))->getInstance(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreFactory'))->getInstance());
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreFactory ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory ();
# lazy: use org::allbinary::data::tables::transform::info::TransformInfoEntityFactory ();

1;

