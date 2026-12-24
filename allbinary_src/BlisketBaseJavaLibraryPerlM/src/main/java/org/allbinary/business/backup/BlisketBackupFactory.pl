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

package org::allbinary::business::backup::BlisketBackupFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::backup::BlisketBackupFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{directory} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::Directory'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::Directory'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::business::backup::BlisketBackupFactory::instance;
}


# throws Exception
sub getFileBasicArrayList {
    my ($self, $pathString) = @_;
        my $path = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($pathString, $self->{stringUtil}->{EMPTY_STRING});
        my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($path);
        return $self->{directory}->search($file, 1);
}


sub backup_j0 {
    my ($self) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "backup()");
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{BACKUP_PATH});
            my $backupPath = java::lang::Object::jstring($stringBuffer);
            my $path = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($backupPath, $self->{stringUtil}->{EMPTY_STRING});
            my $fileBasicArrayList = $self->getFileBasicArrayList($backupPath);
            $self->backup($fileBasicArrayList, ($path->toFileSystemString() // 'null') . "backup.zip");
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "backup()", $e);
            } else { die $jexception; }}
}


sub backupViews {
    my ($self) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "backupViews()");
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{BACKUP_PATH});
            my $backupPath = java::lang::Object::jstring($stringBuffer);
            my $path = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($backupPath, $self->{stringUtil}->{EMPTY_STRING});
            my $fileBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $storeFrontsEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'))->getInstance()->getStoreFrontsEntityInstance();
            my $storeFrontNamesBasicArrayList = $storeFrontsEntity->getStoreFrontNames();
            my $size = $storeFrontNamesBasicArrayList->size();
            my $nextStore = undef;
            my $viewsPath = undef;
            for (my $index = 0; $index < $size; $index++) {
                $nextStore = $storeFrontNamesBasicArrayList->get($index);
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath());
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{VIEWS_PATH});
                $stringBuffer->append($nextStore);
                $viewsPath = java::lang::Object::jstring($stringBuffer);
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append("Backup Store Views: ");
                $stringBuffer->append($nextStore);
                $stringBuffer->append(" from: ");
                $stringBuffer->append($viewsPath);
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($stringBuffer), $self, "backupViews()");
                $fileBasicArrayList->addAllList($self->getFileBasicArrayList($viewsPath));
            }
            $self->backup($fileBasicArrayList, ($path->toFileSystemString() // 'null') . "backupViews.zip");
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "backupViews()", $e);
            } else { die $jexception; }}
}


sub backupResources {
    my ($self) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "backupResources()");
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{BACKUP_PATH});
            my $backupPath = java::lang::Object::jstring($stringBuffer);
            my $path = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($backupPath, $self->{stringUtil}->{EMPTY_STRING});
            my $fileBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $storeFrontsEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'))->getInstance()->getStoreFrontsEntityInstance();
            my $storeFrontNamesBasicArrayList = $storeFrontsEntity->getStoreFrontNames();
            my $size = $storeFrontNamesBasicArrayList->size();
            my $nextStore = undef;
            my $storeFrontInterface = undef;
            my $resourcesPath = undef;
            for (my $index = 0; $index < $size; $index++) {
                $nextStore = $storeFrontNamesBasicArrayList->get($index);
                $storeFrontInterface = $storeFrontsEntity->getStoreFrontInterface($nextStore);
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath());
                $stringBuffer->append($storeFrontInterface->getCurrentHostNamePath());
                $stringBuffer->append($storeFrontInterface->getCategoryPath());
                $resourcesPath = java::lang::Object::jstring($stringBuffer);
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append("Backup Store Resrouces: ");
                $stringBuffer->append($nextStore);
                $stringBuffer->append(" from: ");
                $stringBuffer->append($resourcesPath);
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($stringBuffer), $self, "backupResources()");
                $fileBasicArrayList->addAllList($self->getFileBasicArrayList($resourcesPath));
            }
            $self->backup($fileBasicArrayList, ($path->toFileSystemString() // 'null') . "backupResources.zip");
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "backupResources()", $e);
            } else { die $jexception; }}
}


sub backupJsps {
    my ($self) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "backupJsps()");
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{BACKUP_PATH});
            my $backupPath = java::lang::Object::jstring($stringBuffer);
            my $path = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($backupPath, $self->{stringUtil}->{EMPTY_STRING});
            my $fileBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $storeFrontsEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory'))->getInstance()->getStoreFrontsEntityInstance();
            my $storeFrontNamesBasicArrayList = $storeFrontsEntity->getStoreFrontNames();
            my $size = $storeFrontNamesBasicArrayList->size();
            my $nextStore = undef;
            for (my $index = 0; $index < $size; $index++) {
                $nextStore = $storeFrontNamesBasicArrayList->get($index);
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Backup Store Jsps: " . ($nextStore // 'null'), $self, "backupJsps()");
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath());
                $stringBuffer->append($nextStore);
                $fileBasicArrayList->addAllList($self->getFileBasicArrayList(java::lang::Object::jstring($stringBuffer)));
            }
            $self->backup($fileBasicArrayList, ($path->toFileSystemString() // 'null') . "backupJsps.zip");
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "backupJsps()", $e);
            } else { die $jexception; }}
}


sub backup_j2 {
    my ($self, $fileBasicArrayList, $zipFile) = @_;
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $stringBuffer->append("ZipFile: ");
            $stringBuffer->append($zipFile);
            $stringBuffer->append(" BasicArrayList: ");
            $stringBuffer->appendint($fileBasicArrayList->size());
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Creating Backup Zip File: " . (java::lang::Object::jstring($stringBuffer) // 'null'), $self, "backup()");
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::zip::ZipFileUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::zip::ZipFileUtil'))->getInstance()->create($zipFile, $fileBasicArrayList);
            $self->{logUtil}->putF("Created Backup Zip File", $self, "backup()");
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "backup()", $e);
            } else { die $jexception; }}
}

sub backup {
    my ($invocant, @arguments) = @_;
    return backup_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return backup_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method backup takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntity ();
# lazy: use org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory ();
# lazy: use org::allbinary::globals::PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::directory::Directory ();
# lazy: use org::allbinary::logic::io::file::zip::ZipFileUtil ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

