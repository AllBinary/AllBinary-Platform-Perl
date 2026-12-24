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

package org::allbinary::logic::io::SmallInsert;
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


sub atBeginning {
    my ($self, $text) = @_;
        try {
            my $idFile = 'java::io::FileOutputStream'->new($self->{fileName});
            my $idOutData = 'java::io::DataOutputStream'->new($idFile);
            $idOutData->writeBytes(($text // 'null') . ($self->{string} // 'null'));
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{IDLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "insertAtBeginning", $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub after {
    my ($self, $text, $after) = @_;
        try {
            my $index = index($self->{string}, $after);
            if ($index < 0) {
                print("No such start: " . ($after // 'null') . " in: " . ($self->{string} // 'null'), "\n");
                return 0;
            }
            $index = (((($index + length($after)) & 4294967295) ^ 2147483648) - 2147483648);
            my $start = (($index) <= length($self->{string}) && ($index) >= 0 ? substr($self->{string}, 0, ($index)) : java::lang::Object::jsubstring($self->{string}, 0, ($index)));
            my $end = (($index + 1) >= 0 && (length($self->{string})) <= length($self->{string}) && ($index + 1) <= (length($self->{string})) ? substr($self->{string}, ($index + 1), (length($self->{string})) - ($index + 1)) : java::lang::Object::jsubstring($self->{string}, ($index + 1), (length($self->{string}))));
            my $idFile = 'java::io::FileOutputStream'->new($self->{fileName});
            my $idOutData = 'java::io::DataOutputStream'->new($idFile);
            $idOutData->writeBytes(($start // 'null') . ($text // 'null') . ($end // 'null'));
            $idOutData->close();
            $idFile->close();
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{IDLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "after", $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub atEnd {
    my ($self, $text) = @_;
        try {
            my $idFile = 'java::io::FileOutputStream'->new($self->{fileName});
            my $idOutData = 'java::io::DataOutputStream'->new($idFile);
            $idOutData->writeBytes(($self->{string} // 'null') . ($text // 'null'));
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{IDLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "insertAtEnd", $e);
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
use java::lang::System ();

1;

