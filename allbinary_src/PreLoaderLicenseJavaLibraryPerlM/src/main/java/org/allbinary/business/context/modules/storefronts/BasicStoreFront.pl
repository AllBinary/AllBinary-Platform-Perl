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

package org::allbinary::business::context::modules::storefronts::BasicStoreFront;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::context::modules::storefronts::BasicStoreFrontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{userName} = undef unless exists $self->{userName};
    $self->{basketName} = undef unless exists $self->{basketName};
    $self->{homeHostName} = undef unless exists $self->{homeHostName};
    $self->{homeHostNamePath} = undef unless exists $self->{homeHostNamePath};
    $self->{hostName} = undef unless exists $self->{hostName};
    $self->{hostNamePath} = undef unless exists $self->{hostNamePath};
    $self->{testHomeHostName} = undef unless exists $self->{testHomeHostName};
    $self->{testHomeHostNamePath} = undef unless exists $self->{testHomeHostNamePath};
    $self->{testHostName} = undef unless exists $self->{testHostName};
    $self->{testHostNamePath} = undef unless exists $self->{testHostNamePath};
    $self->{imagePath} = undef unless exists $self->{imagePath};
    $self->{staticPath} = undef unless exists $self->{staticPath};
    $self->{categoryPath} = undef unless exists $self->{categoryPath};
    $self->{inventoryControl} = undef unless exists $self->{inventoryControl};
    $self->{subStores} = undef unless exists $self->{subStores};
    $self->{tagLocation} = undef unless exists $self->{tagLocation};
    $self->{packageLocation} = undef unless exists $self->{packageLocation};
    $self->{ftp} = undef unless exists $self->{ftp};
    $self->{ftpPath} = undef unless exists $self->{ftpPath};
    $self->{ftpUserName} = undef unless exists $self->{ftpUserName};
    $self->{ftpPassword} = undef unless exists $self->{ftpPassword};
    $self->{testFtp} = undef unless exists $self->{testFtp};
    $self->{testFtpPath} = undef unless exists $self->{testFtpPath};
    $self->{testFtpUserName} = undef unless exists $self->{testFtpUserName};
    $self->{testFtpPassword} = undef unless exists $self->{testFtpPassword};
    $self->{timeCreated} = undef unless exists $self->{timeCreated};
    $self->{lastModified} = undef unless exists $self->{lastModified};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of BasicStoreFront takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub _new1 {
    my ($class, $storeHashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $storeFrontData = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance();
        $self->{name} = $storeHashMap->get($storeFrontData->{NAME});
        $self->{userName} = $storeHashMap->get(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')));
        $self->{basketName} = $storeHashMap->get($storeFrontData->{NAME});
        $self->{homeHostName} = $storeHashMap->get($storeFrontData->{HOMEHOSTNAME});
        $self->{homeHostNamePath} = $storeHashMap->get($storeFrontData->{HOMEHOSTNAMEPATH});
        $self->{hostName} = $storeHashMap->get($storeFrontData->{HOSTNAME});
        $self->{hostNamePath} = $storeHashMap->get($storeFrontData->{HOSTNAMEPATH});
        $self->{testHomeHostName} = $storeHashMap->get($storeFrontData->{TESTHOMEHOSTNAME});
        $self->{testHomeHostNamePath} = $storeHashMap->get($storeFrontData->{TESTHOMEHOSTNAMEPATH});
        $self->{testHostName} = $storeHashMap->get($storeFrontData->{TESTHOSTNAME});
        $self->{testHostNamePath} = $storeHashMap->get($storeFrontData->{TESTHOSTNAMEPATH});
        $self->{imagePath} = $storeHashMap->get($storeFrontData->{IMAGEPATH});
        $self->{staticPath} = $storeHashMap->get($storeFrontData->{STATICPATH});
        $self->{categoryPath} = $storeHashMap->get($storeFrontData->{CATEGORYPATH});
        $self->{inventoryControl} = $storeHashMap->get($storeFrontData->{INVENTORYCONTROL});
        $self->{subStores} = $storeHashMap->get($storeFrontData->{SUBSTORES});
        $self->{tagLocation} = $storeHashMap->get($storeFrontData->{TAGLOCATION});
        $self->{packageLocation} = $storeHashMap->get($storeFrontData->{PACKAGELOCATION});
        $self->{ftp} = $storeHashMap->get($storeFrontData->{FTP});
        $self->{ftpPath} = $storeHashMap->get($storeFrontData->{FTPPATH});
        $self->{ftpUserName} = $storeHashMap->get($storeFrontData->{FTPUSERNAME});
        $self->{ftpPassword} = $storeHashMap->get($storeFrontData->{FTPPASSWORD});
        $self->{testFtp} = $storeHashMap->get($storeFrontData->{TESTFTP});
        $self->{testFtpPath} = $storeHashMap->get($storeFrontData->{TESTFTPPATH});
        $self->{testFtpUserName} = $storeHashMap->get($storeFrontData->{TESTFTPUSERNAME});
        $self->{testFtpPassword} = $storeHashMap->get($storeFrontData->{TESTFTPPASSWORD});
        $self->{timeCreated} = $storeHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED});
        $self->{lastModified} = $storeHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED});
    return $self;
}


sub getTestHtmlPath {
    my ($self) = @_;
        return (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getTestHtmlPath() // 'null') . ($self->getCurrentHostNamePath() // 'null');
}


sub getCurrentHostName {
    my ($self) = @_;
        my $location = undef;
        if (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->isTestingMode()) {
            $location = $self->getTestHostName();
        } else {
            $location = $self->getHostName();
        }
        return $location;
}


sub getCurrentHostNamePath {
    my ($self) = @_;
        my $location = undef;
        if (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->isTestingMode()) {
            $location = $self->getTestHostNamePath();
        } else {
            $location = $self->getHostNamePath();
        }
        return $location;
}


sub getCurrentHomeHostName {
    my ($self) = @_;
        my $location = undef;
        if (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->isTestingMode()) {
            $location = $self->getTestHomeHostName();
        } else {
            $location = $self->getHomeHostName();
        }
        return $location;
}


sub getCurrentHomeHostNamePath {
    my ($self) = @_;
        my $location = undef;
        if (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->isTestingMode()) {
            $location = $self->getTestHomeHostNamePath();
        } else {
            $location = $self->getHomeHostNamePath();
        }
        return $location;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub getUserName {
    my ($self) = @_;
        return $self->{userName};
}


sub getBasketName {
    my ($self) = @_;
        return $self->{basketName};
}


sub getHomeHostName {
    my ($self) = @_;
        return $self->{homeHostName};
}


sub getHomeHostNamePath {
    my ($self) = @_;
        return $self->{homeHostNamePath};
}


sub getHostName {
    my ($self) = @_;
        return $self->{hostName};
}


sub getHostNamePath {
    my ($self) = @_;
        return $self->{hostNamePath};
}


sub getTestHomeHostName {
    my ($self) = @_;
        return $self->{testHomeHostName};
}


sub getTestHomeHostNamePath {
    my ($self) = @_;
        return $self->{testHomeHostNamePath};
}


sub getTestHostName {
    my ($self) = @_;
        return $self->{testHostName};
}


sub getTestHostNamePath {
    my ($self) = @_;
        return $self->{testHostNamePath};
}


sub getStaticPath {
    my ($self) = @_;
        return $self->{staticPath};
}


sub getCategoryPath {
    my ($self) = @_;
        return $self->{categoryPath};
}


sub getInventoryControl {
    my ($self) = @_;
        return $self->{inventoryControl};
}


# throws Exception
sub getSubStores {
    my ($self) = @_;
        try {
            my $tokenizer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::tokens::Tokenizer'} // java::lang::Object::jload('org::allbinary::logic::string::tokens::Tokenizer'))->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SEMICOLON});
            my $subStoreVector = $tokenizer->getTokensFromString(do { my $jc = $self->{subStores}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
            return $subStoreVector;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}


sub getTagLocation {
    my ($self) = @_;
        return $self->{tagLocation};
}


sub getPackageLocation {
    my ($self) = @_;
        return $self->{packageLocation};
}


sub getFtp {
    my ($self) = @_;
        return $self->{ftp};
}


sub getFtpUserName {
    my ($self) = @_;
        return $self->{ftpUserName};
}


sub getFtpPassword {
    my ($self) = @_;
        return $self->{ftpPassword};
}


sub getTestFtp {
    my ($self) = @_;
        return $self->{testFtp};
}


sub getTestFtpUserName {
    my ($self) = @_;
        return $self->{testFtpUserName};
}


sub getTestFtpPassword {
    my ($self) = @_;
        return $self->{testFtpPassword};
}


sub getFtpPath {
    my ($self) = @_;
        return $self->{ftpPath};
}


sub getTestFtpPath {
    my ($self) = @_;
        return $self->{testFtpPath};
}


sub getTimeCreated {
    my ($self) = @_;
        return $self->{timeCreated};
}


sub getLastModified {
    my ($self) = @_;
        return $self->{lastModified};
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::entry::EntryData ();
use org::allbinary::business::user::UserData ();
# lazy: use org::allbinary::logic::string::tokens::Tokenizer ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
use org::allbinary::business::context::modules::storefronts::BasicStoreFrontInterface ();

1;

