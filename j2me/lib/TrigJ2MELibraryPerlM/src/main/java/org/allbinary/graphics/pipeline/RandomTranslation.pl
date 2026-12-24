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

package org::allbinary::graphics::pipeline::RandomTranslation;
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


# throws Exception
sub getInstance {
    my ($class, $vector, $howMuch) = @_;
        my $myRandomFactory = ($java::lang::Object::jloaded{'org::allbinary::game::rand::MyRandomFactory'} // java::lang::Object::jload('org::allbinary::game::rand::MyRandomFactory'))->getInstance();
        my $x = ((((-($myRandomFactory->getNextInt($howMuch))) & 4294967295) ^ 2147483648) - 2147483648);
        my $y = $myRandomFactory->getNextInt($howMuch);
        my $graphicsPipe = ($java::lang::Object::jloaded{'org::allbinary::graphics::pipeline::BasicGraphicsPipeline'} // java::lang::Object::jload('org::allbinary::graphics::pipeline::BasicGraphicsPipeline'))->new($vector);
        $graphicsPipe->createMatrix();
        $graphicsPipe->translate($x, $y);
        return $graphicsPipe->getMatrix();
}

use java::lang::Object ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::graphics::pipeline::BasicGraphicsPipeline ();

1;

