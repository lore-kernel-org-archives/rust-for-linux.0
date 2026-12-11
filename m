Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993692;
	b=oq71oYBbUUuZ7BJ0MXAkKdBD1qqQuKdaTJsgopKcpfAiID8zciJhVOlvwcZpmvWjHa27
	 JKRR2bcRtBAf1RH+YQeaG0G8Nwmx+n7TCKw6jw/kaL7gni0UnPLa72VMiauv35883U0++
	 ykBC3Mhv29vMvZlMMjXuqMzNUOBvmlCIt7RUFFgYQDq9LGqeIESSeOjyBg64QLxr+xL1T
	 Cw6DaMzXEoGCtQgplqWuAsUMcrg4dqGzWF8+ybd7y/JGCNcQmXJp1jN4eVoReyY2ZIvbx
	 0Ou6tjQHU/Lxl0Olyma8wdPI7YNDhs9sze1eiqcYG0gt4Qkti12vAOZiymlSwYBApDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9DpRPDlicQu4IBW127iymopVf/8C2qgrbR2qsFdzA7c=;
	b=tLu9jRJoJ2uqsqPcoDJiGPNv+jGth70fFt0yhBvk1aMUTLO7fRZzgs3nGFfgKzAyzxCk
	 1Tx0NIugYaao+NnJDZ3vSOh/rDE5myD1tDu8yWan+j1rV9XjNR/qLUBo26xpLoYZ7wdae
	 ks14RnA0fYB1dn17Xf1GhxLgOEfiF8Sotoi8UXEeSDbJt/HRhlhDb+9UMgoK5aM/zR6QN
	 WIca2IwmT3hBvCE3xRxBB2Nkhf6KrPWdcSt3o8t1xp20Sm5HHqP5O1iaYD516jlKsIC+N
	 LiPY1Hv3ytoTf+OkHb6v9EsZ5T6f5xy2sOUWH3uT51FUlwoIPToOrbuBCRsRJWsFMrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n/tz4Lfg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84304606A31A
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 12:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84304606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n/tz4Lfg
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5be4716d76fso73826e87.2
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 04:54:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993691; cv=none;
        d=google.com; s=arc-20260327;
        b=aBLcMRkwcuQAxZVvp+D3Z6jAPBSbBBplq5dEO4yZQjPq835cqisB6W1FMUrQGxSq8D
         2i4+W3t6FT/ZRUwdD0kLZWjDkbGAk67gQ1Hvy1ra3r4Plr5C4pKIbj42ZKLssbTwpKnq
         5CerjrJXHRsxA+8vAoxoKS1l2rGyAar8JveAra4axUOvgZ9/q4YxFGcy45q29XYQjeXb
         0eNJtFYbR7s5jCjraB0ex+FprSTp8PSJRHeq/HQI/EuGmjIlKIOY633GK+fpR7LdDvot
         ZzMt4IECr9qurTxxwqMTaOAg166JOnh6+gBanEFj12wuIB58MHrTuRSuawoktobPj7tD
         Ah0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9DpRPDlicQu4IBW127iymopVf/8C2qgrbR2qsFdzA7c=;
        fh=imPWvQlZDEYTFngppoc/AY05o4lAjGjgjk1zq88mdDs=;
        b=If+CtC6souisIw5m8piKBYQtlUklq/APHkhD/eEOhmmRNJWWO+GkCi7gbSVtN2BOhU
         ghoiCJP7oqJARas3qbkiVowTLQAnKKnApj9/YnY3+UnehSvVTpPH/HYerAKUQrv/Wltg
         hTT4IZbDpINuhRccPVL3YulRnbZf73tlu3mJOmK3zf5FBXwk6nGch6fREZJPYi3U+OZo
         ss3mii4/j1bWlk2gI/rNsM4AoKDjCSiLNJxRD0hGRyti3Yc+pNH9aFXb9rNff+XfNrky
         UleBOv7AM5tDpZPP8P0skQWi4Vj/HiIl5A7zLLWlkjL5S+uQiHxOsVrcB8hrB+rkp1it
         B75A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993691; x=1797598491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9DpRPDlicQu4IBW127iymopVf/8C2qgrbR2qsFdzA7c=;
        b=n/tz4LfgQ3cN0TdPZQMLrtP3GkEP/yUiILt1T8GfVXmO5Nhf3koXKtPGvMGoMir4FR
         eHi8dH7GHudWZvVY6EX4B/ls0GvJLBGMdbpTxj12GTNhGpxyhZfMsuceJMf6uIN+XoUl
         0hZXT2fyHaOHCT8imrO2iVDw1GBzAmIEgUtnFqqBQiFO9Zq5uDRzAiKj5pUdyToosYNf
         kb8T/IUn7145TRu0fQAgJl0sR4QCzzDR1kZV4Ekkz+XKFDuAz94s02+Q75QnFC87p8WC
         N2RAAS0QdZ1/spFcrK264YZhHTOacuNIuLX7gyAUveXrfwlf55y07Gc5+j3P2zA1oN53
         YYag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993691; x=1797598491;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9DpRPDlicQu4IBW127iymopVf/8C2qgrbR2qsFdzA7c=;
        b=PbULOCsLCdjOzDO1YV4fQh7V4vv4MPluHFlRn00itG+ILhlz+Jx0R4Wyalvj2wUDS9
         xFkrHmVEV/3tb+NVwAdUYyHeOj+IreQldSFbHwnsvYyhwj5+HosRWjkdSpzQIZqWBme7
         Hy97fleKvjY6Fr/UVeFDwX5/cg+vxPbb2vyQvePnMNiTWWUOiGVMicx/9un+ukuvqqGD
         TloTBhsq/TvxmorWobdASe7ZkgSzBhMQj37S572PkS02olkZYgDKN3TKvAs+d+PgtVND
         u8Tdp9IMBDABjdYynyU7xTnSHaKDyTy+L3m6lXkie0k2xKGGdxkG78B3bcIl0V2e+j1M
         EY2g==
X-Forwarded-Encrypted: i=1; AL+hErFQVXGGPtwd58W4PAQGxJrDIhK7UYolrgIYxB0ZY8EWEcKg+zJ+3eS2i7Cd143KNGNq+7AQjzoJYa7+Pckf9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJyEToT9C3RH0vh6UMV0dtVd0bvFYtR/9N80+4YtZ4VtKPjwAg
	iEfPvW/mOBBpPBEYMWLzwnQ+dIpEVt0ICO4sWqju8JS7hzsWc9WIBkM0tPj9EfnuZ5Nwh2hSfrP
	675WMX1G4GXvi2NeSfXpjcIyTHIx3dxA=
X-Gm-Gg: AZFdTZeuEgyz00IU3JNmHODdfqWL954slEEOvVWY90U4A2w2VpLY4XUBR4Eg24OgHQS
	hw1Mx/ncZVDeHVHARZjrF/ccg48t/HCzqn2g2lZp9gce2j9kTv10VY9CEze8DOblqgGtZAc47h/
	Bn3RXCi9VXCKwB1TUik4tGOnHrnKgjt1RmVgwLNJjVZoVfd2WXf5soDMa4mME6kAyemNf8G0WDu
	m2VY8XlyOHG7WE+k8Q+GbGjnCf85wqZew97gZhZrd8Vcxr3d/2zSBz40GpNPa7AuzAvNlQ2sKgo
	S4z71B5/U0+iiVPkWoWEgdLlg4OvO2rQFtyTLaHzxkSGKjg8O6NPChcAupKDKnDcYTgbyAPdmHG
	ysIOufDgaNq0gCndt7Nb4xTe+5bODnGdMkhipSzW7BPF+h58TfPnnD6Osid0aQ+VCLy/D2RhzEN
	fakUxwoT5IRLqjzUaphPS3it3OGyT5c2xPYFT4y8ZELlGaaDyTurq3hIibMw63amomdj6w3+pRm
	hPi+yyetkvaeH9wF7HnGTshHAjk2p+SP1wnP25qn3SlmXd6oW4KSITvIjraeu98bILG4g47
X-Received: by 2002:a05:6512:340c:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c50de59d5cmr421682e87.2.1796993690509; Fri, 11 Dec 2026
 04:54:50 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016162446.121509-1-ojeda@kernel.org>
In-Reply-To: <20261016162446.121509-1-ojeda@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 13:54:38 +0100
X-Gm-Features: Aa3M54o6GdPuHd8J1-hMIXtEVEpKOW3sQF8SNhGjrSmXUe_OzF9PffGGng0uPRI
Message-ID: <CANiq72m7r22K46AWHR3XbYdKP+cd0vE7RCQt40YnN8k7KP70sQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] rust: std_vendor: add `likely()`, `unlikely()` and `cold_path()`
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Oct 16, 2026 at 6:24=E2=80=AFPM Miguel Ojeda <ojeda@kernel.org> wro=
te:
>
> `{un,}likely()` are commonly used macros on the C side -- there are
> more than 25k occurrences in the tree. Rust is likely going to provide
> functions (not macros) for the same purpose: `core::hint::{un,}likely()`.
> Currently they are unstable under `feature(likely_unlikely)` [1].
>
> For instance, given:
>
>     fn f1(a: i32) -> i32 {
>         if a < 0 {
>             return 123;
>         }
>
>         42
>     }
>
>     fn f2(a: i32) -> i32 {
>         if likely(a < 0) {
>             return 124;
>         }
>
>         42
>     }
>
>     fn f3(a: i32) -> i32 {
>         if unlikely(a < 0) {
>             return 125;
>         }
>
>         42
>     }
>
> LLVM emits code equivalent to the one it would for similar C functions:
>
>     f1:
>             test   %edi,%edi
>             mov    $0x7b,%ecx
>             mov    $0x2a,%eax
>             cmovs  %ecx,%eax
>             ret
>
>     f2:
>             mov    $0x7c,%eax
>             test   %edi,%edi
>         /-- jns    <f2+0xa>
>         |   ret
>         \-> mov    $0x2a,%eax
>             ret
>
>     f3:
>             mov    $0x2a,%eax
>             test   %edi,%edi
>         /-- js     <f3+0xa>
>         |   ret
>         \-> mov    $0x7d,%eax
>             ret
>
> Thus vendor (essentially) the `core` library code to provide the same
> API (so that we may use `core`'s directly in the future).
>
> We do so by implementing `{un,}likely()` like `core`'s `intrinsics` do
> (to save a layer) and based on calling our own `cold_path()` instead of
> using `core`'s (which is stable since 1.95.0 [2][3]).
>
> It turns out that simply using `#[cold]` to emulate `cold_path()`,
> suggested by Gary [4], works in the cases I tested across all supported
> versions so far, so we can avoid the complexity of having one more Kconfi=
g
> and conditionally enabling the feature in callers (since `cold_path()`
> was added in Rust 1.86.0 [5]).
>
> We could optionally call `cold_path()` for Rust >=3D 1.86.0 within our ow=
n
> `cold_path()`, but it seems that it is not needed, and anyway since Rust
> 1.98.0 `cold_path()` is itself `#[cold]` so that it works even if the
> MIR inliner can't inline it [6].
>
> Even if we find that it is not optimal in some cases, it can be improved,
> and meanwhile we will have the means to annotate these cases already.
>
> Apart from that, the only differences with `core`'s version are the
> usual changes (`pr_*!` calls and their `\n`, imports, attributes, lint
> cleanup), plus a fix for a polarity typo (I sent a fix upstream [7])
> and removal of unneeded code documentation.
>
> In addition, add them to the prelude (inlined, so that the documentation
> is rendered at least there, until we can use `core`'s).
>
> Link: https://github.com/rust-lang/rust/issues/151619 [1]
> Link: https://github.com/rust-lang/rust/issues/136873 [2]
> Link: https://github.com/rust-lang/rust/pull/151576 [3]
> Link: https://lore.kernel.org/rust-for-linux/DGA6GUR58QJ7.1XZZ0P4VZNW86@g=
aryguo.net/ [4]
> Link: https://github.com/rust-lang/rust/pull/133695 [5]
> Link: https://github.com/rust-lang/rust/pull/156863 [6]
> Link: https://github.com/rust-lang/rust/pull/164374 [7]
> Assisted-by: LLM
> Signed-off-by: Miguel Ojeda <ojeda@kernel.org>

Applied (both of them) to `rust-next` -- thanks everyone!

    [ The fix [7] has landed for Rust 1.101.0 (expected 2026-12-24). - Migu=
el ]

    [ Rebased on top of the `warn_on_once!` support, which means the hint
      applies to it as well. - Miguel ]

Cheers,
Miguel
