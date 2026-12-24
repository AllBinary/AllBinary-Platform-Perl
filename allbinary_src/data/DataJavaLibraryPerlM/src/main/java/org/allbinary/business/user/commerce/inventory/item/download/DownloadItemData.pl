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

package org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $NAME = "DOWNLOADITEM_NAME";
our $ID = "DOWNLOADITEM_ID";
our $SYSTEM = "DOWNLOADITEM_SYSTEM";
our $PLATFORM = "DOWNLOADITEM_PLATFORM";
our $SPECIAL_NAME = "DOWNLOADITEM_SPECIAL_NAME";
our $VERSION = "DOWNLOADITEM_VERSION";
our $CHANGES = "DOWNLOADITEM_CHANGES";
our $LICENSE_FILE = "DOWNLOADITEM_LICENSE_FILE";
our $FILE = "DOWNLOADITEM_FILE";
our $EXTRA_FILES = "DOWNLOADITEM_EXTRA_FILES";
our $SIZE = "DOWNLOADITEM_SIZE";
our $VALID_TIME = "DOWNLOADITEM_VALID_TIME";
our $VALID_TIME_YEARS = "DOWNLOADITEM_VALID_TIME_YEAR";
our $VALID_TIME_MONTHS = "DOWNLOADITEM_VALID_TIME_MONTH";
our $VALID_TIME_DAYS = "DOWNLOADITEM_VALID_TIME_DAY";
our $VALID_TIME_HOURS = "DOWNLOADITEM_VALID_TIME_HOUR";
our $VALID_TIME_MINUTES = "DOWNLOADITEM_VALID_TIME_MINUTES";
our $VALID_TIME_SECONDS = "DOWNLOADITEM_VALID_TIME_SECONDS";
our $RETRIES = "DOWNLOADITEM_RETRIES";

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}

use java::lang::Object ();

1;

