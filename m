Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.3.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439532;
	b=GMBjPZTTXWiVNw4YHodA7JZpBc+980cz9AuhOU7V1AkRAOfjMTySWq8Zdp7HZzrcmB47
	 AqpcABU61iiqdRpx6vx+CvqYXJrhRR+6wgy1gf3/jKaSmpg2BSPjF43VlCQeVES+BpJVC
	 qd9R2cVUdTP601MnORfh/82xQt786ZZ3GPmh8hY4AnCPosTtC/q5swm3oV6D6ux4C2ypP
	 NDVsC75J+6gi5uNJMfMgluFM6fWkrLt/ACprYCSdmZ1kjlOmuWWEyd5anNIZqvMxXlm9T
	 ydy5gs8iP1gg1mR0gqmgLAwSGYn4QvTJ1kJ/M99DWskm/EC1p65/GkSHwe1kbLZPSbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439532;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=Zo+fNk5HteQZrdoFmwDc4ac6AUxpzIoubGT9OF6ZRqU=;
	b=QHpFDcOhnGnAlpnrDSlJWobGXjQpZaXG6bkb5VOYZTGd+ZnHm5JcPsiwXjS8KZG4FJqa
	 4PpXKTLkWwRyOnDuyKAwkGutSFZFtWxzpFrglwxbBw7HAcKv6Xi1N3iVB/9dXzWdXVTnk
	 J4WYfHcjudLj1/xq+a13Bo146Jg6D72cO6V+SoG8pnJaeKrusGzNYRaHwB8LL6kbQI8T6
	 p2T3FKGnluR3X/MSvBxEKI7luG40Igg3mDUtaX0TeyZ0OaLDd12B6K6n4HxPrZLTFxhUK
	 ewnWHQcdmKz0Fdd/pciOmqo/d9rUoaYryWiA4AL5aHCM36vR2RYF2e2bW+uGorsqv1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=faris0x.dev;
	spf=pass smtp.mailfrom=rsend.faris0x.dev;
	dkim=pass header.d=faris0x.dev header.i=@faris0x.dev header.a=rsa-sha256 header.s=resend header.b=ERhsckoE;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=DuTkf6DO;
	arc=none smtp.remote-ip=54.240.3.26
Received: from a3-26.smtp-out.eu-west-1.amazonses.com (a3-26.smtp-out.eu-west-1.amazonses.com [54.240.3.26])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72571606A682;
	Mon, 28 Dec 2026 06:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72571606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=faris0x.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.faris0x.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=faris0x.dev header.i=@faris0x.dev header.a=rsa-sha256 header.s=resend header.b=ERhsckoE;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=DuTkf6DO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=faris0x.dev; t=1798439529;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=OJ8zwK3tuBpxRL2EXmxzZ9uxuDEYuMW+my3l9lZ3vg0=;
	b=ERhsckoEhCglR7TpfXl6sJ3J3D9rPgGgUml7TG0LY+WbOXbEbqLlWJ4di25yizSR
	YFTxr15JU6fPnZoZalbL85W5evMwjWhKD5Gxvkx+nVqEkCH3bU+nMGj4+SlMRn3hQ8L
	LIowFOt869sq+oH4IMtjd8c0LgzBc6LMWWfkLO+w=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1798439529;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=OJ8zwK3tuBpxRL2EXmxzZ9uxuDEYuMW+my3l9lZ3vg0=;
	b=DuTkf6DOn9YJpcD/Ull8QaSLfLOdHTH4FBCx2CBmz2t0ENlhUiQDyaXcsmgMJ93T
	TmynBLlXGCWg2npH7/d2gcEx54dUKR6ySionYS2igrc/7h653vR9v8Pe1DVDM8LdutH
	iSHaVfXYZHl7w0hBTFnmqpX0InN0IvMlfuQppb8Q=
X-Mailer: git-send-email 2.98.0
From: Faris Alfarhan <alfarhan@faris0x.dev>
To: apw@canonical.com, joe@perches.com, dwaipayanray1@gmail.com, 
	lukas.bulwahn@gmail.com
Cc: ojeda@kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: [PATCH] checkpatch: add warning for panicking Rust methods
Message-ID: <010201a2bb596cea-15443d97-818f-4233-921e-960f8828a498-000000@eu-west-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 28 Dec 2026 06:32:09 +0000
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.eu-west-1.DqRHLKijaGMkx+IFVMmt3hrkogvWkP5VTk8ZpHVn0s7vYsmCoNZC0Nnr6UTa5Gx8ibOeK5FaMJCOUZYPFJAJ/ULvApBQ24PbYT191wo90/nz7zwMaAjyu1+l2U50tf8zSKH+cQj37gnFZuf5mMcaehNiTgdHhbVIBDyOlCnwB/U=:1.eu-west-1.xc5b6Z4+0WlftYwtQHAHsTtsfYdZQImSOXWypZD9BdY=:AmazonSES
X-SES-Outgoing: 2026.12.28-54.240.3.26

Rust panics currently crash the kernel, so warn about common panicking
methods such as unwrap() and expect() in patches touching Rust files.

Also teach sanitise_line() about Rust raw strings, including multiline
ones, so calls inside string literals are not reported.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.=
com/Rust-for-Linux/linux/issues/1191
Signed-off-by: Faris Alfarhan =
<alfarhan@faris0x.dev>
---
 Documentation/dev-tools/checkpatch.rst |  6 =
++++++
 scripts/checkpatch.pl                  | 27 =
++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/Documentation/dev-tools/checkpatch.rst =
b/Documentation/dev-tools/checkpatch.rst
index 6139a08..b4fc333 100644
--- a/Documentation/dev-tools/checkpatch.rst
+++ b/Documentation/dev-tools/=
checkpatch.rst
@@ -303,6 +303,12 @@ API usage
=20
     See: https://www.=
kernel.org/doc/html/latest/process/deprecated.html#bug-and-bug-on
=20
+  **AVOID_UNWRAP**
+    unwrap(), expect(), unwrap_err(), and expect_err()=
 should be avoided in
+    Rust code unless absolutely unavoidable.  A Rust=
 panic crashes the
+    kernel, so prefer proper error handling.  Calls =
inside comments or string
+    literals, including raw strings, are ignored=
.
+
   **CONSIDER_KSTRTO**
     The simple_strtol(), simple_strtoll(), =
simple_strtoul(), and
     simple_strtoull() functions explicitly ignore =
overflows, which
diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index 67b0e3c..58ede0f 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -1653,6 +1653,26 @@ sub sanitise_line {
 			next;
 		}
=20
+		# Rust raw strings can contain quotes and span =
multiple lines.
+		if ($sanitise_quote eq '' && $c eq '"' &&
+		    substr($line, 0, $off) =3D~ /(?:^|[^\w])(?:b|c)?r(#*)$/) {
+			$sanitise_quote =3D 'r' . $1;
+			substr($res, $off, 1, 'X');
+			next;
+		}
+		if ($sanitise_quote =3D~ /^r(#*)$/) {
+			my $closing =3D '"' . $1;
+
+			if (substr($line, $off, length($closing)) eq $closing) {
+				substr($res, $off, length($closing), 'X' x length($closing));
+				$off +=3D length($closing) - 1;
+				$sanitise_quote =3D '';
+				next;
+			}
+			substr($res, $off, 1, $c eq "\t" ? $c : 'X');
+			next;
+		}
+
 		# A \ in a string means ignore the next character.
 		if (($sanitise_quote eq "'" || $sanitise_quote eq '"') &&
 		    $c eq "\\") {
@@ -3986,6 +4006,13 @@ sub process {
 			     "Avoid using '.L' prefixed local symbol names for denoting a range=
 of code via 'SYM_*_START/END' annotations; see Documentation/core-api/asm-=
annotations.rst\n" . $herecurr);
 		}
=20
+# check for panicking Rust =
methods
+		if ($realfile =3D~ /\.rs$/ &&
+		    $sline =3D~ /^\+\s*.*\.((?=
:unwrap|expect)(?:_err)?)\s*\(/) {
+			WARN("AVOID_UNWRAP",
+			     "Avoid using '$1()' unless it is absolutely unavoidable--a Rust =
panic crashes the kernel\n" . $herecurr);
+		}
+
 # check we are in a valid=
 source file C or perl if not then ignore this hunk
 		next if ($realfile !~ /\.(h|c|pl|dtsi|dts)$/);
=20
--=20
2.98.0

