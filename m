Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796805148;
	b=c+KrPXgDDW7UQQMREaoAwO2k+1OEc1OtjgiKh4nZOsENPnd5R8ALEQ3tpValoB0JpfiA
	 F00Z4BWQW7DGeIl4GXhNp7Ur4t776K0wN5pLCN4Ivi4aUMkhPRcx+QPr1SOs6AYhR9Fk9
	 hQUwnGsseyHnBxEgL5SvkEvMR/4DEgeprX58POlnm/HzGg36H0MGPOF8YUsYnJ3JItdJs
	 aZAmSNJDlTb3hnCEvCek7wvo6vSqmWu5qtGWDwESZE5J1/7YLYf/j0dR77n0/gt/SWdGP
	 3VHerApZH8F64Yud9qTDpH1mf0a0el2xRcNyT3RnPSWm2lagEfwqFpQOGo8iq4mNxkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Kkb+bigXtHccu9f9TZJ0sG2HCLjd+Dt2Ncw00NzpHvU=;
	b=xZFeNoRWhtxidS63ARnQkEBcz+B5vyTm8QNQ+D2qYNxJNTObXKUxLWYjZnRgu3aelNcX
	 Czp0BLNA6UTjkUFAo44hJ4E7y4IovKUQuzlVSRKR57GM/L/9OFcdZqnAXWRbG3PK/8xVK
	 gS06ggqOj5yr7PRy6KVvhkg7Wlgk8WUVbPCqPfuzysMBw5UrXQT/Erj2FG7kfvROguD6F
	 TQR/vpU3/yX6V4ZPl0ezPHmPuJcragflDM5ntlqqCJVn7AWTmuKquQ9ItHYSeOKJACa/c
	 W/OaMuyrjzGT51kOOYt0iofO3GWhmYMhFGwJZvdjRTG8eVwlu+pTE48HbVYKI1LWW9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lkmkFdcJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9E7606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 08:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C9E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lkmkFdcJ
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93a40a9a01aso224431085a.0
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 00:32:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796805146; cv=none;
        d=google.com; s=arc-20260327;
        b=oudnrdUzuO72uw3cVUQ/5t6tEdgRnZztREY61Kx1hVmBNjxt7do1sC7uEdN6I6MTDU
         1UjdOJe3zrY9EbVmG5NA0ahiHlFWUrtt8S+Rr2X+DEjhe+ciUDwoCyaC8mgF5EEIOlt1
         BRmTanpXI/sc3A4os+3M215P/nhngtUDocOiPbWZoZiJnmOGqNxRoYLjU+qc4fCydBeT
         0d3HXgucu62XKFR104zCvKPcwNTE5HUIud66ujFotOzON0xqpxLBojNEFl6C9lDm4wW8
         nIjwa+AktqFFx/FtZ6SS9oVPaZoZrvZv9YkCgQrZgHY4bfbXtFFFInibiyvxoJc+N3Q4
         GQCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Kkb+bigXtHccu9f9TZJ0sG2HCLjd+Dt2Ncw00NzpHvU=;
        fh=PjPeDS61vRtUz+MzVkGkgoyT9pqhDkSm3VzMV0It1pk=;
        b=fLQ4zDPe4QnC0wgSo+lEOiP2aCr6SfVc5cJEYX+mCLzqzaHk5djasOg3smUbKLF8qt
         kh/Vkm6VPRw0ycFk9P4dzqEHQyAbovijJAOZBa/5mA1MW+odmLdecGo0+vE9qhpefNUS
         eFa3MvfmApzuz6Bv8vvLzWcHEDLEV9bp1EhpA+eO9MOqUUKdqu7li+mKAW6QICUqR5N+
         qKLHIJAVqwBhF8H49vmxA1tLbS1dpIT4FwVhrICRH+B6VkCFw7XN0h+AAzBLUCEh24qo
         40WLYad6V/Y3mGfvPCnQuaa4wPgJ6S0My9In/uBidZW3sF5DjU5YFkWf/lYsQu9zKb/d
         ze/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805146; x=1797409946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kkb+bigXtHccu9f9TZJ0sG2HCLjd+Dt2Ncw00NzpHvU=;
        b=lkmkFdcJub40SQDFjPjRAsLeV7+UZuoacMK5kG2xPCx2xPqa62PKjRnfxgaZ3h08GI
         9JmaWCBtBtwGeQ7m47GAw2nJ1HuywBv/OaetWjU/Wlq2c8W0pyhq75G0tTCKXAJluIVh
         ABG/o5qB315nG4x8hvWudEJ3m2jHE8S5f10pR3DAbRpOzZV79v78vI6GIEBGnFIxoRap
         YO8msMQnsVkQZiDULQZYartuEezkmdTddQ4NL85dXnR7NbeWp4YF4QcHTOOSsAWz7mFQ
         p9IKfwG70xhfLIUv5z5ixZo7DpcXeDCGwZFfSZ/RWIgb9pHGOtrbJFrlw9fpUXtazmGo
         36/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805146; x=1797409946;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kkb+bigXtHccu9f9TZJ0sG2HCLjd+Dt2Ncw00NzpHvU=;
        b=JJdiSaiQSy0BgNxSjNPAweJQiQ9JLkpgTxMDTVOsMdb8saaKFJNuVWvEescjNWRacC
         Cb6932919OVNz2LWY5h+R2AulRCKfVn30bn6JPrzKj+DeMm/hjeNDvtgMVjDdXDaOVpG
         Ewb2Dx++e+oaFY/CWQgT/MCvHCSaN1uCoBlHUo1EZYV9a7V7M4eTnfmHfCvPhI9yiEir
         UIjbixTlo83t+OHG4u5Gjf1sB4SPMTKo2jek00m8u6qqiwJNheanEU2PVGuFVhBQqoAE
         9GgyhcXbh+2GmtKAkCLpxZit2ziAeQVCOrpyyb/hyc6REm2Q8g9ghMLcYf7Uek5nBb76
         iLaQ==
X-Forwarded-Encrypted: i=1; AL+hErGowm33q1Z88BsWul06nuQ2Jm23SpT9DxgmxUmk4aXL9F+ojUgVqdhdjcPBQ/E1xgdhPH/PqG2Q5L5C9O/uBg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+SMh/XA+OxrbXaYinHvaM6r3/LWuV891jCdt8d0/EKjd3TbsYO
	sOTiGAoNRoKn/Fuj//j2Lmkz5GRW15qkDbDmXZMAG+rZEOhkUy/V6bYYptCQxR7WvQhZKQBNay8
	dd5BXxO4uGvYDv4s68rxhIVnMd4Kft7w=
X-Gm-Gg: AZFdTZc0c8c8ALK9kh0ziA3cezv7YEghHIlGLQ1dVNU37Path3FBbdpc8s86+f7ULQn
	4WPbrMnRx+wszvgDlaqA7XW56q/Soh2j4W2ByhRHqw6WgFIZnnEU8UQt4k3zjxxzwnIlxdIS+Ms
	1II1LvrNEVhi6b5vokSay5QY9AawZ4JKMMgPDZm5Oy8R320osl2xbEcesApg2Aj7TNNBh76LwlZ
	2jsAde++5Jt8etozWgGTZn5tOYYN2Eh4bLauXsiITRnhVj8QFLVhV7PMxCKyAo2rI874X1Q4x4l
	4BWM7f9FvkBG7ex9C2eaB2QBuUdJGUFZ/Ew+wKyyZUNr8J5WA9hmYp4pDtJno3kza5yW34Jq+fq
	hpDgyWQJdHBNRanvMc6r0HrlUfHhnRoMzVTfE
X-Received: by 2002:a05:620a:17a0:b0:949:7015:7968 with SMTP id
 af79cd13be357-94ac2d45b5amr332439785a.18.1796805146544; Wed, 09 Dec 2026
 00:32:26 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208221032.3473486-1-tomo@flapping.org> <20261208221032.3473486-3-tomo@flapping.org>
In-Reply-To: <20261208221032.3473486-3-tomo@flapping.org>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Wed, 9 Dec 2026 10:32:14 +0200
X-Gm-Features: Aa3M54od_sgrTEqqoqllWxYh5fOPPg9AL3OHe9G_y7RSKZjgEfGTpuhhEKowZM8
Message-ID: <CA+YDrKAcUO3p61nz6sM+xZsxww-DJB6J13+aNF04aBCt4GZ73g@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] rust: bug: add warn_on_once!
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
> Add warn_on_once!, the Rust version of C WARN_ON_ONCE(). It reports a
> warning only the first time the condition is true, and it returns the
> condition every time.
>
> Move the body of warn_on! to warn_on_inner!, which takes the once
> flag, and make warn_on! and warn_on_once! call it.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> ---
>  rust/kernel/bug.rs | 52 ++++++++++++++++++++++++++++++++++++++++++----
>  1 file changed, 48 insertions(+), 4 deletions(-)
>
> diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
> index 6ca323051dba..cebcabbee69c 100644
> --- a/rust/kernel/bug.rs
> +++ b/rust/kernel/bug.rs
> @@ -153,10 +153,10 @@ macro_rules! warn_flags {
>      };
>  }
>
> -/// Report a warning if `cond` is true and return the condition's evalua=
tion result.
> +#[doc(hidden)]
>  #[macro_export]
> -macro_rules! warn_on {
> -    ($cond:expr) =3D> {{
> +macro_rules! warn_on_inner {
> +    ($cond:expr, $once:tt) =3D> {{
>          let cond =3D $cond;
>
>          #[cfg(CONFIG_DEBUG_BUGVERBOSE_DETAILED)]
> @@ -165,12 +165,29 @@ macro_rules! warn_on {
>          const COND_STR: &str =3D file!();
>
>          if cond {
> -            $crate::warn_flags!(COND_STR, false);
> +            $crate::warn_flags!(COND_STR, $once);
>          }
>          cond
>      }};
>  }
>
> +/// Report a warning if `cond` is true and return the condition's evalua=
tion result.
> +#[macro_export]
> +macro_rules! warn_on {
> +    ($cond:expr) =3D> {
> +        $crate::warn_on_inner!($cond, false)
> +    };
> +}
> +
> +/// Report a warning the first time `cond` is true, and return the condi=
tion's
> +/// evaluation result every time.
> +#[macro_export]
> +macro_rules! warn_on_once {
> +    ($cond:expr) =3D> {
> +        $crate::warn_on_inner!($cond, true)
> +    };
> +}
> +
>  #[cfg(CONFIG_RUST_BUG_KUNIT_TEST)]
>  #[macros::kunit_tests(rust_kernel_bug)]
>  mod tests {
> @@ -199,4 +216,31 @@ fn test_warn_on() {
>
>          assert_eq!(suppressed_count, 1);
>      }
> +
> +    #[test]
> +    fn test_warn_on_once() {
> +        // SAFETY: `kunit_get_current_test()` is always safe to call (it=
 has
> +        // fallbacks for when no KUnit test is running).
> +        let test =3D unsafe { bindings::kunit_get_current_test() };
> +
> +        // SAFETY: This function runs only as a KUnit test case, so `tes=
t` is a
> +        // valid pointer to the running test.
> +        let handle =3D unsafe { bindings::kunit_start_suppress_warning(t=
est) };
> +
> +        // The once behavior is not tested. With the bug table, a suppre=
ssed
> +        // warning does not set `BUGFLAG_DONE`, so a second call is coun=
ted
> +        // again.
> +        assert!(!warn_on_once!(false));
> +        assert!(warn_on_once!(true));
> +
> +        // SAFETY: `kunit_suppressed_warning_count()` accepts any value =
returned by
> +        // `kunit_start_suppress_warning()`.
> +        let suppressed_count =3D unsafe { bindings::kunit_suppressed_war=
ning_count(handle) };
> +
> +        // SAFETY: `test` is valid as above. `kunit_end_suppress_warning=
()` accepts any
> +        // value returned by `kunit_start_suppress_warning()`.
> +        unsafe { bindings::kunit_end_suppress_warning(test, handle) };
> +
> +        assert_eq!(suppressed_count, 1);
> +    }
>  }
> --
> 2.43.0
>
