use Test::More;

use strict;
use warnings;
use FindBin;
use lib "$FindBin::Bin/lib";

use File::Temp ();

use SPVM 'TestCase::UV';

use SPVM 'UV';
use SPVM::UV;

ok(SPVM::TestCase::UV->signal);

my $api = SPVM::api();

$api->enable_record_object;

my $start_memory_blocks_count = $api->get_memory_blocks_count;

ok(SPVM::TestCase::UV->signal);

$api->destroy_runtime_permanent_vars;

my $end_memory_blocks_count = $api->get_memory_blocks_count;
is($end_memory_blocks_count, $start_memory_blocks_count);

warn $api->dump_recorded_objects;

done_testing;
