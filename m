Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197945;
	b=vvGtxerz+jmagdpK1cUcPN0PSobWH1bj00Phha+sjWNn1amUPMpbV6fyFauHGy/BPWAK
	 XRd/LqLZQw14gr+3dz6w1X3zxiQh+rIVPNOfB+N7+QOsnAb+RiZ1Fu5Syels8U91RGQdD
	 Pd96zG3WMwjopVKB9J4Vcp/0zQ/7Kj8Z/lC5M6dMtK7J9OrT/nO3AJl0I+hiLLtuzPAm+
	 9o/9ja0QJBKVYqkXT7JxgDJ4YSfrse62kSaVQ9nxnKVvA+SU3Q44gTlgnq2esmMZ49leS
	 5j6hx681H22El63vCtt23g9hTYi3jcN4l4wU+BxKROG//lYDs6h5kN/MiOjRrJtGQyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=m7Z+eTHLBRFQxU9RFvkWnEt9LYrX7APfnYDUUa4TGTE=;
	b=TNd3s9IHfjQrxLfvlGTqKWoYdXUa090Wjntb4YOquig7i07RdV5KQpG59Axp3qPHPw7r
	 Mbc40C9C8U4wj4Xr9W2YhJKAjmi/1MzvP+JSc45npmAbrBSN4pWu23Ht5+ihP3Iwn8Sdt
	 589/493OfJT7mbT1LmYKB3dG8A89cetDee6ju3b+VRr/iRIUvAiB8xdJn0sW96Wc0o+QM
	 RiCAdvUBa1Z/VAjP/veLE9G7eqAX/u6mjmr1miTYRKL4O0g/ouWay0stzBZjZomW9imZ0
	 Mbo5/qpbTz998zM3E2KCQnlKa0Xmnmdgn2FTT5x4lfVpNdXyqZQ9omgk2NlvcPQjVxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySX5zyJ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF39E606A31A
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 07:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF39E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySX5zyJ0
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92107df3f13so120095506d6.3
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 23:52:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796197944; cv=none;
        d=google.com; s=arc-20260327;
        b=KLqnX00WPPBood9chcfs8x7uFlGjJFP2yuCuDB53z4AV0ZT17aPFmMYaCjbo0OWVXC
         JXl/dyc5EdHlTJmTTAuWbbWTUbvwfDIUrmVSsBDWJ11ZbG/d+sQRuOgsb/TVqA6LER9U
         zNwGfz03mpZRahem585igT5LtMLMLQYihC0ac1lVhCKULBtXE25VmklOnUnoXVUAaiK+
         +CA423b5NxJhejnv0Q9Gjf/BgmDa0Buqq2a6VngMhJ07LMH060dbl1AehbV3qh1qvvz1
         NBl4oSlCLOtgFsAzI2qkPdPw8yS6kOiU4ItYvbZM9oMyQcQ1zKO3IUVro0MAoz0rID0r
         Q8sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m7Z+eTHLBRFQxU9RFvkWnEt9LYrX7APfnYDUUa4TGTE=;
        fh=4safTukXkED8HOiMHygtdUkqR/qN8rAIl6wwMygr2IQ=;
        b=FL9Cg2+ng+eDK4OxTH2Hy82n2CAVBjLAjtyXM6xMKujWGN6GQtrsntNLR9Z9KTjF1J
         N5mvLFhOqIBDAN08K9xNq1kLRMiD5i0vBZoSmnLqB11i0q6Qdd0Brt/EkfCJX6fgDAEz
         ddgvDi8oj19LdWTdD16jTeNYyodojeyvVPolbeov3zDkI2SwlwgUutCvqRxOcU1XS3qR
         1CZ1jz6g3fw9aN666hUM6SoDuTPPRvrrUId+CL5ll9yxAtWew+PkFVA1hQlCup5t7MME
         pj91VJYS2iDVGhlBCb8ppit7pyavX5TnbQF49683BDi9/G2kqKP8+/5a0JueqQydOaC+
         kwJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197944; x=1796802744; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m7Z+eTHLBRFQxU9RFvkWnEt9LYrX7APfnYDUUa4TGTE=;
        b=ySX5zyJ0BdKfIPDmavsHlJU5Bg3AmK+uxuoCUcd8mq/zUzUxwtSh27n4qOv0JP1fhv
         q6gLdRwEBSJxLKAgYr8vX45mhOtX09zYRBQGFxOp+Jc8xIXDhWXMxz6Ud83/t76RGtX8
         W26iuruLqQLK0v52ZAu5Z3NPMA5hURZGDn46UzS7s0WL7flHi5B7j8fh2XZ767yiGM30
         qBJPsd+GPk1z6Td1MYpYFVtz7KbdV28f+SEzEBRkuLYnl3V5MnpGKu8faWeWGZ1zmma0
         fHUIlWv8WvdPRqY0yniAhukYcXxvi8Teo71Fk6gWCmmoSUT1P7iOCOF4xHtQ3zNitPi2
         pkiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197944; x=1796802744;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m7Z+eTHLBRFQxU9RFvkWnEt9LYrX7APfnYDUUa4TGTE=;
        b=z9tpo2+qyFkfYUPc/Hu8LslGkwFgJa1ydTs+rDc/PxEjdtQeC1N1R7a7M8sTzMg39g
         bJo2vJF38PmKvxUmP5JGlrafHxHHfGPjoYlsZn+lvAQpcGFnEPXN3C5Qdoc6XjmkbpRo
         d2FpN7XkratT4Uk/Z6/63Avbl58HR/1VBmBvq+Iqt9FdeQe33YRCYIpz0u0x9U6UEBjE
         n3EWARHK9xGVskTQB6SJxVuGyLoYeMfItKc309n8AbYyNrnpxnLri8p4g30EEwLVj4ed
         /BIGHEHH51Ppf8uNJ/WJyyguqNkWgObO6ul1CuujxnDAF6KXvlK3SIuLH5sdWeobcRoy
         1kzg==
X-Forwarded-Encrypted: i=1; AL+hErEyi2+2WGLp0rU3cJznLF70FjZdp9u2SueoS6HXvOPNpICYtHBfW4GIEUAlyvSqA6625knB9/C2MMDVvVRF4Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8HJLgtnYXhhJ31fwYSlMGaRJSekWHOGVJJTLL47JSuo6SwuJ7X
	e+Y9qy924l8vZOyeYEgfhlNK8AxLKcB8NWM/Ju/73DEu4gFRPh9pe2EmxoaTBB1OtpSY9Qt5bUm
	WUhTJXcP8D+X55PjfgSqnbhJ6yvz5dQ0=
X-Gm-Gg: AZFdTZfGuCmLtAvj3fDhJLfJFCBDSARzr7FVCA3S1fI+53ukmock4eth8f0M8Ztvuis
	cYSbZYuWPeyyfnZXUPk8Jp2V5TNEEMDlXTbh47ZL3Wvu4uano78VNznZEOB+lYj6Rsz8ki6gweA
	cGMAjoA4bVXIkm+aRtG39XtRmXTpR9mV4HNh9AIWRovY+caEXbO5eOPMVauohNhFDCoiIcDz1iC
	fIAneKEEBG/19+hx5sh3caIwCpAbf1EnY3rsw5HoNQLmF6A1mLWgoKe9I+YSWWgZ6lTL87mp1Er
	uII6nZiz/F6PIZa35CZMbQdgU7HQZsFlNBab7765R79AORnWlRHbmPp6rhil8TKu0jS7Nwm/me1
	KBYCRCzJrS4uZD7DiqYE9xWwMEsvf61UGykK+29kllq9VfHIb5ba0n5dGjw==
X-Received: by 2002:ad4:5ca6:0:b0:921:c407:de43 with SMTP id
 6a1803df08f44-921c407e488mr57866446d6.28.1796197943807; Tue, 01 Dec 2026
 23:52:23 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202010150.1202355-1-tomo@flapping.org> <20261202010150.1202355-2-tomo@flapping.org>
In-Reply-To: <20261202010150.1202355-2-tomo@flapping.org>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Wed, 2 Dec 2026 09:52:12 +0200
X-Gm-Features: Aa3M54oCv9M6Kq1ulF9zRPU8k9XGCfLmxctFUO93eaY-pfx5iwGkd6YCd_Jj7f8
Message-ID: <CA+YDrKCT2empJV1Q8H-V7Kw0sMmGQLzxGGHJK=TQ4eHHg+cbNQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] rust: bug: make warn_flags! take a once flag
To: FUJITA Tomonori <tomo@flapping.org>
Cc: aliceryhl@google.com, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

=D1=81=D1=80, 2 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 03:02, FUJI=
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
> - On UML, ARM and LoongArch, use do_once_lite!. A WARN_ON_ONCE() C
>   helper does not work. The helper would have only one once state, and
>   all Rust callers would share it. After one Rust caller warns, no
>   other Rust caller would warn.
>
> warn_on! passes false, so its behavior does not change.
>
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> ---
>  rust/kernel/bug.rs | 47 ++++++++++++++++++++++++++++------------------
>  1 file changed, 29 insertions(+), 18 deletions(-)
>
> diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
> index 3b40b0bd37b5..9efb63e00355 100644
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
> @@ -101,6 +114,9 @@ macro_rules! warn_flags {
>              );
>          }
>      };
> +    ($file:expr, true) =3D> {
> +        $crate::do_once_lite!($crate::warn_flags!($file, false);)
> +    };
>  }
>
>  #[macro_export]
> @@ -108,34 +124,31 @@ macro_rules! warn_flags {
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
> +        $crate::do_once_lite!($crate::warn_flags!($file, false);)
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
> @@ -148,9 +161,7 @@ macro_rules! warn_on {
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
