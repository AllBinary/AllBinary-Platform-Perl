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

package views::admin::inventory::download::DownloadableInventoryItemView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::business::context::modules::storefront::HttpStoreComponentView','org::allbinary::logic::communication::http::request::RequestMapInterface';

our $TYPE_ID = 11;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{basicItemData} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance();
    $self->{request} = undef unless exists $self->{request};
    $self->{id} = undef unless exists $self->{id};
    $self->{itemInterface} = undef unless exists $self->{itemInterface};
    $self->{downloadableItem} = undef unless exists $self->{downloadableItem};
    $self->{requestHashMap} = undef unless exists $self->{requestHashMap};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of DownloadableInventoryItemView takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{request} = $self->getPageContext()->getRequest();
        $self->getFormData();
    return $self;
}


sub _new2 {
    my ($class, $transformInfoInterface, $empty) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{request} = $self->getPageContext()->getRequest();
    return $self;
}


sub getTypeId {
    my ($self) = @_;
    return $self->SUPER::getTypeId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTypeId');
        return (((($views::admin::inventory::download::DownloadableInventoryItemView::TYPE_ID) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub getFormData {
    my ($self) = @_;
    return $self->SUPER::getFormData(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFormData');
        $self->setRequestHashMap(($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::MultipartRequestParams'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::MultipartRequestParams'))->new($self->{request})->toHashMap());
        $self->{id} = $self->getRequestHashMap()->get($self->{basicItemData}->{ID});
}


sub addDomNodeInterfaces {
    my ($self) = @_;
    return $self->SUPER::addDomNodeInterfaces(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addDomNodeInterfaces');
        my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        if (defined($self->{downloadableItem})) {
            $vector->add(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemView'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemView'))->new($self->{downloadableItem}));
        }
        $self->addDomNodeInterface(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemView'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemView'))->new($self->{itemInterface}, $vector));
}


# throws Exception
sub view {
    my ($self) = @_;
    return $self->SUPER::view(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::view');
        try {
            $self->addDomNodeInterfaces();
            return $self->SUPER::view();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "view()", $e);
            }
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub processFile {
    my ($self, $fileItem) = @_;
    return $self->SUPER::processFile(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::apache::commons::fileupload::FileItem'))) && __PACKAGE__->can('SUPER::processFile');
        my $fileName = $fileItem->getName();
        my $fullPath = $self->getItemFilePath();
        my $itemResourceFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($fullPath);
        $itemResourceFile->mkdir();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($fullPath);
        $stringBuffer->append($fileName);
        $self->{logUtil}->putF("FileName: " . ($fileName // 'null'), $self, "processFile()");
        my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile(java::lang::Object::jstring($stringBuffer));
        $self->{logUtil}->putF($file->getPath(), $self, "processFiles()");
        $file->createNewFile();
        my $byteArray = $fileItem->get();
        ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileUtil'))->getInstance()->write('java::io::ByteArrayInputStream'->new($byteArray), $file);
}


# throws Exception
sub unzip {
    my ($self, $fileItem) = @_;
    return $self->SUPER::unzip(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::apache::commons::fileupload::FileItem'))) && __PACKAGE__->can('SUPER::unzip');
        my $fileName = $fileItem->getName();
        my $fullPath = $self->getItemFilePath();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($fullPath);
        $stringBuffer->append($fileName);
        $self->{logUtil}->putF("FileName: " . ($fileName // 'null'), $self, "unzip()");
        my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile(java::lang::Object::jstring($stringBuffer));
        $self->{logUtil}->putF($file->getPath(), $self, "unzip()");
        ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::zip::ZipFileUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::zip::ZipFileUtil'))->getInstance()->unzip($fullPath, $file, $fileName);
}


sub getItemFilePath {
    my ($self) = @_;
    return $self->SUPER::getItemFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getItemFilePath');
        my $storeFrontInterface = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($self->getWeblisketSession()->getStoreName());
        my $filePathData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathData'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath());
        $stringBuffer->append($storeFrontInterface->getCurrentHostNamePath());
        $stringBuffer->append($self->{itemInterface}->getCategory());
        $stringBuffer->appendchar($filePathData->{SEPARATORCHAR});
        $stringBuffer->append($self->{itemInterface}->getId());
        $stringBuffer->appendchar($filePathData->{SEPARATORCHAR});
        $stringBuffer->append($self->{downloadableItem}->getId());
        $stringBuffer->appendchar($filePathData->{SEPARATORCHAR});
        return java::lang::Object::jstring($stringBuffer);
}


sub setRequestHashMap {
    my ($self, $requestHashMap) = @_;
    return $self->SUPER::setRequestHashMap(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRequestHashMap');
        $self->{requestHashMap} = $requestHashMap;
}


sub getRequestHashMap {
    my ($self) = @_;
    return $self->SUPER::getRequestHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRequestHashMap');
        return $self->{requestHashMap};
}


sub getDownloadableItem {
    my ($self) = @_;
    return $self->SUPER::getDownloadableItem(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDownloadableItem');
        return $self->{downloadableItem};
}

use java::lang::Object ();
use java::io::ByteArrayInputStream ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemView ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::ItemInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemView ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::http::request::MultipartRequestParams ();
use org::allbinary::logic::communication::http::request::RequestMapInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::FilePathData ();
# lazy: use org::allbinary::logic::io::file::FileUtil ();
# lazy: use org::allbinary::logic::io::file::zip::ZipFileUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::apache::commons::fileupload::FileItem ();
use views::business::context::modules::storefront::HttpStoreComponentView ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

