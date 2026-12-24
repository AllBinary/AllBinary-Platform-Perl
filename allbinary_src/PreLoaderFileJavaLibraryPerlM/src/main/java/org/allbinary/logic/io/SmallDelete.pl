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

package org::allbinary::logic::io::SmallDelete;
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
}


sub new {
    my ($class, $fileName) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{fileName} = $fileName;
        $self->{string} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFileSystem'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFileSystem'))->getInstance()->readAsString($fileName);
    return $self;
}


sub deleteAtStart {
    my ($self, $start, $end) = @_;
        try {
            my $beginIndex = 0;
            my $endIndex = 0;
            $beginIndex = index($self->{string}, $start);
            $endIndex = index($self->{string}, $end);
            if ($endIndex > $beginIndex && $beginIndex >= 0 && $endIndex >= 0 && $beginIndex < 10 && $endIndex < 525) {
                my $text = (($endIndex) >= 0 && (length($self->{string})) <= length($self->{string}) && ($endIndex) <= (length($self->{string})) ? substr($self->{string}, ($endIndex), (length($self->{string})) - ($endIndex)) : java::lang::Object::jsubstring($self->{string}, ($endIndex), (length($self->{string}))));
                my $idFile = 'java::io::FileOutputStream'->new($self->{fileName});
                my $idOutData = 'java::io::DataOutputStream'->new($idFile);
                $idOutData->writeBytes($text);
                return 1;
            }
            return 0;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{IDLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "deleteAtStart", $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub deleteBetween {
    my ($self, $start, $end, $newText) = @_;
        try {
            my $beginIndex = 0;
            my $endIndex = 0;
            $beginIndex = index($self->{string}, $start);
            $endIndex = index($self->{string}, $end);
            if ($endIndex > $beginIndex && $beginIndex >= 0 && $endIndex >= 0 && $beginIndex < 50 && $endIndex < 425) {
                my $newStart = (($beginIndex) <= length($self->{string}) && ($beginIndex) >= 0 ? substr($self->{string}, 0, ($beginIndex)) : java::lang::Object::jsubstring($self->{string}, 0, ($beginIndex)));
                my $text = (($endIndex + length($end)) >= 0 && (length($self->{string})) <= length($self->{string}) && ($endIndex + length($end)) <= (length($self->{string})) ? substr($self->{string}, ($endIndex + length($end)), (length($self->{string})) - ($endIndex + length($end))) : java::lang::Object::jsubstring($self->{string}, ($endIndex + length($end)), (length($self->{string}))));
                my $idFile = 'java::io::FileOutputStream'->new($self->{fileName});
                my $idOutData = 'java::io::DataOutputStream'->new($idFile);
                $idOutData->writeBytes(($newStart // 'null') . ($newText // 'null') . ($text // 'null'));
                return 1;
            }
            return 0;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{IDLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "deleteAtStart", $e);
            }
            return 0;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::io::DataOutputStream ();
use java::io::FileOutputStream ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::AbFileSystem ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

