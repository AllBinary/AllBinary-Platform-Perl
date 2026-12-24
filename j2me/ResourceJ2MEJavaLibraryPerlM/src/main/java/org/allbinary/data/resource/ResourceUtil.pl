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

#J2ME
package org::allbinary::data::resource::ResourceUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::data::resource::ResourceUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::data::resource::ResourceUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub setLoadingPaths {
    my ($self, $path, $ext) = @_;
        $self->{logUtil}->putF(($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{NOT_IMPLEMENTED}, $self, "setLoadingPaths");
}


# throws Exception
sub getResourceAsStream {
    my ($self, $resource) = @_;
        my $inputStream = java::lang::Object::jclass_resource(ref($resource), $resource);
        if (!defined($inputStream)) {
            $inputStream = $self->getResourceAsStreamAtStart($resource, 2);
            if (!defined($inputStream)) {
                $inputStream = $self->getResourceAsStreamAtStart($resource, 1);
                if (!defined($inputStream)) {
                    my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    my $index = rindex($resource, "/");
                    my $resourcePath = (($index + 1) >= 0 && ($index + 1) <= length($resource) ? substr($resource, ($index + 1)) : java::lang::Object::jsubstring($resource, ($index + 1)));
                    $inputStream = java::lang::Object::jclass_resource(ref($resource), $resourcePath);
                    if (!defined($inputStream)) {
                        $resourcePath = (($index) >= 0 && ($index) <= length($resource) ? substr($resource, ($index)) : java::lang::Object::jsubstring($resource, ($index)));
                        $inputStream = java::lang::Object::jclass_resource(ref($resource), $resourcePath);
                        if (!defined($inputStream)) {
                            my $RES = "res";
                            $resourcePath = java::lang::Object::jstring($stringMaker->append($RES)->append((($index) >= 0 && ($index) <= length($resource) ? substr($resource, ($index)) : java::lang::Object::jsubstring($resource, ($index)))));
                            $inputStream = java::lang::Object::jclass_resource(ref($resource), $resourcePath);
                            if (!defined($inputStream)) {
                                $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                                $resourcePath = java::lang::Object::jstring($stringMaker->append("/")->append($RES)->append((($index) >= 0 && ($index) <= length($resource) ? substr($resource, ($index)) : java::lang::Object::jsubstring($resource, ($index)))));
                                $inputStream = java::lang::Object::jclass_resource(ref($resource), $resourcePath);
                                my $COLON = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON};
                                if (!defined($inputStream)) {
                                    $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                                    $resourcePath = java::lang::Object::jstring($stringMaker->append($RES)->append($COLON)->append((($index) >= 0 && ($index) <= length($resource) ? substr($resource, ($index)) : java::lang::Object::jsubstring($resource, ($index)))));
                                    $inputStream = java::lang::Object::jclass_resource(ref($resource), $resourcePath);
                                    if (!defined($inputStream)) {
                                        $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                                        $resourcePath = java::lang::Object::jstring($stringMaker->append($RES)->append($COLON)->append((($index + 1) >= 0 && ($index + 1) <= length($resource) ? substr($resource, ($index + 1)) : java::lang::Object::jsubstring($resource, ($index + 1)))));
                                        $inputStream = java::lang::Object::jclass_resource(ref($resource), $resourcePath);
                                        if (!defined($inputStream)) {
                                            my $RESOURCE_STRING = "resource";
                                            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                                            $resourcePath = java::lang::Object::jstring($stringMaker->append($RESOURCE_STRING)->append($COLON)->append((($index) >= 0 && ($index) <= length($resource) ? substr($resource, ($index)) : java::lang::Object::jsubstring($resource, ($index)))));
                                            $inputStream = java::lang::Object::jclass_resource(ref($resource), $resourcePath);
                                            if (!defined($inputStream)) {
                                                $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                                                $resourcePath = java::lang::Object::jstring($stringMaker->append($RESOURCE_STRING)->append($COLON)->append((($index + 1) >= 0 && ($index + 1) <= length($resource) ? substr($resource, ($index + 1)) : java::lang::Object::jsubstring($resource, ($index + 1)))));
                                                $inputStream = java::lang::Object::jclass_resource(ref($resource), $resourcePath);
                                                if (!defined($inputStream)) {
                                                    $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                                                    die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring($stringMaker->append("Unable to obtain: ")->append($resource)));
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        return $inputStream;
}


# throws Exception
sub getResourceAsStreamAtStart {
    my ($self, $resource, $startIndex) = @_;
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $index = index($resource, ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON});
        my $resourcePath = (($index + $startIndex) >= 0 && ($index + $startIndex) <= length($resource) ? substr($resource, ($index + $startIndex)) : java::lang::Object::jsubstring($resource, ($index + $startIndex)));
        my $inputStream = java::lang::Object::jclass_resource(ref($resource), $resourcePath);
        if (defined($inputStream)) {
            return $inputStream;
        }
        return $inputStream;
}


sub addResource {
    my ($self, $resource, $value) = @_;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::InputStream ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

