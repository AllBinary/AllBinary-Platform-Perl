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

package org::allbinary::input::automation::log::FrameLog;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $frameBytes, 'java::lang::LazyStatic', sub { [unpack("C*", ("" . "Frame: "))] };
tie our $info, 'java::lang::LazyStatic', sub { [unpack("C*", ("" . "Info: \n"))] };
tie our $actions, 'java::lang::LazyStatic', sub { [unpack("C*", ("" . "Actions: \n"))] };

sub _init_fields {
    my ($self) = @_;
    $self->{frame} = undef unless exists $self->{frame};
    $self->{infoStringBuffer} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
    $self->{actionsStringBuffer} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
}


sub new {
    my ($class, $frame) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{frame} = $frame;
    return $self;
}


sub addInfo {
    my ($self, $infoString) = @_;
        $self->{infoStringBuffer}->append($infoString);
}


sub addActions {
    my ($self, $vectorOfStrings) = @_;
        my $size = $vectorOfStrings->size();
        for (my $index = 0; $index < $size; $index++) {
            $self->addAction($vectorOfStrings->get($index));
        }
}


sub addAction {
    my ($self, $action) = @_;
        $self->{actionsStringBuffer}->append($action);
        $self->{actionsStringBuffer}->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE});
}


# throws Exception
sub write {
    my ($self) = @_;
        my $filePathStringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $filePathStringBuffer->append(($org::allbinary::input::automation::ImageOutputData::SAVE_PATH // java::lang::Object::jstatic('org::allbinary::input::automation::ImageOutputData', 'SAVE_PATH')));
        $filePathStringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::java::number::LongUtil'} // java::lang::Object::jload('org::allbinary::logic::java::number::LongUtil'))->fillIn(("" . ($self->{frame}))));
        $filePathStringBuffer->append(".txt");
        my $filePath = java::lang::Object::jstring($filePathStringBuffer);
        my $fileOutputStream = 'java::io::FileOutputStream'->new('java::io::File'->new($filePath));
        $fileOutputStream->write($org::allbinary::input::automation::log::FrameLog::frameBytes);
        $fileOutputStream->write([unpack("C*", ("" . ($self->getFrame())))]);
        $fileOutputStream->write("\n");
        $fileOutputStream->write($org::allbinary::input::automation::log::FrameLog::info);
        $fileOutputStream->write([unpack("C*", java::lang::Object::jstring($self->{infoStringBuffer}))]);
        $fileOutputStream->write("\n");
        $fileOutputStream->write($org::allbinary::input::automation::log::FrameLog::actions);
        $fileOutputStream->write([unpack("C*", java::lang::Object::jstring($self->{actionsStringBuffer}))]);
        $fileOutputStream->close();
}


sub getFrame {
    my ($self) = @_;
        return $self->{frame};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::File ();
use java::io::FileOutputStream ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::input::automation::ImageOutputData ();
# lazy: use org::allbinary::logic::java::number::LongUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

