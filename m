Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558978;
	b=m73U74sKo7kaUyIlTJbePDl1luLU2f48LHsinC+xK0U0Yxg7CYRMKsXp03tNquSbHJI+
	 iLJ2SKAaR3dzvMBmkHZPNyrLPgdIxVvGiLQpCjI/WzoYCeuajLkCq/WZgwLHGnu+a46KZ
	 Urd80YhKbr00+uT1riKrRK0aWAQQJN7E/WiPS+cU/S1yy0YxoInBKiC7hg3lLfoUGr3il
	 y0MWyePhQhRWf12w3gi60hksoZmNFJZ1dFRKdc+Ml/FRC1bVcHKNf8vDoRy1jiaF6nXxs
	 hFFoSNXitGYc3cDmcWrqb/CTr50HRJetrvA5CVKdKigDrHNLRp3lK4hxWjtuRfvqocQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VJ4IXd8Y7h38Zw/MvYht9EPmszqKlo6t1gXyLMlSKz0=;
	b=wHAPfGxWX9IJMC+S/r9vzaCW0Kyk4VdZVrYo0cqfRxBumJMRTpajw/V2uELs9tZJTg4k
	 6ak81lBdqdqm8Pa46UBfwr91nrpZcUhKnT3CA4wz6VJ8jSCVu7I2zh96ueAiIOqXIlOqQ
	 12MVPPNKFt3fd35wig+rTgSqRknhM4OG5bWAOhp406a1/8d4M/OcquJPqdFFi4NP8ftR1
	 CE4O22R+lU43OUDedBzN0U1REjjEobZ6PcYhDyvI6sx8U/VvhbdjoW5y7yZ15mvNu8LV9
	 xnO/YEkP8EA0szn8mL8ehNlIzrpTQQ5CcYe01HpdRljxvg2ZgXQfqNWY0jQomO2wqXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7GKRN99;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED53606A335
	for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 15:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED53606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7GKRN99
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efb90d8790so4085968f8f.0
        for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 07:42:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558977; x=1799163777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VJ4IXd8Y7h38Zw/MvYht9EPmszqKlo6t1gXyLMlSKz0=;
        b=O7GKRN99mSgI+jSMi6niW+D22FqzIN1xzCRvzRgO59kiscXQyFiZ7IfMMiLczS5+us
         Evzd7piCutRPfWN37hvsP0K8wytOcuKPaO1v6i4jza5EAWvw/0zddoc3HhWItw9KRm7f
         rWpSAm1Gb9yU3C+zGYX9Nro0hfh6SNHk82bLpdMoc11TSAkp8KOt9q3FMSeUAx164mUG
         UNDESQCEosScRLqr1sXJW+5v77oVz19ZQqX2QF59hveTNxZPio9oKaZKpI88jCLDhd7b
         Do9ksE4LPkBDI1guw+hEAc3XQuUc4cUpHL+Up+S2qN5Y6xCbpvU3FQAyMhzPRrS9ge7Z
         8qzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558977; x=1799163777;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJ4IXd8Y7h38Zw/MvYht9EPmszqKlo6t1gXyLMlSKz0=;
        b=rXhtvto7nL3jpKC3vsaLapamApbv++BA9r/37UkiWtpzl0OXnqrpZU1OB/JCvYGElR
         brAzAaMy7fKuEFNxu2B8hle+Y5SWzKSjF4zR0UDZ28IPJlSte5XOLrusHGpeK9l5A+22
         Q2u59zPdVXALCUle8jlJDGcxOUsEmLMgL0zlh6j/R6lR7OM0NutvbsWyzfPYTtwU4mFJ
         O+vxSiF8hqRaxcxBXcU6raxLR0yMkrH3izAYBjGw00I87Qi1UsI+1Ga1c4lEqzJlDYuX
         dVQbiqAmPtepaQxevmQ+H+UlGfHsHgwGWKcWFplAZr1XL7uoODgbcumQAKupvqTTzFkT
         4QfQ==
X-Forwarded-Encrypted: i=1; AL+hErGxFFSHxGc/9kRyKpMjBHOx+P+dZ0vGtG8w5Z9SVsFuO0gZI6G89k7l7RI4f/3xy50amGb7ZivAURUIPMrX1A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEc2IrsATy+eEuGWinrjMozsP8fflQfweWGZ9RvWclntOj69xrb
	8FvieP1TnY7vxidKZX1HHzFcL23iovoYVTbVeErrImqVAh3kBPm6bevQ
X-Gm-Gg: AZFdTZdN2HHgaPn7V/auXRcxyAcghK5mY9S4zIkRaH5wgLCwnc8LSUqFg8rYK04EWd3
	3Guhkb3QcAKihqEuPQV3PL6+zYZLJnTadcu5AtaDBXLPnljP6Usu6w1JVF2NZpV98uIUHklAsuC
	BKqnVjrEcj1wpp4MKIjFPYGXfBpziFQOnoKy5nGIFs0VoFEp9EtSvdNEPDAPJO+SZLwkb3FA1Xf
	tEMCH8h7nAYUGtdZrAFMbt0BXKDs2BA4WwB3tl4mKEpwpNIarbw0iLPJ4SMMqx/A4QRN76DSuF5
	Ta9wvzvM1cfQAMz+p7RCx3e2LlVwvt5WSz2m8z5jlPBqNDpb8zocbsaWBJ+WPwC10/214CM+vAA
	+y+XY4V9o1HJ6N3GFnUcBH/3c5HtQllgVtR2u7nP3spkIKElhcbS602Otjm3HfksJvI2MDdYvjX
	AqULJebUbc4K01XAJztDL1MSTWsrvBrrTwnYqIRsowu6fZLD1KmvJN0Dj+aErhoN8x6icNp24Su
	szsCsvzJn8O+ZjP74hb0ZHjKamOWkwdESe6MBex4DLrg3d1zkSqmsih6h0X6HKIWJnx0MpcBEHl
	5cMFhs+eT6IpIrmxk72BuimN6tIxexv0i7TciBb70qvbaGEpxrnDgsBkXjp3NZ3cEYjn/cuMa5v
	nCk9VK2yOrA96VpmGSP96bEr4V3mnv9jLVZiv0GGaFm6rWTr4otUBDx3dFSwxL2fDblVP9fPFBO
	gX5fDsX2I=
X-Received: by 2002:a05:6000:386:b0:4f1:3775:15ec with SMTP id ffacd0b85a97d-4f1377518f6mr36773438f8f.50.1798558976491;
        Tue, 29 Dec 2026 07:42:56 -0800 (PST)
Received: from ?IPV6:2003:df:bf0e:2300:a227:3362:141b:4556? (p200300dfbf0e2300a2273362141b4556.dip0.t-ipconnect.de. [2003:df:bf0e:2300:a227:3362:141b:4556])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm60470366f8f.1.2026.12.29.07.42.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 07:42:55 -0800 (PST)
Message-ID: <1b957eac-0092-48fb-b7d2-377b756d9dbc@gmail.com>
Date: Tue, 29 Dec 2026 16:42:54 +0100
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] checkpatch: add warning for panicking Rust methods
To: Faris Alfarhan <alfarhan@faris0x.dev>, apw@canonical.com,
 joe@perches.com, dwaipayanray1@gmail.com, lukas.bulwahn@gmail.com
Cc: ojeda@kernel.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <010201a2bec774cc-c9ae3fea-56f4-4319-9c76-6e7bcbda1295-000000@eu-west-1.amazonses.com>
Content-Language: en-US
From: Dirk Behme <dirk.behme@gmail.com>
In-Reply-To: <010201a2bec774cc-c9ae3fea-56f4-4319-9c76-6e7bcbda1295-000000@eu-west-1.amazonses.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 28.12.26 23:31, Faris Alfarhan wrote:
> Rust panics currently crash the kernel, so warn about common panicking
> methods such as unwrap() and expect() in patches touching Rust files.

In the past discussions [1] [2] we used

https://lore.kernel.org/rust-for-linux/20260131154016.270385-3-shivamklr@cock.li/

as test / example patch.

Using that patch as example for your patch I get [3].

Best regards

Dirk

[1]
https://lore.kernel.org/rust-for-linux/20260201155718.1623802-1-jason.kei.hall@gmail.com/

[2]
https://lore.kernel.org/rust-for-linux/db94b1a3-cc1e-47e8-92ee-976400209a43@de.bosch.com/

[3]

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#82: FILE: rust/kernel/alloc/kvec.rs:1516:
+        let mut v: KVec<u32> = KVec::with_capacity(100,
GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#83: FILE: rust/kernel/alloc/kvec.rs:1517:
+        v.push(1, GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#84: FILE: rust/kernel/alloc/kvec.rs:1518:
+        v.push(2, GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#85: FILE: rust/kernel/alloc/kvec.rs:1519:
+        v.push(3, GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#91: FILE: rust/kernel/alloc/kvec.rs:1525:
+        v.shrink_to(0, GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#99: FILE: rust/kernel/alloc/kvec.rs:1533:
+        let mut v: KVec<u32> = KVec::with_capacity(50,
GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#100: FILE: rust/kernel/alloc/kvec.rs:1534:
+        v.shrink_to(0, GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#105: FILE: rust/kernel/alloc/kvec.rs:1539:
+        v.push(1, GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#106: FILE: rust/kernel/alloc/kvec.rs:1540:
+        v.shrink_to(0, GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#112: FILE: rust/kernel/alloc/kvec.rs:1546:
+        let mut v: KVec<u32> = KVec::with_capacity(100,
GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#114: FILE: rust/kernel/alloc/kvec.rs:1548:
+            v.push(i, GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#120: FILE: rust/kernel/alloc/kvec.rs:1554:
+        v.shrink_to(50, GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#128: FILE: rust/kernel/alloc/kvec.rs:1562:
+        v.shrink_to(5, GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#135: FILE: rust/kernel/alloc/kvec.rs:1569:
+        let mut v: KVec<u32> = KVec::with_capacity(10,
GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#136: FILE: rust/kernel/alloc/kvec.rs:1570:
+        v.push(1, GFP_KERNEL).unwrap();

WARNING: Avoid using 'unwrap()' unless it is absolutely unavoidable; a
Rust panic crashes the kernel
#140: FILE: rust/kernel/alloc/kvec.rs:1574:
+        v.shrink_to(100, GFP_KERNEL).unwrap();

total: 0 errors, 16 warnings, 69 lines checked


> Also teach sanitise_line() about Rust raw strings, including multiline
> ones, so calls inside string literals are not reported.
> 
> Suggested-by: Miguel Ojeda <ojeda@kernel.org>
> Link: https://github.com/Rust-for-Linux/linux/issues/1191
> Signed-off-by: Faris Alfarhan <alfarhan@faris0x.dev>
> ---
> Changes in v3:
> - Fix Rust raw-string sanitising across multiple lines and hunks: mask the
>   whole raw body in one pass and keep raw-string state until a real file
>   header rather than resetting it at each hunk.
> - Stop hunk lines from being mistaken for ---/+++ file headers during
>   preprocessing, which could reset Rust mode and raw-string state.
> - Use sanitise_line() for Rust comment-edge lookahead and restore the saved
>   parser state afterwards, so comment delimiters inside raw strings or
>   comments do not affect hunk state.
> - Only treat Option:: and Result:: calls as qualified unwrap()/expect()
>   calls, allowing whitespace around :: and ignoring other types' methods.
> - Exclude rust/zerocopy/benches from the check.
> - Accept UTF-8 characters and underscore-separated Unicode escapes when
>   distinguishing Rust character literals from lifetimes.
> 
> Changes in v2:
> - Rework Rust raw-string handling to cover multiline strings, multiple #
>   delimiters, and b/c/r prefixes.
> - Track nested Rust block comments and distinguish lifetimes from character
>   literals, so tokens inside comments or strings do not trigger warnings.
> - Ignore userspace Rust and host-side crates under rust/ (macros, pin-init,
>   proc-macro2, quote, syn, zerocopy-derive), matching the updated
>   documentation.
> - Match qualified ::unwrap(), ::expect(), ::unwrap_err(), and
>   ::expect_err() paths in addition to dot method calls.
> - Clarify the warning wording and AVOID_UNWRAP documentation.
> 
>  Documentation/dev-tools/checkpatch.rst |   7 +
>  scripts/checkpatch.pl                  | 202 +++++++++++++++++++++++--
>  2 files changed, 193 insertions(+), 16 deletions(-)
> 
> diff --git a/Documentation/dev-tools/checkpatch.rst b/Documentation/dev-tools/checkpatch.rst
> index 6139a08..270e1c6 100644
> --- a/Documentation/dev-tools/checkpatch.rst
> +++ b/Documentation/dev-tools/checkpatch.rst
> @@ -303,6 +303,13 @@ API usage
>  
>      See: https://www.kernel.org/doc/html/latest/process/deprecated.html#bug-and-bug-on
>  
> +  **AVOID_UNWRAP**
> +    unwrap(), expect(), unwrap_err(), and expect_err() should be avoided in
> +    kernel Rust code unless absolutely unavoidable.  A Rust panic crashes the
> +    kernel, so prefer proper error handling.  Calls inside comments or string
> +    literals, including raw strings, and in userspace or host-side Rust code
> +    are ignored.
> +
>    **CONSIDER_KSTRTO**
>      The simple_strtol(), simple_strtoll(), simple_strtoul(), and
>      simple_strtoull() functions explicitly ignore overflows, which
> diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
> index 67b0e3c..e5c57b7 100755
> --- a/scripts/checkpatch.pl
> +++ b/scripts/checkpatch.pl
> @@ -1604,14 +1604,19 @@ sub line_stats {
>  }
>  
>  my $sanitise_quote = '';
> +my $sanitise_comment_depth = 0;
> +my $sanitise_raw_close;
> +my $sanitise_rust = 0;
>  
>  sub sanitise_line_reset {
>  	my ($in_comment) = @_;
>  
>  	if ($in_comment) {
>  		$sanitise_quote = '*/';
> +		$sanitise_comment_depth = 1;
>  	} else {
>  		$sanitise_quote = '';
> +		$sanitise_comment_depth = 0;
>  	}
>  }
>  sub sanitise_line {
> @@ -1630,17 +1635,53 @@ sub sanitise_line {
>  	for ($off = 1; $off < length($line); $off++) {
>  		$c = substr($line, $off, 1);
>  
> +		# Inside a Rust raw string.
> +		if (defined $sanitise_raw_close) {
> +			my $clen = length($sanitise_raw_close);
> +			my $close = index($line, $sanitise_raw_close, $off);
> +
> +			if ($close < 0) {
> +				my $rest = substr($line, $off);
> +
> +				$rest =~ s/[^\t]/X/g;
> +				substr($res, $off, length($line) - $off, $rest);
> +				last;
> +			}
> +			if ($close > $off) {
> +				my $content = substr($line, $off, $close - $off);
> +
> +				$content =~ s/[^\t]/X/g;
> +				substr($res, $off, $close - $off, $content);
> +			}
> +			substr($res, $close, $clen, ('X' x ($clen - 1)) . '"');
> +			$off = $close + $clen - 1;
> +			$sanitise_raw_close = undef;
> +			next;
> +		}
> +
>  		# Comments we are whacking completely including the begin
>  		# and end, all to $;.
>  		if ($sanitise_quote eq '' && substr($line, $off, 2) eq '/*') {
>  			$sanitise_quote = '*/';
> +			$sanitise_comment_depth = 1;
>  
>  			substr($res, $off, 2, "$;$;");
>  			$off++;
>  			next;
>  		}
> +		if ($sanitise_quote eq '*/' && $sanitise_rust &&
> +		    substr($line, $off, 2) eq '/*') {
> +			$sanitise_comment_depth++;
> +			substr($res, $off, 2, "$;$;");
> +			$off++;
> +			next;
> +		}
>  		if ($sanitise_quote eq '*/' && substr($line, $off, 2) eq '*/') {
> -			$sanitise_quote = '';
> +			$sanitise_comment_depth--;
> +			if ($sanitise_comment_depth <= 0) {
> +				$sanitise_comment_depth = 0;
> +				$sanitise_quote = '';
> +			}
>  			substr($res, $off, 2, "$;$;");
>  			$off++;
>  			next;
> @@ -1653,6 +1694,53 @@ sub sanitise_line {
>  			next;
>  		}
>  
> +		# Rust raw strings can contain quotes and span multiple lines.
> +		if ($sanitise_rust && $sanitise_quote eq '' && $c eq '"') {
> +			my $pos = $off - 1;
> +			my $hashes = '';
> +
> +			while ($pos >= 0 && substr($line, $pos, 1) eq '#') {
> +				$hashes .= '#';
> +				$pos--;
> +			}
> +			if ($pos >= 0 && substr($line, $pos, 1) eq 'r') {
> +				$pos--;
> +				if ($pos >= 0 &&
> +				    (substr($line, $pos, 1) eq 'b' ||
> +				     substr($line, $pos, 1) eq 'c')) {
> +					$pos--;
> +				}
> +				if ($pos < 0 ||
> +				    substr($line, $pos, 1) !~ /\w/) {
> +					$sanitise_raw_close = '"' . $hashes;
> +					substr($res, $off, 1, $c);
> +					next;
> +				}
> +			}
> +		}
> +
> +		# Rust lifetimes are not char literals.
> +		if ($sanitise_rust && $sanitise_quote eq '' && $c eq "'") {
> +			my $char = substr($line, $off, 64);
> +
> +			if ($char !~ /\A'(?:
> +			        \\u\{[0-9a-fA-F_]+\}
> +			      | \\x[0-9a-fA-F]{2}
> +			      | \\.
> +			      | [^\x80-\xFF'\\]
> +			      | [\xC2-\xDF][\x80-\xBF]
> +			      | \xE0[\xA0-\xBF][\x80-\xBF]
> +			      | [\xE1-\xEC\xEE\xEF][\x80-\xBF]{2}
> +			      | \xED[\x80-\x9F][\x80-\xBF]
> +			      | \xF0[\x90-\xBF][\x80-\xBF]{2}
> +			      | [\xF1-\xF3][\x80-\xBF]{3}
> +			      | \xF4[\x80-\x8F][\x80-\xBF]{2}
> +			    )'/x) {
> +				substr($res, $off, 1, $c);
> +				next;
> +			}
> +		}
> +
>  		# A \ in a string means ignore the next character.
>  		if (($sanitise_quote eq "'" || $sanitise_quote eq '"') &&
>  		    $c eq "\\") {
> @@ -2755,7 +2843,13 @@ sub process {
>  
>  	my $checklicenseline = 1;
>  
> +	$sanitise_rust = 0;
> +	$sanitise_raw_close = undef;
>  	sanitise_line_reset();
> +	my $plus_header = 0;
> +	my $pre_hunk = 0;
> +	my $pre_old_left = 0;
> +	my $pre_new_left = 0;
>  	my $line;
>  	foreach my $rawline (@rawlines) {
>  		$linenr++;
> @@ -2763,17 +2857,43 @@ sub process {
>  
>  		push(@fixed, $rawline) if ($fix);
>  
> -		if ($rawline=~/^\+\+\+\s+(\S+)/) {
> +		# Diff lines inside a hunk can look like file headers.
> +		my $in_hunk = 0;
> +		if ($pre_hunk && $rawline !~ /^\\/) {
> +			$in_hunk = 1;
> +			if ($rawline =~ /^-/) {
> +				$pre_old_left--;
> +			} elsif ($rawline =~ /^\+/) {
> +				$pre_new_left--;
> +			} else {
> +				$pre_old_left--;
> +				$pre_new_left--;
> +			}
> +			$pre_hunk = 0 if ($pre_old_left <= 0 && $pre_new_left <= 0);
> +		}
> +
> +		if (!$in_hunk && $rawline =~ /^---\s+\S+/) {
> +			$plus_header = 1;
> +		} elsif (!$in_hunk && $plus_header && $rawline =~ /^\+\+\+\s+(\S+)/) {
>  			$setup_docs = 0;
>  			if ($1 =~ m@Documentation/admin-guide/kernel-parameters.txt$@) {
>  				$setup_docs = 1;
>  			}
> +			$sanitise_rust = ($1 =~ /\.rs$/);
> +			$sanitise_raw_close = undef;
> +			$plus_header = 0;
>  			#next;
> +		} else {
> +			$plus_header = 0;
>  		}
> -		if ($rawline =~ /^\@\@ -\d+(?:,\d+)? \+(\d+)(,(\d+))? \@\@/) {
> -			$realline=$1-1;
> -			if (defined $2) {
> -				$realcnt=$3+1;
> +		if (!$in_hunk &&
> +		    $rawline =~ /^\@\@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? \@\@/) {
> +			$pre_hunk = 1;
> +			$pre_old_left = defined $2 ? $2 : 1;
> +			$pre_new_left = defined $4 ? $4 : 1;
> +			$realline=$3-1;
> +			if (defined $4) {
> +				$realcnt=$4+1;
>  			} else {
>  				$realcnt=1+1;
>  			}
> @@ -2785,16 +2905,41 @@ sub process {
>  			# at context start.
>  			my $edge;
>  			my $cnt = $realcnt;
> -			for (my $ln = $linenr + 1; $cnt > 0; $ln++) {
> -				next if (defined $rawlines[$ln - 1] &&
> -					 $rawlines[$ln - 1] =~ /^-/);
> -				$cnt--;
> -				#print "RAW<$rawlines[$ln - 1]>\n";
> -				last if (!defined $rawlines[$ln - 1]);
> -				if ($rawlines[$ln - 1] =~ m@(/\*|\*/)@ &&
> -				    $rawlines[$ln - 1] !~ m@"[^"]*(?:/\*|\*/)[^"]*"@) {
> -					($edge) = $1;
> -					last;
> +			if ($sanitise_rust) {
> +				my ($saved_quote, $saved_depth, $saved_raw) =
> +					($sanitise_quote, $sanitise_comment_depth, $sanitise_raw_close);
> +
> +				$sanitise_quote = '';
> +				$sanitise_comment_depth = 0;
> +				for (my $ln = $linenr + 1; $cnt > 0; $ln++) {
> +					next if (defined $rawlines[$ln - 1] &&
> +						 $rawlines[$ln - 1] =~ /^-/);
> +					$cnt--;
> +					last if (!defined $rawlines[$ln - 1]);
> +					my $scanline = sanitise_line($rawlines[$ln - 1]);
> +					$scanline =~ s@//.*@@;
> +					my $start = index($scanline, $; . $;);
> +					my $end = index($scanline, '*/');
> +					if ($start >= 0 || $end >= 0) {
> +						$edge = ($start >= 0 &&
> +							 ($end < 0 || $start < $end)) ? '/*' : '*/';
> +						last;
> +					}
> +				}
> +				($sanitise_quote, $sanitise_comment_depth, $sanitise_raw_close) =
> +					($saved_quote, $saved_depth, $saved_raw);
> +			} else {
> +				for (my $ln = $linenr + 1; $cnt > 0; $ln++) {
> +					next if (defined $rawlines[$ln - 1] &&
> +						 $rawlines[$ln - 1] =~ /^-/);
> +					$cnt--;
> +					#print "RAW<$rawlines[$ln - 1]>\n";
> +					last if (!defined $rawlines[$ln - 1]);
> +					if ($rawlines[$ln - 1] =~ m@(/\*|\*/)@ &&
> +					    $rawlines[$ln - 1] !~ m@"[^"]*(?:/\*|\*/)[^"]*"@) {
> +						($edge) = $1;
> +						last;
> +					}
>  				}
>  			}
>  			if (defined $edge && $edge eq '*/') {
> @@ -3986,6 +4131,31 @@ sub process {
>  			     "Avoid using '.L' prefixed local symbol names for denoting a range of code via 'SYM_*_START/END' annotations; see Documentation/core-api/asm-annotations.rst\n" . $herecurr);
>  		}
>  
> +# check for panicking Rust methods
> +		if ($realfile =~ /\.rs$/ &&
> +		    !is_userspace($realfile) &&
> +		    $realfile !~ m@^rust/(?:
> +		                        macros |
> +		                        pin-init/(?:internal|examples) |
> +		                        proc-macro2 |
> +		                        quote |
> +		                        syn |
> +		                        zerocopy-derive |
> +		                        zerocopy/benches
> +		                    )/@x &&
> +		    $sline =~ /^\+
> +		                (?:
> +		                    .*?(?<!\.)\.\s*((?:unwrap|expect)(?:_err)?)\s*\(
> +		                |
> +		                    .*?\b(?:Option|Result)\s*::\s*((?:unwrap|expect)(?:_err)?)\b
> +		                )/x) {
> +			my $method = defined $1 ? $1 : $2;
> +
> +			WARN("AVOID_UNWRAP",
> +			     "Avoid using '$method()' unless it is absolutely unavoidable; " .
> +			     "a Rust panic crashes the kernel\n" . $herecurr);
> +		}
> +
>  # check we are in a valid source file C or perl if not then ignore this hunk
>  		next if ($realfile !~ /\.(h|c|pl|dtsi|dts)$/);
>  

