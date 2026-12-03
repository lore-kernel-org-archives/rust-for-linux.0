Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295171;
	b=N//uFZvpLgX2e3pagiqSCMKHE3ZbZoshn9CD7XzuLRW9elWsywAQR/FPoweKIyD6Kf7T
	 VL9y/ZbPTm06Eh15cYCSCUFPpWy2oQEKSfIy2o96SnI3SZxUKSiqlvxuuMBEoTcqDgGsb
	 fe1ZlOyUJXCe4fAlEY0m1NNulCPi6l+qZFGWbJRFxNfEVD9G/07brXLk0MWmM8GAIbqAC
	 +xIjBadSbFiBbvCboNO7QcL15nXO6hIIVxFsJ9D0UBbVnk8bBzY3GYR6aG0kIX8YYKTuN
	 PO86ilkQaQrvi1xjtB4HJ8UBQLL4gpC8X/YYE6Vr/a1SKz4BQr5Swx1EUVO72wjwq1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Np4V+bEohT1G3j/zmIWjBCMzMwn98H5YUpu6g1f9uSs=;
	b=eA8VA3Y8sri9L8wTMeYHF0vsY96Beq/VPV2QtO6+OnVEieoIElaGo9ah4UKpyaBg7Rlf
	 WKjk8pjS1Rec54W16kuSriqnKcniG1ZbRGHg6f3GgFMIwK3VE/0Cv9BvaryJ87DqdnOl+
	 SoXJTfA4dLAeBJiRabCFKLzgy7+Yt4E9c8UkHwGn7loBAlBUzZfClYHvYau8+NuMwiGg7
	 irOoDts10FoDWT5bqHn+uNvbocU8qwkwcMJwDQ++D1OM/yBsv+XJPRLBfpEZYcunGi9uE
	 oUv8ng3XK9O+xs2zv+VW+OfWzQNooSXrzVcunONP4olkvKBLS+UZ+l7mlrFQ5jYvB7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDIemo0L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E43606A32C
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 10:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E43606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDIemo0L
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c0ace36e8eso1235615e87.0
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 02:52:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796295169; cv=none;
        d=google.com; s=arc-20260327;
        b=q23QKXydBbdHfpgkRnmHz3mFpFMDprIpH2tkeUghdR5+oomxBh/9jW722Yg8o8E5SN
         D84kIUlOWlKPXpg939xK3KR8nGP2yiseqwB9mCmtPBK3IERYNyNCOS3sH7suMHKv/3W5
         4/DraxK9y62ZGWuNyx6e7wJ9E0BHt4tSS/BEDc4ne2ygLEaewAEF52bkEdLRxtBT27Dh
         4LcC+vwTOpnxQQjbNWA8/7BHTpgW9R18BNsjD/EW8UKDkDK/CKySXC86X+EK3X940JKs
         mdqHNKjWOqkccQzgTSSdrqoJl4IPjE4JK+cbkhIZbX0gL5u58THHIiLGD+bxbMyS2xDa
         h8Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Np4V+bEohT1G3j/zmIWjBCMzMwn98H5YUpu6g1f9uSs=;
        fh=TS6YaC4sByV0GHNg8J8VT8UbGtQl5Kry665HsN4Y3os=;
        b=mzTuv7ZP6wx1vJ5myIhaqC2xREvSOBHnBN+inlwfSVdA3m+1LJfsYEw9HJUMqPgHR4
         jU9fzo37TOyaOIpIDpUDUZSRw6rBjMOsrBnI4itjgt1IUyteW2VcX5veBTcvEuiNxoBG
         zI14TRkwwRBf8jOFkbkRndp4cL79x/tMW8CJUKhT3Rq7eezpokjLr4JwOJy209nKLOx6
         TKmgDRJF4hbZ5Y08XOrXbzrWMnPABJ5ptNMFYG/hRbS2ck+aQ22WXApmE5rveOWVZN1o
         GCeZ4MOKUegCqZMx3fVBGLuwTjJxMztWrmXAWewAbJoAl6Zb5Garh1DMJ733VZ90jITg
         nqFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295169; x=1796899969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Np4V+bEohT1G3j/zmIWjBCMzMwn98H5YUpu6g1f9uSs=;
        b=BDIemo0LObRj2dzwf6FHVrdF2ol4aGuYqPak95tD6Z28wQ4wwd2BvAOXiQOvjWK26z
         HGCGVS10BOmJLSdIVR8ruyM11iTpqccqGUHdE3vjMcGGOIed7mtdiwsVSMaYbPdx4Pzf
         HuHhSRHMWiG6HC1UB9uN9imKaknPpqc1K1tpG61HHNPLc8wFtLrIZKIU0mW7Fqrixh8j
         5cEeQwJwh4oI+CrxqvzDPJzSmOcbJ74jek8GmaEgNtNSaXN994oeM9C+hWJl01fT33p5
         yukDhxaBUsA8nBNZdcUvQPizGTx5K6WhD8leZsi4TiL9zZByR0jA2hVISZ9sFVg2IQ6E
         T5dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295169; x=1796899969;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Np4V+bEohT1G3j/zmIWjBCMzMwn98H5YUpu6g1f9uSs=;
        b=Wqg0MeXy/xQWo7nuWZnr9n4aIl5nJz+0se7No2w7UCuZTcZuY+C74vXN9+asJ4QEQL
         pvMCfuo3EPQzelB+37vKLxpt01WRPzWOC+aC8qIqXhzplLRI8IMSYvMs+Ri5+FoI+Vfb
         af+m1b9f6kwhRB2CGK5aiUSb5L/Vh8x+Or8rORfZt2SN9jBFNwasBGDFKSYOlVlTcgby
         TbIB5mETg9Ka9gCVCwyt34mCqHe7lIA+pRw/QLwzifI6FSLmLSoIyfC/CJQJ55/7xFdM
         0BPRHGyDnAyPtyj9bzOmg1d7S5p6UXKvjJc5RgSpfFfO9kOZ6EL7MbiCVm1LJplHA+aU
         VYCg==
X-Forwarded-Encrypted: i=1; AL+hErHyMvjWUb8BVOEZ/eEwKFDUvIBEv57ZRd5rzVk7eM/EBtkBbyD0NlGTDnIIPdEci3Vw29QM5V/VpLopG68jgQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ETVzxvcs3uZTDB1ZdwvxIddPaPWm0vx/jfv4mVfBuMza88BjX
	sT0SokkSoSep7uMJV7x49DkPGAQMFH1tRhleWALAoLObFvtoD3Tyis/37gYrNwh9/UuPCr0/j0I
	4PE7WrAwct1sNoBJNSz8mBzWsAvJ59a8=
X-Gm-Gg: AZFdTZco+GEwHtKc/K64063Un7vIYlvR2ZnSt8wvdEAv54trpymNVWYbTJYYAqO+S1s
	T15cvwzhUza5I6Hi1HhT0pPjV2qQUyi1x3UE0ly/tmx7OFM1ygFMchelHdOvzT78gb+PGbavogu
	kIOGelOqA+49yrBqGkHqAvBj0K1hj522FxosMBPGx9wGo0Q4PPd28k5CW60Eal3fK0/fJOQMYL0
	YPyBgP+vEocewBKnxDD0J7g5kQqdVLAUvi4EX7LaI+ReS0d+Sr6Qw+VGXfLiFxboD39ob/miQEi
	K0cbdiikphqL5WKbLsdKV/8F0hMiqjvYzF/2/Ind9wS4k3vnUeQdSKZOnf3ER/TDgkQpFnyKr1x
	NQ3s8ET0quq/pQIybmgi1nFPuPzM8Ui9wN6j4TNdjMCQB3ZCk5qVTu4oKl7dvitIn4vH7cCLZCw
	0gln/iGKNIKo9w9xjJMuazC3BumubIz0v4DMNF6NG+FgUeM0vqOQzmlXEjH/99m3tABXYwvc1kY
	ZDao/goHTSdW5RzOnka9W0DFksfg8jCMg3CeRcz0Pn1QGy+Tla7ugINGrLoYCadLy7wmf1IyYcs
	eYbpxs85/eAd4/l9LQ==
X-Received: by 2002:a05:6512:3b86:b0:5c0:da9:407b with SMTP id
 2adb3069b0e04-5c37b2b31dfmr515528e87.5.1796295169118; Thu, 03 Dec 2026
 02:52:49 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-rust-x86-rethunk-rebuilds-v2-1-ea701ba5400f@weissschuh.net>
In-Reply-To: <20261201-rust-x86-rethunk-rebuilds-v2-1-ea701ba5400f@weissschuh.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 11:52:37 +0100
X-Gm-Features: Aa3M54qxmUiUf_d24KT64s8eU-wNTy5bLKzrXIFineK4dM7jQAPROWcrPoMLKK4
Message-ID: <CANiq72=tNpecNcTgYGE5+nn9zM7z9JiZBsPUGQ3Do6k2FX-QEQ@mail.gmail.com>
Subject: Re: [PATCH v2] x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in
 recursive kbuild
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:38=E2=80=AFPM Thomas Wei=C3=9Fschuh <linux@weisss=
chuh.net> wrote:
>
> Currently the initial modificiation of REPTOLINE_RUSTFLAGS is an append.
> There is no initial (re)set of the value.
>
> When kbuild is invoked recursively, for example through a top-level
> `make pacman-pkg` invocation, then the inner instance of kbuild will
> inherit the value from the outer one and append the same values again.
>
> Switching between recursive and non-recursive invocations of kbuild in
> the same build tree changes the Rust compilation command line and Rust
> code is rebuilt. While this is harmless, it is slow and unnecessary.
>
> Replace the initial append operation with a regular assignment. This
> avoids the duplicated values in a recursive kbuild invocation and
> therefore also the spurious rebuilds.
>
> RETPOLINE_CFLAGS is not affected as it is always reset to a fixed value
> further up in the Makefile.
>
> Fixes: d7868550d573 ("x86/rust: support MITIGATION_RETHUNK")
> Fixes: 1eaa31fa4112 ("x86/rust: use `-Zindirect-branch-cs-prefix` for RET=
POLINE builds")
> Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>

Applied to `rust-fixes` -- thanks everyone!

    [ Since commit 1eaa31fa4112 ("x86/rust: use `-Zindirect-branch-cs-prefi=
x`
      for RETPOLINE builds"), this is not harmless anymore: for Rust < 1.91=
.0,
      the duplicated flag is `-Zllvm_module_flag`, which breaks recursive
      builds with `CONFIG_RUST_INLINE_HELPERS=3Dy`.

      For reference, the error looks like:

        module flag identifiers must be unique (or of 'require' type)
        !"indirect_branch_cs_prefix"
        llvm-link: error: linked module is broken!
        make[2]: *** [rust/Makefile:806: rust/kernel.o] Error 1

          - Miguel ]

    [ Reworded for typos. - Miguel ]

(I reworded for typos because one was in the identifier name; though a
Git grep would have found the other one).

Cheers,
Miguel
