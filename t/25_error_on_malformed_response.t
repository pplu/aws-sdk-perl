#!/usr/bin/env perl

use strict;
use warnings;

use lib 't/lib';

use Test::More;
use Test::Exception;
use Paws;
use Paws::JsonParamsService;
use TestGivenResponse;
use Data::Dumper;

my $aws = Paws->new(config => {
  credentials => 'Test::CustomCredentials',
  caller => 'TestGivenResponse',
  region => 'fake_region',
});

foreach my $status (503, 400) {
  my $s = $aws->service('JsonParamsService');

  throws_ok(
    sub { 
      $s->Method3(response => q'', status => $status); 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method3(response => q'{}', status => $status); 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method3(response => 'notajsonstring', status => $status); 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method3(response => '[UNDEF]', status => $status); 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method3(response => '{"__type":"SerializationException"}', status => $status); 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'SerializationException', 'Exception of type SerializationException');
  cmp_ok($@->message, 'eq', 'SerializationException', 'Message is not in the json, so the code gets used');

  throws_ok(
    sub { 
      $s->Method1(response => q'', status => $status); 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method1(response => q'{}', status => $status); 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');

  throws_ok(
    sub { 
      $s->Method1(response => 'notajsonstring', status => $status); 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method1(response => '[UNDEF]', status => $status); 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method1(response => '{"__type":"SerializationException"}', status => $status); 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'SerializationException', 'Exception of type SerializationException');
  cmp_ok($@->message, 'eq', 'SerializationException', 'Message is not in the json, so the code gets used');
}

foreach my $status (503, 400) {
  my $s = $aws->service('QueryParamsService');

  throws_ok(
    sub { 
      $s->Method3(response => q'', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method3(response => '[UNDEF]', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method3(response => 'notanxmlstring', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method1(response => q'', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method1(response => 'UNDEF', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method1(response => 'notanxmlstring', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
}

foreach my $status (503, 400) {
  my $s = $aws->service('RestJsonParamsService');

  throws_ok(
    sub { 
      $s->Method3(response => q'', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method3(response => q'{}', status => $status); 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method3(response => '[UNDEF]', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method3(response => 'notajsonstring', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');

  throws_ok(
    sub { 
      $s->Method1(response => q'', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method1(response => q'{}', status => $status); 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method1(response => '[UNDEF]', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method1(response => 'notajsonstring', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
}


foreach my $status (200) {
  my $s = $aws->service('JsonParamsService');

  lives_ok(
    sub { 
      $s->Method3(response => q'', status => $status); 
    },
  );
  lives_ok(
    sub { 
      $s->Method3(response => 'notajsonstring', status => $status); 
    },
    "A method that doesn't parse the body accepts a response with garbage in it",
  );
  lives_ok(
    sub { 
      $s->Method3(response => '[UNDEF]', status => $status); 
    },
  );
  lives_ok(
    sub { 
      $s->Method1(response => q'', status => $status); 
    },
  );
  throws_ok(
    sub { 
      $s->Method1(response => 'notajsonstring', status => $status); 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  lives_ok(
    sub { 
      $s->Method1(response => '[UNDEF]', status => $status); 
    },
  );
}

foreach my $status (200) {
  my $s = $aws->service('QueryParamsService');

  lives_ok(
    sub { 
      $s->Method3(response => q'', status => $status) 
    },
  );
  lives_ok(
    sub { 
      $s->Method3(response => '[UNDEF]', status => $status) 
    },
  );
  throws_ok(
    sub { 
      $s->Method3(response => 'notanxmlstring', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');

  lives_ok(
    sub { 
      $s->Method1(response => q'', status => $status) 
    },
  );
  lives_ok(
    sub { 
      $s->Method1(response => '[UNDEF]', status => $status) 
    },
  );
  throws_ok(
    sub { 
      $s->Method1(response => 'notanxmlstring', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
}

foreach my $status (200) {
  my $s = $aws->service('RestJsonParamsService');

  lives_ok(
    sub { 
      $s->Method3(response => q'', status => $status) 
    },
  );
  lives_ok(
    sub { 
      $s->Method3(response => '[UNDEF]', status => $status) 
    },
  );
  dies_ok(
    sub { 
      $s->Method1(response => q'', status => $status) 
    },
    'Paws::Exception'
      );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  dies_ok(
    sub { 
      $s->Method1(response => '[UNDEF]', status => $status) 
    },
    'Paws::Exception'
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
  throws_ok(
    sub { 
      $s->Method1(response => 'notajsonstring', status => $status) 
    },
    "Paws::Exception",
  );
  cmp_ok($@->code, 'eq', 'InvalidContent', 'Exception of type InvalidContent');
}

foreach my $status (204) {
  my $s = $aws->service('JsonParamsService');

  lives_ok(
    sub { 
      $s->Method1(response => q'', status => $status); 
      },
      '204 (no content) response parsed correctly',
  );
}

foreach my $status (503, 400) {
  # Non-JSON body on a JSON service: Paws can't parse it, raises InvalidContent.
  # The original body should be preserved on the exception.
  foreach my $svc_name (qw/JsonParamsService RestJsonParamsService/) {
    my $s = $aws->service($svc_name);
    throws_ok(
      sub { $s->Method3(response => 'notajsonstring', status => $status); },
      "Paws::Exception",
    );
    ok($@->has_body, "$svc_name: exception has body when parser fails ($status)");
    cmp_ok($@->body, 'eq', 'notajsonstring',
      "$svc_name: body preserves raw response on parser failure ($status)");
  }

  # Empty body on a JSON service: also InvalidContent, body should be empty
  # string (not undef) so callers can rely on it being defined.
  foreach my $svc_name (qw/JsonParamsService RestJsonParamsService/) {
    my $s = $aws->service($svc_name);
    throws_ok(
      sub { $s->Method3(response => q'', status => $status); },
      "Paws::Exception",
    );
    cmp_ok($@->body, 'eq', '',
      "$svc_name: body is empty string when response body is empty ($status)");
  }

  # Well-formed JSON that doesn't match the AWS error envelope: code falls
  # back to InvalidContent and message falls back to code, but the raw body
  # should still be exposed for diagnostics.
  {
    my $s = $aws->service('JsonParamsService');
    throws_ok(
      sub { $s->Method3(response => q'{"some":"thing"}', status => $status); },
      "Paws::Exception",
    );
    cmp_ok($@->code, 'eq', 'InvalidContent',
      "JsonParamsService: unrecognized envelope -> InvalidContent ($status)");
    cmp_ok($@->body, 'eq', '{"some":"thing"}',
      "JsonParamsService: body preserves parsed-but-unrecognized response ($status)");
  }

  # Non-XML body on an XML service: InvalidContent with body preserved.
  {
    my $s = $aws->service('QueryParamsService');
    throws_ok(
      sub { $s->Method3(response => 'notanxmlstring', status => $status); },
      "Paws::Exception",
    );
    cmp_ok($@->body, 'eq', 'notanxmlstring',
      "QueryParamsService: body preserves raw response on XML parser failure ($status)");
  }

  # Empty body on an XML service: InvalidContent, body is empty string.
  {
    my $s = $aws->service('QueryParamsService');
    throws_ok(
      sub { $s->Method3(response => q'', status => $status); },
      "Paws::Exception",
    );
    cmp_ok($@->body, 'eq', '',
      "QueryParamsService: body is empty string when response body is empty ($status)");
  }
}

done_testing;
