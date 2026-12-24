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

package org::allbinary::logic::communication::log::TestRemoteLogUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $PATH = "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\";


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        ($java::lang::Object::jloaded{'org::allbinary::globals::Globals'} // java::lang::Object::jload('org::allbinary::globals::Globals'))->getInstance()->init(ref($self)->getClassLoader(), $org::allbinary::logic::communication::log::TestRemoteLogUtil::PATH);
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $logUtil->put($commonStrings->{EXCEPTION}, "Test", "TestClass", java::lang::Throwable::jnew('java::lang::Exception', "Pretend Exception"));
    return $self;
}


# throws Exception
sub main {
    my ($class, $args) = @_;
        'org::allbinary::logic::communication::log::TestRemoteLogUtil'->new();
}

use java::lang::Object ();
# lazy: use org::allbinary::globals::Globals ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();

1;

