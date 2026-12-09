Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796805143;
	b=v1i1N0OU6VSGViche1/WlsggukuLT1jl6WLsdK3o4lMQKBZiAvtkwEVg92G2mdQ26lLZ
	 jCde4dhevokphfLlFanJpZUYQYKA9GTsWfqUq5NmufG9jGfHG5Z/HfHIDl9vMO+dpULWf
	 OaOFPlfSrWT/zWDEEz4xjFW1zp5jyl7XGMhCL3a9dFwM/5ngLijJwzlXmxGfuWLdRkGEV
	 9wwkWm8OYO4KH06AEPmMJ0nuYjXfRzUhi7Ov0+wASiJQh10bag4que6P9azMFngCufDXG
	 bbCUbpgg6o3aVwfWDNCFEAeh2S3cLQQXvvVDbY9HYLvnwBBcyyuqpjdBivV9E0hM7fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LeAXL/aG7VroPM8Cx0EJDHQJFKuQCPue4niLkHWcTac=;
	b=X8teBRpyAMwDyKvEJN7K7SeLSHTbpv+EmL9yWgg3Fh5KYn4T41HmDgplUXYKrsW/sw+o
	 f5aOIku+gH+HwvA3ztud38ePdgOhfiLmGNxv1hDrg7j5tHztkZNfXmGaUbVpb+7JKEJXN
	 ynfNBaiIyhcZ5glsd/+UI4fcEautR6ICUOCErisGBLJyGKYMZkUqouCCZcQVukLOMwrUT
	 v6aZcJzDOiy3zRO9AN0VQJ+8mly5UIQXxc51ZDZaYXPInEA9Jer83wF1JSRWIH5XkkWoB
	 OZNe5K1NLcA9x99bWF4BBBely7F4ych0C4zNJBEp7rnrz0BUdtgFmZ8D3yTHotVASIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o/UaPQKa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CA9606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 08:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/UaPQKa
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94a7badcc59so71600885a.2
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 00:32:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796805142; cv=none;
        d=google.com; s=arc-20260327;
        b=UxJw6D/eVN/+Nh/YZxhdRXTkurIrmv+5yC9VEj0vK5DvEhaWLacEtrFYzMm/Oq6APw
         3ZlOvQ+8Od6GTsnR25BPbujmpLOgzuAc4aovQquBKpE+oMptz9JNVEc76vQt6UCB8Put
         amPREODk4WTVP9fWwzF2ihY0CwATKS0rI+FdqBVoMCSSIW7EjsvDJ7S/xe9DgqqLgHDj
         YEygohZFRTIDnsOuVaAnGshUEK3S8ixyXliZypPFChh5f8LCs4TM1jvqaGLWrgLSrwnX
         kb84qMF3HHM+19OGTEbGk+OaUdyhQ8y69eXQSQV6pJDybOBIQx21x1FJF1Lv7cnHKKyk
         Et3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LeAXL/aG7VroPM8Cx0EJDHQJFKuQCPue4niLkHWcTac=;
        fh=EPoF6J6lZ/bKmoSPq85DDMEEFLSG059f5R5ICyNpytQ=;
        b=m0OAZADs6Mq3eXx7/GGWRjyVmpIXKYBREmeyxwvB55UdutesrAY7rbDe3bez6oYeRx
         s5/a8A99uiiwgEWco9/21h+ZpsoIPwHI5l/a8K+1RlawGucSq0JhCiG2IFBUSf5hnb9+
         I9JdIt6wI5+5bCPP8bde+caO3W5UB2nI8vOA+DlMLm4abrJJskFsR6eoRrpPtqfRYchi
         dNbokdax0Kst8T82SqlWhAbbrc0azd9Sd6+LqT9lRSAR/xttYaWrywYQ83Orp7YSjYl+
         Ii6LAXcXLiZEwPr9X4B39Jv3Cec79lt5IjxlCfTAYHHMm+LeQFzchlAxBK4A1mYNa/Nd
         ViDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805142; x=1797409942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LeAXL/aG7VroPM8Cx0EJDHQJFKuQCPue4niLkHWcTac=;
        b=o/UaPQKalyAIgohuccaucIEFTK5HhwKBBnOgXy9XeFaTeYCSu/ArbWn7S/W47cZgId
         7BuhkO+sxwyyt3H55347xO5NakNP1eYMgjJhwnyr+SDL/sRui5kcFrlGNXZ3M1nZ0mff
         6kaTgTsAz/ZPOytZI83oPZtGM3M270DKSzv64ma/5wZ+Da0cO8LGHCVpVg0snmLW23md
         MjiwobjnpnMr5cU6GTRmi0Nl7GzO0c9VSDbW5o0bZjkpb+0QD8lDslwsi582ZUIrUw/N
         Tr1qjt4/0JMSju/W1xy0rq4G1GdFIPebgxr5NZN6oKjQvwy0j5oXdGwbHE6HaIjsiXSz
         EMQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805142; x=1797409942;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LeAXL/aG7VroPM8Cx0EJDHQJFKuQCPue4niLkHWcTac=;
        b=FV7OXBlfn0Syk/L3gU8oWqBmr+6LjzoMnDr+NQGsriAV7ADZoe9rT2yo2zZB11PhDv
         FoFKykzOVsgt5GNF/rv4MhPqMrWa4Ww/OfGnJoY+AMUNbH3glPgoNsA8eGnWCgs83QPF
         CbkZsSKs5effiPYH/Dpo086jQgv1LA7fP/9rBKYgCePZ92ofrSCjfAzRqi05Ds2BwT8I
         ENKPP/xWC6udv3gZo0BQK+xq6jwoUx9km8RTbtqgl6lYkQrmcaxoWBA8jRv38Lrk+Sh3
         qNEMfsOv6l9R5mdruQ2D/YvkJTOechbaSMlwgBbDz5vxU0v9guTfoyHt2rx+RwPdNk60
         8lJw==
X-Forwarded-Encrypted: i=1; AL+hErFOms53BlLEQ+d0nV/B4lhyXxiDp5qSN//eK22p1YiI7tdFYUNVNho2rophNpDheDdNRivchU1SrL2i+nRQWQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/YeGPlPuJT0ypsWc0nCH1RzaODj3wRurXah3wrjaHoOjyuZq6l
	lzyQT7K2LOIOFLVnC5I36W8hvdecnfJE/H9MiHRC1N1iMmTg6ZXtU39edzMNTjSR1GoO2VnxWzw
	2gBcC0isHLsaXTTDhQl4Rnj4HWttnsU7n5QxsJCo=
X-Gm-Gg: AZFdTZdeJn5qA7Yi1Hat9+DBbWKtkjXayEc320MNpa1yBgWf5Fo9l9MEg6NhIRYXzrK
	BcCHEGwC4OT5U2lndhBklLN1Zh5pND56ptLVGP2g+z6oCMyPMOqijDeq/nYKKW4NMinGd+dLn9y
	Tkdn0Eqxg2AcTYIfK/1BoWMlYoo4jct9jqKRmA9A117uM/N5xvQqFKD5q2mgO4Nv1Z9vO19QcjD
	HiaDjdkVmUFdrR84DaL2981PNWjhhP6vJ57rstWf67UailO2kRK9dKxMLZ6D28SZ3Au9tBGBuMT
	eyOZYwgat2DlSjXDG+Op/8gSY954olv5JT9LE6wAhMCtuLCRQpQmOS+fiXZUYOhUz4ZqVzWSe/4
	R4j8QpU5hhKSsyZxFh9JmkzT4qIJuZtbXLJeo
X-Received: by 2002:a05:620a:1a2a:b0:949:5c62:e77e with SMTP id
 af79cd13be357-94ac2e4a47amr358502785a.14.1796805141965; Wed, 09 Dec 2026
 00:32:21 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208221032.3473486-1-tomo@flapping.org> <20261208221032.3473486-2-tomo@flapping.org>
In-Reply-To: <20261208221032.3473486-2-tomo@flapping.org>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Wed, 9 Dec 2026 10:32:11 +0200
X-Gm-Features: Aa3M54puhOP3R1HtiEkyQuVm0z_ySOHk_Fg9UmxEvJNO6gXggJcmZPww1WI9pZs
Message-ID: <CA+YDrKDr006uADzN+EHsJRVfV4tnjWATkf70MZHw8tuVPnScBA@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] rust: bug: make warn_flags! take a once flag
To: FUJITA Tomonori <tomo@flapping.org>
Cc: aliceryhl@google.com, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

=D1=81=D1=80, 9 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 00:10, FUJI=
TA Tomonori <tomo@flapping.org>:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> Prepare for warn_on_once!, the Rust version of C WARN_ON_ONCE().
>
> warn_flags! now takes a bool for "once" instead of bug flags. The once
> state is kept as C does:
>
> - When warn_flags! uses the bug table, set BUGFLAG_ONCE in the bug
>   entry. warn_bugflags(), which replaces bugflag_taint(), builds the
>   flags.
>
> - Otherwise (UML, ARM and LoongArch), use do_once_lite!. A
>   WARN_ON_ONCE() C helper does not work. The helper would have only one
>   once state, and all Rust callers would share it. After one Rust caller
>   warns, no other Rust caller would warn.
>
> warn_on! passes false, so its behavior does not change.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> ---
>  rust/kernel/bug.rs | 51 ++++++++++++++++++++++++++++++----------------
>  1 file changed, 33 insertions(+), 18 deletions(-)
>
> diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
> index 3b40b0bd37b5..6ca323051dba 100644
> --- a/rust/kernel/bug.rs
> +++ b/rust/kernel/bug.rs
> @@ -6,14 +6,28 @@
>  //!
>  //! C header: [`include/asm-generic/bug.h`](srctree/include/asm-generic/=
bug.h)
>
> +#[doc(hidden)]
> +#[cfg(not(testlib))]
> +#[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG=
_ARM)))]
> +pub const fn warn_bugflags(once: bool) -> u32 {
> +    // Same as `BUGFLAG_WARNING | BUGFLAG_TAINT(TAINT_WARN)` in C.
> +    let flags =3D bindings::BUGFLAG_WARNING | (bindings::TAINT_WARN << 8=
);
> +
> +    if once {
> +        flags | bindings::BUGFLAG_ONCE
> +    } else {
> +        flags
> +    }
> +}
> +
>  #[macro_export]
>  #[doc(hidden)]
>  #[cfg(not(testlib))]
>  #[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG=
_ARM)))]
>  #[cfg(CONFIG_DEBUG_BUGVERBOSE)]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> -        const FLAGS: u32 =3D $crate::bindings::BUGFLAG_WARNING | $flags;
> +    ($file:expr, $once:expr) =3D> {
> +        const FLAGS: u32 =3D $crate::bug::warn_bugflags($once);
>          const _FILE: &[u8] =3D $file.as_bytes();
>          // Plus one for null-terminator.
>          static FILE: [u8; _FILE.len() + 1] =3D {
> @@ -52,8 +66,8 @@ macro_rules! warn_flags {
>  #[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG=
_ARM)))]
>  #[cfg(not(CONFIG_DEBUG_BUGVERBOSE))]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> -        const FLAGS: u32 =3D $crate::bindings::BUGFLAG_WARNING | $flags;
> +    ($file:expr, $once:expr) =3D> {
> +        const FLAGS: u32 =3D $crate::bug::warn_bugflags($once);
>
>          if false {
>              _ =3D $file;
> @@ -82,10 +96,9 @@ macro_rules! warn_flags {
>  #[cfg(not(testlib))]
>  #[cfg(all(CONFIG_BUG, CONFIG_UML))]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> +    ($file:expr, false) =3D> {
>          if false {
>              _ =3D $file;
> -            _ =3D $flags;
>          }
>
>          // SAFETY:
> @@ -101,6 +114,11 @@ macro_rules! warn_flags {
>              );
>          }
>      };
> +    ($file:expr, true) =3D> {
> +        $crate::do_once_lite! {
> +            $crate::warn_flags!($file, false);
> +        }
> +    };
>  }
>
>  #[macro_export]
> @@ -108,34 +126,33 @@ macro_rules! warn_flags {
>  #[cfg(not(testlib))]
>  #[cfg(all(CONFIG_BUG, any(CONFIG_LOONGARCH, CONFIG_ARM)))]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> +    ($file:expr, false) =3D> {
>          if false {
>              _ =3D $file;
> -            _ =3D $flags;
>          }
>
>          // SAFETY: It is always safe to call `WARN_ON()`.
>          unsafe { $crate::bindings::WARN_ON(true) }
>      };
> +    ($file:expr, true) =3D> {
> +        $crate::do_once_lite! {
> +            $crate::warn_flags!($file, false);
> +        }
> +    };
>  }
>
>  #[macro_export]
>  #[doc(hidden)]
>  #[cfg(any(testlib, not(CONFIG_BUG)))]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> +    ($file:expr, $once:expr) =3D> {
>          if false {
>              _ =3D $file;
> -            _ =3D $flags;
> +            _ =3D $once;
>          }
>      };
>  }
>
> -#[doc(hidden)]
> -pub const fn bugflag_taint(value: u32) -> u32 {
> -    value << 8
> -}
> -
>  /// Report a warning if `cond` is true and return the condition's evalua=
tion result.
>  #[macro_export]
>  macro_rules! warn_on {
> @@ -148,9 +165,7 @@ macro_rules! warn_on {
>          const COND_STR: &str =3D file!();
>
>          if cond {
> -            const WARN_ON_FLAGS: u32 =3D $crate::bug::bugflag_taint($cra=
te::bindings::TAINT_WARN);
> -
> -            $crate::warn_flags!(COND_STR, WARN_ON_FLAGS);
> +            $crate::warn_flags!(COND_STR, false);
>          }
>          cond
>      }};
> --
> 2.43.0
>
