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

package org::allbinary::data::tree::category::CategoryModifierTree;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tree::category::CategoryPrivateTree','org::allbinary::data::tree::category::CategoryModifierTreeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{commonStrings} = 'org::allbinary::string::CommonStrings'->getInstance();
    $self->{directory} = 'org::allbinary::logic::io::file::directory::Directory'->getInstance();
}


sub new {
    my ($class, $categoryFactoryInterface) = @_;
    my $self = $class->SUPER::new($categoryFactoryInterface);
    _init_fields($self);
        # super(...) made $self above
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{CATEGORY})) {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)");
        }
    return $self;
}


sub insert {
    my ($self, $parentCategoryInterface, $newChildCategoryInterface) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::category::CategoryInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::business::category::CategoryInterface'))) && __PACKAGE__->can('SUPER::insert');
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{CATEGORY})) {
                $self->{logUtil}->putF("Inserting", $self, "insert()");
            }
            if ($parentCategoryInterface->isValid()) {
                $parentCategoryInterface->addChild($newChildCategoryInterface);
                my $directoryToBeCreatedAbPath = 'org::allbinary::logic::io::path::AbPath'->new(java::lang::Object::jstring($newChildCategoryInterface->getRootFilePath()) . java::lang::Object::jstring($newChildCategoryInterface->getPath()), 'org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING});
                $self->{directory}->create($directoryToBeCreatedAbPath);
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{CATEGORY})) {
                    $self->{logUtil}->putF("Saving", $self, "insert()");
                }
                $self->save($parentCategoryInterface);
                $self->save($newChildCategoryInterface);
            } else {
                die ("Will Not Add Null Category");
            }
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "insert", $e);
            }
        }
}


sub delete {
    my ($self, $parentCategoryInterface, $existingChildCategoryInterface) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::category::CategoryInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::business::category::CategoryInterface'))) && __PACKAGE__->can('SUPER::delete');
        try {
            if ($parentCategoryInterface->isValid()) {
                $parentCategoryInterface->addChild($existingChildCategoryInterface);
                my $directoryToBeDeletedAbPath = 'org::allbinary::logic::io::path::AbPath'->new(java::lang::Object::jstring($existingChildCategoryInterface->getRootFilePath()) . java::lang::Object::jstring($existingChildCategoryInterface->getPath()), 'org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING});
                $self->delete($existingChildCategoryInterface);
                $parentCategoryInterface->removeChild($existingChildCategoryInterface);
                $self->save($parentCategoryInterface);
                $self->{directory}->remove($directoryToBeDeletedAbPath);
            } else {
                die ("Will Not Add Null Category");
            }
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, $self->{commonStrings}->{delete}, $e);
            }
        }
}

use java::lang::Object ();
use org::allbinary::business::category::CategoryFactoryInterface ();
use org::allbinary::business::category::CategoryInterface ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::io::file::directory::Directory ();
use org::allbinary::logic::io::path::AbPath ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tree::category::CategoryPrivateTree ();
use org::allbinary::data::tree::category::CategoryModifierTreeInterface ();

1;

