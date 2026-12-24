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

package org::allbinary::logic::io::LineReader;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{fileName} = undef unless exists $self->{fileName};
    $self->{string} = undef unless exists $self->{string};
    $self->{index} = 0;
    $self->{idFile} = undef unless exists $self->{idFile};
    $self->{idData} = undef unless exists $self->{idData};
}


sub new {
    my ($class, $fileName) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        try {
            my $bytes = [(0) x (100000)];
            $self->{fileName} = $fileName;
            $self->{idFile} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileInputStream'))->new($fileName);
            $self->{idFile}->read($bytes);
            $self->{string} = pack("C*", @{$bytes});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("File: " . ($fileName // 'null'), $self, "LineReader", $e);
            {;
            }
            } else { die $jexception; }}
    return $self;
}


sub hasNext {
    my ($self) = @_;
        try {
            my $nextIndex = index($self->{string}, ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE}, $self->{index});
            if ($nextIndex == -1) {
                return 0;
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "hasNext", $e);
            {;
            }
            return 0;
            } else { die $jexception; }}
}


# throws Exception
sub next {
    my ($self) = @_;
        try {
            my $nextIndex = index($self->{string}, ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE}, $self->{index});
            if ($nextIndex == -1) {
                die java::lang::Throwable::jnew('java::lang::Exception', "next() should have been called first");
            }
            my $temp = (($self->{index}) >= 0 && ($nextIndex) <= length($self->{string}) && ($self->{index}) <= ($nextIndex) ? substr($self->{string}, ($self->{index}), ($nextIndex) - ($self->{index})) : java::lang::Object::jsubstring($self->{string}, ($self->{index}), ($nextIndex)));
            $self->{index} = (((($nextIndex + 1) & 4294967295) ^ 2147483648) - 2147483648);
            return $temp;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "next", $e);
            {;
            }
            die $e;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::io::DataInputStream ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::io::AbFileInputStream ();

1;

