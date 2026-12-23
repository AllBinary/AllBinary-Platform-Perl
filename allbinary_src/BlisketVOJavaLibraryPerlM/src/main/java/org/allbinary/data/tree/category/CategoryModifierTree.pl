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
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{directory} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::Directory'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::Directory'))->getInstance();
}


sub new {
    my ($class, $categoryFactoryInterface) = @_;
    my $self = $class->SUPER::new($categoryFactoryInterface);
    _init_fields($self);
        # super(...) made $self above
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)");
        }
    return $self;
}


sub insert {
    my ($self, $parentCategoryInterface, $newChildCategoryInterface) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::category::CategoryInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::business::category::CategoryInterface'))) && __PACKAGE__->can('SUPER::insert');
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
                $self->{logUtil}->putF("Inserting", $self, "insert()");
            }
            if (($parentCategoryInterface->isValid() // java::lang::Object::jnpe())) {
                $parentCategoryInterface->addChild($newChildCategoryInterface);
                my $directoryToBeCreatedAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((java::lang::Object::jstring($newChildCategoryInterface->getRootFilePath()) // 'null') . (java::lang::Object::jstring($newChildCategoryInterface->getPath()) // 'null'), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
                $self->{directory}->create($directoryToBeCreatedAbPath);
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
                    $self->{logUtil}->putF("Saving", $self, "insert()");
                }
                $self->save($parentCategoryInterface);
                $self->save($newChildCategoryInterface);
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "Will Not Add Null Category");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "insert", $e);
            }
            } else { die $jexception; }}
}


sub delete {
    my ($self, $parentCategoryInterface, $existingChildCategoryInterface) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::category::CategoryInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::business::category::CategoryInterface'))) && __PACKAGE__->can('SUPER::delete');
        try {
            if (($parentCategoryInterface->isValid() // java::lang::Object::jnpe())) {
                $parentCategoryInterface->addChild($existingChildCategoryInterface);
                my $directoryToBeDeletedAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((java::lang::Object::jstring($existingChildCategoryInterface->getRootFilePath()) // 'null') . (java::lang::Object::jstring($existingChildCategoryInterface->getPath()) // 'null'), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
                $self->delete($existingChildCategoryInterface);
                $parentCategoryInterface->removeChild($existingChildCategoryInterface);
                $self->save($parentCategoryInterface);
                $self->{directory}->remove($directoryToBeDeletedAbPath);
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "Will Not Add Null Category");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, $self->{commonStrings}->{delete}, $e);
            }
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::business::category::CategoryFactoryInterface ();
# lazy: use org::allbinary::business::category::CategoryInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::directory::Directory ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tree::category::CategoryPrivateTree ();
use org::allbinary::data::tree::category::CategoryModifierTreeInterface ();

1;

