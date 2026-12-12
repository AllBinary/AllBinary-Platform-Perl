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

package org::allbinary::layer::LayerManagerLogging;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::layer::LayerManagerLoggingBase';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::layer::LayerManagerLogging'->new() };
our $removeFailed = 0;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{stringBuilder} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
    $self->{APPEND} = "append";
    $self->{APPEND_} = " append: ";
    $self->{_AT_} = " at: ";
    $self->{ATTEMPT_REMOVE_} = " Remove Attempt: ";
    $self->{REMOVE_} = " Remove: ";
    $self->{REMOVE} = "remove";
    $self->{DID_NOT_REMOVE} = " Did not remove: ";
    $self->{CLEAR} = " Clear List";
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::layer::LayerManagerLogging::instance;
}


# throws Exception
sub append {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::append(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::append');
        $self->{stringBuilder}->delete(0, java::lang::Object::jstring_call($self->{stringBuilder}, 'length'));
        $self->{logUtil}->putF(java::lang::Object::jstring($self->{stringBuilder}->appendint(int(($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->hashCode($self)))->append($self->{APPEND_})->append($layerInterface->getName())), $self, $self->{APPEND});
}


sub appendAt {
    my ($self, $layerInterface, $index) = @_;
    return $self->SUPER::appendAt(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::appendAt');
        $self->{stringBuilder}->delete(0, java::lang::Object::jstring_call($self->{stringBuilder}, 'length'));
        $self->{logUtil}->putF(java::lang::Object::jstring($self->{stringBuilder}->appendint(int(($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->hashCode($self)))->append($self->{APPEND_})->append($layerInterface->getName())->append($self->{_AT_})->appendint($index)), $self, $self->{APPEND});
}


sub remove {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::remove');
        if (!defined($layerInterface)) {
            $self->{stringBuilder}->delete(0, java::lang::Object::jstring_call($self->{stringBuilder}, 'length'));
            $self->{logUtil}->putF(java::lang::Object::jstring($self->{stringBuilder}->appendint(int(($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->hashCode($self)))->append($self->{ATTEMPT_REMOVE_})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($layerInterface))), $self, $self->{REMOVE});
        } else {
            $self->{stringBuilder}->delete(0, java::lang::Object::jstring_call($self->{stringBuilder}, 'length'));
            $self->{logUtil}->putF(java::lang::Object::jstring($self->{stringBuilder}->appendint(int(($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->hashCode($self)))->append($self->{ATTEMPT_REMOVE_})->append($layerInterface->getName())), $self, $self->{REMOVE});
        }
}


sub removeResult {
    my ($self, $layerManager, $layerInterface, $result) = @_;
    return $self->SUPER::removeResult(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::removeResult');
        if (!defined($layerInterface)) {
            $self->{stringBuilder}->delete(0, java::lang::Object::jstring_call($self->{stringBuilder}, 'length'));
            $self->{logUtil}->putF(java::lang::Object::jstring($self->{stringBuilder}->appendint(int(($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->hashCode($self)))->append($self->{REMOVE_})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($layerInterface))), $self, $self->{REMOVE});
        } elsif ($result) {
            if ($org::allbinary::layer::LayerManagerLogging::removeFailed) {
                $self->{stringBuilder}->delete(0, java::lang::Object::jstring_call($self->{stringBuilder}, 'length'));
                $self->{logUtil}->putF(java::lang::Object::jstring($self->{stringBuilder}->appendint(int(($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->hashCode($self)))->append($self->{REMOVE_})->append($layerInterface->getName())), $self, $self->{REMOVE});
            }
        } else {
            $self->{stringBuilder}->delete(0, java::lang::Object::jstring_call($self->{stringBuilder}, 'length'));
            $self->{logUtil}->putF(java::lang::Object::jstring($self->{stringBuilder}->appendint(int(($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->hashCode($self)))->append($self->{DID_NOT_REMOVE})->append($layerInterface->getName())), $self, $self->{REMOVE});
            $org::allbinary::layer::LayerManagerLogging::removeFailed = 1;
        }
}


sub log {
    my ($self, $layerManager) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::log');
        $self->{stringBuilder}->delete(0, java::lang::Object::jstring_call($self->{stringBuilder}, 'length'));
        my $size = $layerManager->getSize();
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        $self->{stringBuilder}->append(sprintf("%x", ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->hashCode($layerManager)))->append($commonSeps->{COLON_SEP});
        $self->{stringBuilder}->appendint($size)->append($commonSeps->{COLON_SEP});
        my $allBinaryLayer = undef;
        for (my $index = 0; $index < $size; $index++) {
            $allBinaryLayer = ($layerManager->getLayerAt($index));
            $self->{stringBuilder}->append($allBinaryLayer->getName())->append($commonSeps->{COMMA});
        }
        $self->{logUtil}->putF(java::lang::Object::jstring($self->{stringBuilder}), $self, $self->{REMOVE});
}


sub clear {
    my ($self) = @_;
    return $self->SUPER::clear(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clear');
        $self->{stringBuilder}->delete(0, java::lang::Object::jstring_call($self->{stringBuilder}, 'length'));
        $self->{logUtil}->putF(java::lang::Object::jstring($self->{stringBuilder}->appendint(int(($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->hashCode($self)))->append($self->{CLEAR})), $self, $self->{CLEAR});
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
use org::allbinary::layer::LayerManagerLoggingBase ();

1;

