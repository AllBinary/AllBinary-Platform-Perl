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

package org::allbinary::logic::io::file::filter::BasicFileFilterUtil;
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
    my ($class, $extension) = @_;
        my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $vector->add($extension);
        my $includeFileExtensionsBooleanFileVisitor = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor'} // java::lang::Object::jload('org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor'))->new($vector);
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::filter::VisitorFileFilter'} // java::lang::Object::jload('org::allbinary::logic::io::file::filter::VisitorFileFilter'))->new($includeFileExtensionsBooleanFileVisitor);
}

use java::lang::Object ();
# use java::io::FileFilter ();
# lazy: use org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::io::file::filter::VisitorFileFilter ();

1;

