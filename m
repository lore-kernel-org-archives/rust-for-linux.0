Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114770;
	b=EcIlq0e37Vsb9UGuwcjwYPbxOyske5ABy/cZB7YL9NBQlHw2IIl21Rwc/8maceJFoMrV
	 UR5WaKvMSG30deiMvgzcHNeN8gsBGzF/zydjdbxuGl7trIg1BzKtotnI/ZVOJwfl5LUDi
	 /giNeI6vVaplvT8F9gzFw6pisYz1dztLulsHighRr5rziBcGRQ4PV99Tg504wUob/RhfK
	 M8uxXPzdVv2U22GRI+NCYeNrEG0fbMQ6GtZgcaAK5S6Q3KidRlzwar8PRt22gGFD+KyIs
	 4kAiCgvVDj6nvWW/sNcOOYZh5t0QuKh68jsiYI+2bz1Eq5agkMHghPKDiXkq6lmgIuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=im53ISZgS4Unf363dZy2rCFVZHAh5bNXyXo2a7qhS0M=;
	b=Rtpy5zQY3FdNuH9K2fGh8/tk6CMnuCewffUcu0IM8ThHYuHUxCrCtoSoRrvqsEk3J+Sj
	 HZAPSF+fviNy3Y+r+hJoSzLmOnU3b0hHAuu13Hcidk2hNppILhv+RvIYncRAlkCNJDYTO
	 tsAQN1bP2ZCb/ZRG2MpoQ+QPy/vloAl533+ByOwASSQd9gHv/xVMcJGY1lKneGv06KwXr
	 xn+QY0ubWSLSB5gn058ztU7UQJwf796AB2LQXt1BnMTalCALOOaSHQEsLXq/iWR22dHgA
	 HwGLU7RqXPF7HcuFcpaeRzLMWwIs7WUnKtJs/zlR087vRK9CVfk2fQqUljQPa5XaRPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJHC17x5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FB4606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 08:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJHC17x5
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f2f2edb19so949496185a.0
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 00:46:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114769; cv=none;
        d=google.com; s=arc-20260327;
        b=gYt78Devm1rIekMbD8/BkVcUOx1Wn7yG8bFFrmeRRChAC22ahcdbnkG8GPYSZwhKFw
         ykApNPhK++0PsQ9hKoGFBlKn7W1c6NiHPvwovDeeub0K63evNBivMS3Wifuine553ZHg
         2oGm4/Yv0DP5kzLDirz+eMXbxJeGKzI+x6P+YfL5hdsIMvaih/Fc8mLE8U4LhD/9OMhb
         HVmR6vSiUzZDxS4BxFcGiJbGBrFLYxZ3ZUOvPiXhqSDTmjl97t5IpHmzrtugnZjMQ+cC
         VZy5wxqFJgOlOYydn/j2lleEgBgim2KoS1CozAb5IG8N6PN3rU5TzVl1Yn6m0we31EzM
         aS0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=im53ISZgS4Unf363dZy2rCFVZHAh5bNXyXo2a7qhS0M=;
        fh=4sMANqFwJosqXwLiONl3n37b21eztwkVAAM07o7Qpjk=;
        b=e5aWobuBqOnnT9M4hiDEcZVhvCw1SjP5uuTCwE9qjPM4HN0qz6gwRg5Mel7PBdRt2M
         p1Qf3r8Eakk6nBzIYvdPixzWBsaCrAICxLG2Kh9vrMv8IgyW7X6O2CQqI1d2Kf7Xfzkv
         eyBfY2epLdEiKsqrw0pUe61cSk+lG4jWGzoQ/bfnldPD6i0tUDM89uTBMLt/NvEqSreh
         GXWugDkCK+n5tZqaoocmEfwCAx5MhKVUZRJRL5pEorrVBWr6CEJt3kMUqo+fAe21/F4X
         nintGeQu9OKsjyeXTBcrDP66S7z8abtqEU/MWrjhzZ1pwQe1pY/pkQDzRJ4eB809WMbj
         S5YQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114769; x=1796719569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=im53ISZgS4Unf363dZy2rCFVZHAh5bNXyXo2a7qhS0M=;
        b=NJHC17x55C6FjWnQAi2RtfFMoRWRtrOARf6UodONHs6ThAVQAI12PUXXvU3mYobzxv
         kxTE/3wYD6b6JBvpgcZGVapnySVA3vpt7zxNN4OC2uDLwfdv/3+D/gek+gKMdHT2tUix
         xfsefiFKmloY5CtQ+aG/8+k5RFn2L2/ILIlNEy/NHeC6jzBw5E+IAlIGasPteq6lQOy+
         UC2KybDgV5r9wKPeX1dxH8WfxHUP4YXTDqA0xfKpQYDWz6ZQ5oA4GUqd/xmrGyDQ7aRe
         wD1RZf9tRip94Mcj1auXDvOIu9eMwa2LmGvdn1uyWk+72XpHhqvfPIqxNQ9dEr3ygPjY
         041A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114769; x=1796719569;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=im53ISZgS4Unf363dZy2rCFVZHAh5bNXyXo2a7qhS0M=;
        b=KUM4VXN9il2aedQkT623NzcEHKudAAKbjoeuWWu4EWSMUm5Ltw4LzRoXS38jinxtcq
         U551bc+5oJXchfBZBOO6j+lzXOU9QgkMqxCH5BSVgTXhUUmrLOEVb/naTziPyPa9x3eJ
         WOs3mhfGVwdjfiya0Pp9xKpAD3j0BveELjrX/95VVgoeHvMyYTbnb6h8UeXW6blCF5J1
         /nT2LrOnmZiFPdXokDP9AUN6iVaZQBPdc+ZGAmLnLefP1L/ujeSRPGrVUZBdNB2F3EPy
         Co7uvDUrH3aSBlsjcj5YPCdVPJqMC/shYZRjfn0/TsolEaMx3A6W+mtSOVLUT6ogTjcf
         9moA==
X-Forwarded-Encrypted: i=1; AL+hErF4kD9l9WHsYji4hid8njv5YlojMAZ7n7wwBiuNxMBeNC/tmh3aswCRAE9Om5nokrWkklD4Ns5sEuGmjT5WCg==@vger.kernel.org
X-Gm-Message-State: APuU4Z80lxZTpMU7DgaZ2wAqzi17jaaB+ihlOhVzz+EJa1uTJDT3UgEq
	4fHrNfrt/bXQrTnqTbH2hTipalYxLVG9hEauJk8yvVYPavWKeG0DEjWqBpQPB5dj9GL4J7iVmgi
	ydTOsiFR0qj/Ygzlv24ZslW+r4yjw/SA=
X-Gm-Gg: AZFdTZeZHfKHpjV7iNgzlZLeGBmAa9JBwS52Cp3zIsqcRMULJK+AeLgqCqF5TUsXld4
	KhEhEjfBGjBf3kjybu/tlE4T7tbaywUgA4fY4ieUsyOAWeDOuFkDseWcPG1Bq2G+GXjgSc+XDwh
	+BoiQjFA5SXry+B2kJpayI51Moa56uLnhopXV87ZZkzV2StzW7gwsXODtWHssQ0GZ9EB0WKoEcm
	NcJxARrQ3bI8PzxPwnEhitB+rfQBBXqXINk5w62eVuCEYgpbnULfes1aTkRCZk80e6rQAZVzgc8
	+ZCCH/XnXUFSXZklurO0kNHgSzrrz3WRvrqibksw/9QeoV0WAx1Y8CH2cowp2Ix9V2JN3TS1APb
	fL3jVxdCMlh3aIzJUBInwXHrzJWV4HyJv4L8n
X-Received: by 2002:a05:620a:1707:b0:93b:c58c:d3be with SMTP id
 af79cd13be357-949baa0f7fbmr6121181485a.37.1796114769210; Tue, 01 Dec 2026
 00:46:09 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130230914.739923-1-tomo@flapping.org> <20261130230914.739923-2-tomo@flapping.org>
In-Reply-To: <20261130230914.739923-2-tomo@flapping.org>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Tue, 1 Dec 2026 10:45:58 +0200
X-Gm-Features: Aa3M54ouq8vn2lR8m2DbSWHJAJ-rgPuN8KwDQhr__5zNAjrZdIiD49IC6g-DIiE
Message-ID: <CA+YDrKBYT0E+m7wjsx3Ai1d0LfZ3kgFq4pD9YWAXFbbtHL+piQ@mail.gmail.com>
Subject: Re: [PATCH v1 1/2] rust: bug: make warn_flags! take a once flag
To: FUJITA Tomonori <tomo@flapping.org>
Cc: aliceryhl@google.com, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

=D0=B2=D1=82, 1 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 01:09, FUJI=
TA Tomonori <tomo@flapping.org>:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> Prepare for warn_on_once!, the Rust version of C WARN_ON_ONCE().
>
> warn_flags! now takes a bool for "once" instead of bug flags. The once
> state is kept as C does:
>
> - When warn_flags! uses the bug table (x86_64, arm64, riscv and s390),
>   set BUGFLAG_ONCE in the bug entry. warn_bugflags(), which replaces
>   bugflag_taint(), builds the flags.
>
> - On UML and ARM, use do_once_lite!, as C does with DO_ONCE_LITE_IF().
>   LoongArch uses it too, since Rust calls a C helper there. A
>   WARN_ON_ONCE() helper would share one once state among all Rust
>   callers.
>
> warn_on! passes false, so its behavior does not change.
>
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> ---
>  rust/kernel/bug.rs | 83 +++++++++++++++++++++++++++++-----------------
>  1 file changed, 52 insertions(+), 31 deletions(-)
>
> diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
> index 3b40b0bd37b5..4c0120314cce 100644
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
> @@ -82,23 +96,30 @@ macro_rules! warn_flags {
>  #[cfg(not(testlib))]
>  #[cfg(all(CONFIG_BUG, CONFIG_UML))]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> +    ($file:expr, $once:expr) =3D> {
>          if false {
>              _ =3D $file;
> -            _ =3D $flags;
>          }
>
> -        // SAFETY:
> -        // - The file name is a null-terminated string with `'static` li=
fetime.
> -        // - `TAINT_WARN` is a valid taint number.
> -        // - `fmt` can be NULL, and NULL is passed.
> -        unsafe {
> -            $crate::bindings::warn_slowpath_fmt(
> -                $crate::str::CStrExt::as_char_ptr($crate::c_str!(::core:=
:file!())),
> -                line!() as $crate::ffi::c_int,
> -                $crate::bindings::TAINT_WARN,
> -                ::core::ptr::null(),
> -            );
> +        let warn =3D || {
> +            // SAFETY:
> +            // - The file name is a null-terminated string with `'static=
` lifetime.
> +            // - `TAINT_WARN` is a valid taint number.
> +            // - `fmt` can be NULL, and NULL is passed.
> +            unsafe {
> +                $crate::bindings::warn_slowpath_fmt(
> +                    $crate::str::CStrExt::as_char_ptr($crate::c_str!(::c=
ore::file!())),
> +                    line!() as $crate::ffi::c_int,
> +                    $crate::bindings::TAINT_WARN,
> +                    ::core::ptr::null(),
> +                );
> +            }
> +        };
> +
> +        if $once {
> +            $crate::do_once_lite!(warn())
> +        } else {
> +            warn()
>          }
>      };
>  }
> @@ -108,14 +129,21 @@ macro_rules! warn_flags {
>  #[cfg(not(testlib))]
>  #[cfg(all(CONFIG_BUG, any(CONFIG_LOONGARCH, CONFIG_ARM)))]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> +    ($file:expr, $once:expr) =3D> {
>          if false {
>              _ =3D $file;
> -            _ =3D $flags;
>          }
>
> -        // SAFETY: It is always safe to call `WARN_ON()`.
> -        unsafe { $crate::bindings::WARN_ON(true) }
> +        let warn =3D || {
> +            // SAFETY: It is always safe to call `WARN_ON()`.
> +            unsafe { $crate::bindings::WARN_ON(true) };
> +        };
> +
> +        if $once {
> +            $crate::do_once_lite!(warn())
> +        } else {
> +            warn()
> +        }
>      };
>  }
>
> @@ -123,19 +151,14 @@ macro_rules! warn_flags {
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
> @@ -148,9 +171,7 @@ macro_rules! warn_on {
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
