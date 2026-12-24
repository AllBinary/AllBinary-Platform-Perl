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

package org::allbinary::input::automation::ImageOutputData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SAVE_PATH, 'java::lang::LazyStatic', sub { java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append('java::lang::System'->getProperty("user.dir"))->appendchar(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathData'))->getInstance()->{SEPARATORCHAR})->append("saves")->appendchar(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathData'))->getInstance()->{SEPARATORCHAR})) };


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::io::file::FilePathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use java::lang::System ();

1;

