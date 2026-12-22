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

package org::allbinary::game::layer::identification::GroupLayerManagerListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::layer::event::LayerManagerEventListener';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::identification::GroupLayerManagerListener'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::identification::GroupLayerManagerListener::SINGLETON;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        ($java::lang::Object::jloaded{'org::allbinary::layer::event::LayerManagerEventHandler'} // java::lang::Object::jload('org::allbinary::layer::event::LayerManagerEventHandler'))->getInstance()->addListener($self);
    return $self;
}


sub clear {
    my ($self) = @_;
    return $self->SUPER::clear(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clear');
        my $groupList = undef;
        my $size = $self->{list}->size();
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $groupList = $self->{list}->{objectArray}->[$index];
            $groupList->clear();
        }
}


sub getGroupSizeFromInterface {
    my ($self, $groupInterfaceCompositeInterface) = @_;
    return $self->SUPER::getGroupSizeFromInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::identification::GroupInterfaceCompositeInterface'))) && __PACKAGE__->can('SUPER::getGroupSizeFromInterface');
        my $groupInterfaceArray = $groupInterfaceCompositeInterface->getGroupInterface();
        return $self->getGroupSize($groupInterfaceArray->[0]);
}


sub getGroupSize {
    my ($self, $groupInterface) = @_;
    return $self->SUPER::getGroupSize(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::identification::Group'))) && __PACKAGE__->can('SUPER::getGroupSize');
        my $id = $groupInterface->getGroupId();
        return $self->getGroupSizeById($id);
}


sub getList {
    my ($self, $groupInterface) = @_;
    return $self->SUPER::getList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::identification::Group'))) && __PACKAGE__->can('SUPER::getList');
        my $id = $groupInterface->getGroupId();
        return $self->getListById($id);
}


sub getListById {
    my ($self, $groupId) = @_;
    return $self->SUPER::getListById(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getListById');
        my $groupList = $self->{list}->{objectArray}->[$groupId];
        return $groupList;
}


sub getGroupSizeById {
    my ($self, $groupId) = @_;
    return $self->SUPER::getGroupSizeById(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getGroupSizeById');
        my $groupList = $self->{list}->{objectArray}->[$groupId];
        my $size = $groupList->size();
        return $size;
}


sub areAllOtherGroupsEmpty {
    my ($self, $groupInterface) = @_;
    return $self->SUPER::areAllOtherGroupsEmpty(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::identification::Group'))) && __PACKAGE__->can('SUPER::areAllOtherGroupsEmpty');
        my $id = $groupInterface->getGroupId();
        my $size = $self->{list}->size();
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            if ($id != $index) {
                my $groupSize = $self->getGroupSizeById($index);
                if ($groupSize != 0) {
                    $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Group Size: ")->appendint($groupSize)), $self, "areAllOtherGroupsEmpty");
                    return 0;
                }
            }
        }
        return 1;
}


sub isIdInList {
    my ($self, $id, $excludeGroupList) = @_;
    return $self->SUPER::isIdInList(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::isIdInList');
        my $size = $excludeGroupList->size();
        my $groupInterfaceArray = undef;
        my $groupInterface = undef;
        my $groupId = 0;
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $groupInterfaceArray = $excludeGroupList->{objectArray}->[$index];
            my $size2 = scalar(@{$groupInterfaceArray});
            for (my $index2 = 0; $index2 < $size2; $index2++) {
                $groupInterface = $groupInterfaceArray->[$index2];
                $groupId = $groupInterface->getGroupId();
                if ($groupId == $id) {
                    return 1;
                }
            }
        }
        return 0;
}


sub areAllOtherGroupsLessThan {
    my ($self, $excludeGroupList, $maxSize) = @_;
    return $self->SUPER::areAllOtherGroupsLessThan(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::areAllOtherGroupsLessThan');
        my $size = $self->{list}->size();
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            if (!($self->isIdInList($index, $excludeGroupList))) {
                my $groupSize = $self->getGroupSizeById($index);
                if ($groupSize >= $maxSize) {
                    return 0;
                }
            }
        }
        return 1;
}


sub init {
    my ($self, $total) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::init');
        while ($self->{list}->size() <= (((($total + 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->{list}->add(($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
        }
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


# throws Exception
sub onCreateLayerManagerEvent {
    my ($self, $layerManagerEvent) = @_;
    return $self->SUPER::onCreateLayerManagerEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::event::LayerManagerEvent'))) && __PACKAGE__->can('SUPER::onCreateLayerManagerEvent');
        my $layerInterface = $layerManagerEvent->getLayerInterface();
        my $groupInterfaceArray = $layerInterface->getGroupInterface();
        my $size = scalar(@{$groupInterfaceArray});
        my $id = 0;
        my $groupList = undef;
        for (my $index = 0; $index < $size; $index++) {
            $id = int($groupInterfaceArray->[$index]->getGroupId());
            $groupList = $self->{list}->{objectArray}->[$id];
            if (!defined($groupList)) {
                $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("id: ")->appendint($id)), $self, "onCreateLayerManagerEvent");
            }
            if (!($groupList->contains($layerInterface))) {
                $groupList->add($layerInterface);
            } else {
            }
        }
}


# throws Exception
sub onDeleteLayerManagerEvent {
    my ($self, $layerManagerEvent) = @_;
    return $self->SUPER::onDeleteLayerManagerEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::event::LayerManagerEvent'))) && __PACKAGE__->can('SUPER::onDeleteLayerManagerEvent');
        my $layerInterface = $layerManagerEvent->getLayerInterface();
        my $groupInterfaceArray = $layerInterface->getGroupInterface();
        my $size = scalar(@{$groupInterfaceArray});
        my $id = 0;
        my $groupList = undef;
        for (my $index = 0; $index < $size; $index++) {
            $id = int($groupInterfaceArray->[$index]->getGroupId());
            $groupList = $self->{list}->{objectArray}->[$id];
            $groupList->remove($layerInterface);
        }
}


sub log {
    my ($self) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::log');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $GROUP = "Group: ";
        my $SPACE = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE};
        my $TOTAL_LABEL = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{TOTAL_LABEL};
        my $size = $self->{list}->size();
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $groupList = $self->{list}->{objectArray}->[$index];
            $stringBuffer->append($GROUP);
            $stringBuffer->appendint($index);
            $stringBuffer->append($SPACE);
            $stringBuffer->append($TOTAL_LABEL);
            $stringBuffer->appendint($groupList->size());
            $stringBuffer->append($SPACE);
        }
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "log");
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::identification::GroupInterfaceCompositeInterface ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::event::LayerManagerEvent ();
# lazy: use org::allbinary::layer::event::LayerManagerEventHandler ();
use org::allbinary::layer::event::LayerManagerEventListener ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

