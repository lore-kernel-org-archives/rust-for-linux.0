Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726749;
	b=eMxPsnTf2+VHWz++zmM/g80q+HUdjFFuSspoE9Qq9SwnfHgBV+mkhGYHJo+zc57XtXRd
	 SJo5+L1lRsKimaHak7Qcpomxkb257JVx/tWRFCQw/6BgI7fOG1qCaHAZp+pJi+vfc921N
	 YQgpZFLRfK/sLhkHGMdgSMIn9qUkZxtlD74aP1OFHt9/gHMIU1FL1w2aC9w7R2KGsLzAM
	 AVkM56pokvMIK5qQDmnfyVmPF8xJTWxG0xVd15aCXmviaV3wYJSUMT098NCIxJFL2H2JU
	 8XiNX0bbc77JWPZQpBmxWWb8H4An6nIDTd731ji5iTPMvfA4IIf34XZgRk1s2qjYt3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SnzvknHsPbO8e1HZXQ/yDzhscRlH1FZ8fes+WY4LkAQ=;
	b=ISxnbFJyYqKMJb/B/RenA645xzasB//UuzWlbI0CxJ9T92Junn+cSQ+SyWG24wlrt1DB
	 L1R9DRXr+Vk/hqa0FbMqnynqVJ0zDL9QavyoUSDeC/aVt3ZsN39kqbS1xqDTEWpaQ0Gl5
	 LS5PkSD+PPClOm+57XAYidxhCjz9JeSk6+Fz8/Wq1tjw3fgq3y79BheO2h6KtkWPQt3VQ
	 qTjadpoXD91sylkvGxWaEVatwdHhg53ihgcfr0nisBjG48L0uulDQqZvq3Oy69UUQUGAq
	 17N7RK+HZ2/Whb96NC3y3Z49rYRa+63jMs4Sa2xPl6QnesKNDZwk1dIxY46GthE7JOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPAmT8Gw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31C2606A31D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 10:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A31C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPAmT8Gw
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949657a20d7so422181985a.1
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 02:45:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796726747; cv=none;
        d=google.com; s=arc-20260327;
        b=Ul0BcXWh+ToljxTw04/0CBVRHZ5pCeZd4hs7b63sbqxNyKB09WQA7VL+M/xJCmjTpn
         xplEpg8ve6fAtaIXpl6hOZBWqnpn+KX3cbs0M0yOBXsAhMewlkqiyIRrkK67WyH74ml/
         KU82LdLelsimtSOkD0M7rO1VsaeGjejNM/zqcdm/KxUitI9LDBTbY/afFZRa87+SJkPZ
         61ZwnPmXD4P4vgOIVng6utRITdU0XTo5pnOpL6R9MO37QqeXYqp55a25TQh/ToE9oEgB
         You1t1RlB2CjJJ1NQHE4yKHTwPeXGw3bVAtUKzeMGElc1pp4o5zQfOYwZ9iDaKojumZb
         OSPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SnzvknHsPbO8e1HZXQ/yDzhscRlH1FZ8fes+WY4LkAQ=;
        fh=ynEy2iwAoGEhnnqr52koMk+HResowVRQzpfZNXKo9U0=;
        b=V42gMGt0XrM/U7KATZuUDxEG0AjUzTqtyorhouMp1/CLtOkDy5fg/rI+8e5iqAvsrU
         5ac/8eBJL4RgkdSweOZnXWJY+2ALl4Uykpv6bFagIIcGoO21XSGwu6c/UZUJfnHQspvh
         qlgycmKHrTJeI/BCJ48PZ3DfQ5ZkyrOrgYOYepV8p6xA2vlJQjPh4H4A6CdkxfsDGZct
         KZxRpVnknkJ0BTu2yR2EfQMOxfggYOV4IrTR+ru+f8mhQIXDxzy4htcVhldPw/w+EuL0
         Wl0fKq8j04+FOA/aCGPPCOHXcEVnNItuStbrVlWzLuTU++U56ogEapfkDUKhi8Jkpy7E
         iByg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726747; x=1797331547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SnzvknHsPbO8e1HZXQ/yDzhscRlH1FZ8fes+WY4LkAQ=;
        b=vPAmT8GwobDhKJOLQ0PaaAkrRjtGstEkpDmJa05u8q8+DeIYkWKdBRL+ubXwIjplpU
         CjZEyCX9mlBlp8B5SRJV8KXI6WmVnQ9mSB5I02pOOLPkWdmjVtUcxzdM6lrFS6NS/QQy
         r0G82TxO4SE831suM3qD2RpoB479jYv5Go+Vi6leqInxUqnOcNWnpcBXc/9DeIiNidex
         chBVuG78sW25dfXss1dpWm+awFIZwCt5awSJ9CmvZTY+6WGDRYArP1/O0xEDcDlb5t5o
         XXRAytwGoOfJssS/32OHWRp4/nnGkfR0UniZ6J+Rm11FyqnvR1RHCJIg6G4akg5UIVUe
         DfjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726747; x=1797331547;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SnzvknHsPbO8e1HZXQ/yDzhscRlH1FZ8fes+WY4LkAQ=;
        b=yTraetXOuGCdWWAoxoXaZIGbZ+T7Hcrb37Yzr+IOiHR3Jos31OwmKBUm37VpGIMuFk
         14Y6+h7Xx5VZ5UDQcz23jmsbX6yyTETOur00GH8FiAJb0++9MnMwSQobf155x86loMag
         kdbT/UZMrA5HOAza+ti2x30a+Bq6DTQAPBwPhBSA/pz6oupxXR5DOqFywMMsGu9mVj88
         w6UAL/Gpr9L3GNemuHAWiR8d68LSgH+L5AbsX8RrarAA4lQBVa5hrlJbmIuFsaWeC49D
         yzpYYc5G+HcGdcJbz11GNWX5oECtMecGV2PTmGbzjKi0e6cUgIyh0eMaTrqlFUACRFdg
         7DDQ==
X-Forwarded-Encrypted: i=1; AL+hErGb0xOaGjpyZeuCXG76XjWTkbvDBW6U4Jfn4eNFs8UMIXTQiJkeFM7YprGluA3dgWQh6VZ42OEKnpdzH3jrwA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Iv5qA9YucWTAkUhkRxqAe8Mop2WD85ZFaAYUtomaNqUpFBgxa
	07IL3qeAroKkWlL5NGCuuzvMzKeAc4CAPrLBChJgcE9B4D7HknPU96Wd6r09Rq3vnjPLE/vCpyp
	6C5Kutr0GCLW/EYj/Zy0LB31f0dbY67Q=
X-Gm-Gg: AZFdTZfOM0qBU0U6ucrfiAgKNFSkU4ZrdLe3lsSkI4eEPotkySM3NuZjQU7liPzW3vn
	7sgZXV5Ibp7XYbJzOqAjlznR7QibdznijlvRDbky/T5xwW2Eq6kb+D5dQ64Iv0QJru7dPvVT4c3
	2ORWEQ02RjL4XaFfRImf+mx8LJEp1OHyul41DWnCBqAoJV50U3P/oBL7wb+b78XCggONtP6WD/h
	BlWhjGEtJZgwiWpzHRvbgOvj/eUGilvLDgZHXwM5stUYuaA3pFMxtjv5SLrTuuww6KZ/SI1/TZp
	1eCFNPs78Y5K1K/Amw/RN8q/2vjVrVLeF8OOOWCevNbgxRwPq2A5r/4SZRNMACiYPLtC8RmdQDK
	N3s8dow4Q5tE1NtboaShWTbHoumJucTw0hVRm
X-Received: by 2002:a05:620a:688c:b0:94a:7e2d:e0bb with SMTP id
 af79cd13be357-94a82de2861mr1823485685a.40.1796726747527; Tue, 08 Dec 2026
 02:45:47 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204231941.2321126-1-tomo@flapping.org> <20261204231941.2321126-2-tomo@flapping.org>
In-Reply-To: <20261204231941.2321126-2-tomo@flapping.org>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Tue, 8 Dec 2026 12:45:36 +0200
X-Gm-Features: Aa3M54p4RlLj4g38euRrpWYgZNlILFlXBQW1-PLA1mqDP9AYeo3CXqTZ1j8vI6Q
Message-ID: <CA+YDrKAY2_K7O0aAyD_0PRV=bWSGM8AWUpQvHTxj6bCCH=SbUQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] rust: bug: make warn_flags! take a once flag
To: FUJITA Tomonori <tomo@flapping.org>
Cc: aliceryhl@google.com, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

=D1=81=D0=B1, 5 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 01:20, FUJI=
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
