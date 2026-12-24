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

package org::allbinary::input::automation::module::game::GraphicsAnalysisUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $MAX = 122;


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getNominator {
    my ($class, $bufferedImage, $min_x, $max_x, $y) = @_;
        for (my $index = int($max_x // java::lang::Object::jnpe()); $index > int($min_x // java::lang::Object::jnpe()); $index = (((($index - (1)) & 4294967295) ^ 2147483648) - 2147483648)) {
            my $colorInteger = ("" . ($bufferedImage->getRGB($index, int($y // java::lang::Object::jnpe()))));
            my $automaticCacheInterface = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::ColorCacheFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::ColorCacheFactory'))->getInstance();
            my $colorCacheable = $automaticCacheInterface->get($colorInteger);
            my $color = $colorCacheable->getColor();
            if ($color->getRed() < $org::allbinary::input::automation::module::game::GraphicsAnalysisUtil::MAX && $color->getGreen() < $org::allbinary::input::automation::module::game::GraphicsAnalysisUtil::MAX && $color->getBlue() < $org::allbinary::input::automation::module::game::GraphicsAnalysisUtil::MAX) {
            } else {
                return (((($index - int($min_x // java::lang::Object::jnpe())) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
        return 0.0;
}

use java::lang::Object ();
# use java::awt::Color ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::graphics::color::ColorCacheFactory ();
# lazy: use org::allbinary::graphics::color::ColorCacheable ();
# lazy: use org::allbinary::logic::util::cache::AutomaticCacheInterface ();

1;

