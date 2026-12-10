Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904039;
	b=onJbuRgijxpLDgniyLd9R+l9gzEkKB+7d4HG360XuF/ZhQEtQZwuAv0WgfsTsZ8SX82B
	 kM5qjJPd5Met/TX+URA94xYJKoHkjXjExBdMKkFL+kWTVhfENUAHMDFlzO9MxqWioUYAm
	 z3Z4nWwU462k7ZfgxvK3oiwtp0oro2Hz4MZ4xK9QiAnLymAvzoMpD4np4enh1JPtj69TR
	 GsQ70v5Kd2Vs7YV3rAK8vHzZHEnHdJWkem57u6sRNvZuNrXNo6otLs+mKYSNIf5JZ0z2K
	 3Xmz026WHXa4AbKVwpBGZmjDYuKN/r+0mcUDp72ew82vgSgoJ7FzyITRWMJ1khyRGhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XTbuXB+ewcS3SOkPcv6YaaWyeAfKf36rxFxG4qAYqZI=;
	b=1RPKewwrDwMC8elSV/PZ6WBYxpiPa1Qf9E0EzwRdR/hRuRLdiXbjOrH8hZTX7Ule44wR
	 EiecqU/OS/xtjwOMh+KHa5I6sEsyrb9B2nji/G71+F6+0o7gkUfGCsMcDowCUJHrxZzsI
	 /6V1UFyjAOPUyliz6WYhQixJ8jjeRVuHHb0329+qpnA+HGCfVIMM9NHdmA6L9Mi5gu8Mv
	 YiD29XRTUO1+Uo13TlyR9a07LbtOML60jGydSigJJdJKUCMMw4AyAWQhmifEYKHCu10v6
	 YXpFLW9Abzi6cH3Pgb2fK9v72p+ndJtVLOGBrNyuQS3i3xCwE7YAIE/jbO3aeQ9ZLjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvGTSD7U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB5D606A31A
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 12:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvGTSD7U
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8643070b8d8so284788a34.1
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 04:00:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904037; cv=none;
        d=google.com; s=arc-20260327;
        b=WOX2kxfb6MgG8iapQbg+omLlPAbAFMGLfbtfM7EfIBUKY3iWMa3sFH9XK6lcQcRhPk
         BzaNpywqqVmwopcCANhmnXC3NWC9ow9ELvrFKsnLTaBZGiJXr56bDEYRaRvg+Tfb4YIj
         8P7Af6XP43iHf83BBs0ys7sE1teVW9oDQ8qWtpD7yZ4PMMvMHMYMzvrdLyvO99JKURPF
         nGaRUr/0k3QO9jMmh9xwrq0T/Drh8XaXUlhpEqHsHq5XeA7GqsAMD9eYrJPFATpHf1MX
         LYi7WkGlKrZZiOU6cjMrKfgMA6xmAlm1X2CNZrdHZgbNwuNzV9NS/bsAbXwyIHbxSqZI
         X4WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XTbuXB+ewcS3SOkPcv6YaaWyeAfKf36rxFxG4qAYqZI=;
        fh=LFzdyJ1S3FpV3xwIUzgwuIVTkKPK+O5aBkJGG/WgMQg=;
        b=Fd08xnTs6nshoPlQ1HhYA+/eaGrNtsK8NVfQB28YPpGVGnVGI5XvOjObSv9FxULKKY
         IGqBKTdNDygbZkk3heviV6IqsoWgaC1FqA9pYnx63JWbYsCwEcj/sbD50MI2dpW3quGF
         11hk3jTNwOg9ofMyMHiYhJpQ7SlqvqcVXfkIXz/ojvT5Z6mhIdwZ1a5AD8rvYw9wqgav
         /PJ8k5jH3QPQQfKAaoVAHnwp1w7Bh1gyDestkrMxSv6L/MevQBtxCFjpjVDncQhP4DNm
         wptve93TkNwAtE7QoNWFDrAcu5E4/4MUFaFQWgMmf93KHZV6vwuFNCWebZq+Yon1pvlo
         f21Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904037; x=1797508837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XTbuXB+ewcS3SOkPcv6YaaWyeAfKf36rxFxG4qAYqZI=;
        b=vvGTSD7UEZ4dusb1SsIyMFuuzadnk+DODUuFMAZ36/5Oz1c4fbZmVA8hPe0RuUmmHP
         Pts/B1zs3fCqhjnykf1AtoRIx/x87SPWgdq15h8IbTn8p4Uv2tg+OEdQ8XqiAa/G1hbW
         ttf6Jp3KIWrD1Khh9tPDZmfjLtpqmKxCfKtcumnhWmU6Ei9EzkghaaQ8sQGy+YihoMwd
         U3gT1bqExQHEwGSzfqSIOal77WRbTEPLCSnEuhN6sBFr/qhjzBrvbHYs8sKvRREGJxEG
         Xcqo6v3tN2eQuSVvW3cgvCp+wJovRdg1a+i19qUWbEJtf+blsNW5wkeGxNGzgzdhoN8q
         9rqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904037; x=1797508837;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XTbuXB+ewcS3SOkPcv6YaaWyeAfKf36rxFxG4qAYqZI=;
        b=jORCSFm7Jjn97Fi6NRh3RxRh+gNMNeUEhaOlTvvBzim8vl8x8NPF6QD2GbU2PLvJ3i
         BnW+wuS7Q+lO7t5QX+bJ8gY7ZDsK5/uibAluxlb9qxM42hTM8sLfcOECvgDCO2ZFLApU
         pepUOE/Zij1Vr1yMFf+C68+wGsa7JP24Nfmy20nJ1aOw+9Qw44LK3NGAucq/xND9q4qL
         M6FNQ/57h9YmXbO3cW+j0+w1B2ICnMoZNQj8RN54uJvbjrVpJpxKULRpQjeuN8d1opdw
         HVnUjI0TRwaWvsM7af26/X9KwlQJ12J42NurXLMVpP4Pu6gGOP2COeW4cYLTcBk+HioA
         Tyjw==
X-Forwarded-Encrypted: i=1; AL+hErHLTVsGwPlLXg5SoyOGZoOY+mbT7VIbvUimO1+2FMsiHdn1sDvticeYLBL3cu2p/u1lMn8wi83Ou8AmvjJxOg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/NEi6px3pDY1O4xF6LyJ9h5lQdctTqGnu9wQpf0nScZ5jnJGNy
	o5RbSg12dk5Wx67JLYfJHhLk8+2RghNnsilH7CD4rGAGEVaRISS/2Q2/dQBWY0EPKZkGO88uz7J
	tUU3uX8xaH7tbtSK3LBlzjp3Drb35ZDY=
X-Gm-Gg: AZFdTZfwXH2dmp9TmvTIsoO+m/kYXfEuCILaLMQsk6RVjqpV28lGqJXgz2dyVG+2en9
	uGhn36yZW4MPGyFAfUHS+HJ1YLilrViHz3x5omA8u4DkjWB20iQ3fxdIdNw38TrMWt2c9FjPBXo
	0FAm4Iy9BE6YxdHwo1p4cIYo19ZiOwrFTgX/IYd54Sh8ngjUeIkrbBwud+o/tPkuzwNHUCxIBsR
	Sccoa7udbCL/sb38RawuyJN7hPvZbg2gMun6HKNY6mA1u7VCBGfOPEYrzZeflrb3AUn/+jj5SfB
	Ufw8rRgEyvByBwz47X54taHRP0oY5oC1hSaWuos7n5NBeUnXfXjhKyWs36YoydpaB9u+ZvZ9NNr
	ECSouPrmTm49nPGfgnLwDzOF+ZJdMVaZtv8hkdZ2Mnzo8LYVuLWPOoWYbpLa1epI7ChHepLcKSe
	q4cReuo63Fh+pSw4pORsh3CvCInJy4zT7r8EEga0YdqV87S/liEfg+g5kp1z+yKnpi3F/5254yL
	1zZAGnjaV3/ZL5Djyzim50DxXko9VM5+wBWilhqrGwmLqHHp1ZXug3hkthOO4wftyTbjk0UYw==
X-Received: by 2002:a05:6830:6c08:b0:7e9:d593:896f with SMTP id
 46e09a7af769-86444321fd4mr5769869a34.1.1796904037379; Thu, 10 Dec 2026
 04:00:37 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261104231007.1240323-1-tomo@flapping.org>
In-Reply-To: <20261104231007.1240323-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 13:00:22 +0100
X-Gm-Features: Aa3M54rJcVlK06SOgDMudszD-B3LlWFZ3fokSpTRHyvlbasMWnUaAdGJTGQxDog
Message-ID: <CANiq72kWFmqE10DcpPVn4Gbny=5hjrfuRrga0dpU5Wi+dYEDfQ@mail.gmail.com>
Subject: Re: [PATCH v5] rust: compiler_builtins: Fix silent trap in prohibited intrinsics
To: FUJITA Tomonori <tomo@flapping.org>
Cc: ojeda@kernel.org, a.hindborg@kernel.org, acourbot@nvidia.com, 
	aliceryhl@google.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	jpoimboe@kernel.org, lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, 
	work@onurozkan.dev, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 5, 2026 at 12:10=E2=80=AFAM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> When core calls one of the stubs for builtins that should not be used,
> the stub runs a trap instruction that prints no message, and the Oops
> shows a wrong name. For example, when __rust__udivti3() is called on
> x86_64, the Oops shows:
>
>   Oops: invalid opcode: 0000 [#1] SMP
>   RIP: 0010:__rust__adddf3+0x0/0x10
>
> The stubs call panic!(), but since Rust 1.79, rustc converts calls to
> panic!() in a `#![compiler_builtins]` crate into
> core::intrinsics::abort(), i.e. a trap that prints no message [1][2].
> In addition, all the stubs have the same code, so LLVM merges them into
> one function.
>
> Move the stubs to a new small crate, core_builtins, where panic!() works
> as usual. Add the name of each stub to the panic message, so the stubs
> are no longer merged:
>
>   rust_kernel: panicked at rust/core_builtins.rs:64:1:
>   __udivti3 called: `u128` should not be used
>   kernel BUG at rust/helpers/bug.c:7!
>
> Weaken the stubs in core_builtins.o, as was done in compiler_builtins.o.
> Otherwise objtool treats them as noreturn functions and warns.
>
> compiler_builtins.rs is now empty, but the crate is still needed because
> rustc requires a `#![compiler_builtins]` crate. Remove the weakening of
> compiler_builtins.o, as it has no symbols now.
>
> Link: https://github.com/rust-lang/rust/pull/122580 [1]
> Link: https://github.com/rust-lang/rust/issues/165399 [2]
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Applied to `rust-next` -- thanks everyone!

    [ Since commit 73bdf8773de4 ("kbuild: rust: disable function merging
      unconditionally"), LLVM does not merge the stubs anymore, so the Oops
      already shows the right name, but the trap still prints no message.

        - Miguel ]

    [ Added `rustdoc` and `rust-analyzer` support for `core_builtins`. Adde=
d
      angle brackets to the URLs to avoid `rustdoc` warnings. - Miguel ]

Cheers,
Miguel
