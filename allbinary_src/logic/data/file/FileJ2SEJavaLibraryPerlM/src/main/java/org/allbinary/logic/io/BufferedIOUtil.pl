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

package org::allbinary::logic::io::BufferedIOUtil;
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
sub copy {
    my ($class, $backupFile, $backupFileBak) = @_;
        my $line = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        my $tmpOut = 'java::io::BufferedWriter'->new('java::io::FileWriter'->new(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFileNativeUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFileNativeUtil'))->get($backupFileBak)));
        my $tmpIn = 'java::io::BufferedReader'->new('java::io::FileReader'->new(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFileNativeUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFileNativeUtil'))->get($backupFile)));
        while ($tmpIn->ready()) {
            $line = $tmpIn->readLine();
            $tmpOut->write($line, 0, length($line));
            $tmpOut->newLine();
        }
        $tmpOut->flush();
}

use java::lang::Object ();
use java::io::BufferedReader ();
# use java::io::BufferedWriter ();
# use java::io::FileReader ();
use java::io::FileWriter ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::AbFileNativeUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

