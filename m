Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726753;
	b=zjwFBcm7visxoX5GVXKv3y5qOY26otLP5FP3LQ0TeBmiH8ZGaVlEjgK//2L0P/Uy1dtZ
	 ZM7ODUxqMOLQyF04XXyekA7/2pwmpQLcprrl/888ENXedmRpih7N6lA+yUXbYhWdp3vUW
	 oMthzGAWuk7lpwkPO4b4/+LlpS4FxwX37UlAhJJOpzIanNwpM0hm72s60Lw834UIfm5Ap
	 Lb0HMftC0PO5OQFooVsSkMSHZ40A33hcNXt7dkwQELBiiMGwrgRYiMDgZfMngxT6e7Fdv
	 E7rcAKwNAioA4HExV7xzFIQN1xv5u5slh690QxBiIKSzvcAxcciZhVvs/vxmTDwGFEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eVdX8leOS+IH7XYyHAMG18hopZ/s/KBRkyYJRgiBQ1s=;
	b=2JhfRNXdSm0C5E99cf4WNShlkf5N+vp3gxHrDq/E9oqgeCS1n7bK1dgUgRDCCq2cktgu
	 7ZCkxLcMqTpo3KCyky7eAQBIYXShX9KdznkRzNIycg8tUOC4IdVT8zhOQ2FzasELGB7YO
	 k3It3h++FZLAG5Yj8rwtJg4gHWguVEHVubgXSLh9XGkH+uFksHYd6v3oRx613RBYXl0P3
	 UEnHt0MrQcyFdUWqfTWYgQrUS9J6y/9+VkdzfjZ6R3GOYtbMNEoBmftaeWa/bGyJWG2I/
	 I4Z02yulUkW5NNUBOU83V8vLarN/GkpUFsD+VVum/OdEtJ8wF9sUYjbQ/n44B0NpD2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGiftjqC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FE7606A31D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 10:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08FE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGiftjqC
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94965745d92so435668685a.2
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 02:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796726752; cv=none;
        d=google.com; s=arc-20260327;
        b=LHB0TzhwGBiQrRvLWyAH+NkJcAVM+i7/G03LdnTKjRSLPASuC+vNzN9NHDcJGd+ayH
         DxpdlmrOrnP/tXszKe3dxKjarGigo2y/Nizh21fogw3jVuH6OF+ruFly+ug6VM5BVImM
         CqS8E6ESgEL601+TOWY0MM0nvW4B4GXvNz5/hh2/eVpY/y3bLpUUtdlklueGYYFunWpE
         gPDZGjyTn4F2KP6XTyK/Gbw/zCycpMFky+1jQMnomPLNJNMBLUNc3OUbkX4CsCcCKRlJ
         Yq/31Cff5WVHT7A/IpmbnS4IdhsxVMqA32vSODdM6Y1NXMG/iuxoOjMPPxYvKCQ1BCQo
         9SVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eVdX8leOS+IH7XYyHAMG18hopZ/s/KBRkyYJRgiBQ1s=;
        fh=DRzGMWZDuEzCZihPBm6eBvnFU7QseDZ5ow9fdkMWjn0=;
        b=Rdpdc8yuJZEnUpv35qhOIJys2KYPNJmMFwuTLcn9CwV+HeQklzOyPzxf4+cEpGYrdL
         S9IB/HaS9rtehXQHX5XhW2lCLcFI3QTJ5ewxCaSLfOTm+L/fJsSuTHPO19mGDOWHrW6b
         wXzEIEM6rmiHbs4UayYBtCREbWnccd1vPYCLZP3UxZOM6qPzidLl4nTIO5yy+as65R5o
         xSUKHzMC7uPZQRcGjohbSgZ4qhnGva1ffRZR5tyUKCpIuUhEY7XFl1YGzuyR6oOr63Vw
         zQ4SjHg73oZh+QXYsMvd2gdz6thqQnuVSp2aGKI8Mh2ur45moEt2mz5ZROPZOJuAh0g3
         pcuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726752; x=1797331552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eVdX8leOS+IH7XYyHAMG18hopZ/s/KBRkyYJRgiBQ1s=;
        b=sGiftjqC1A0e7ET2Cu2YaSyrxk9k2XroXja+QBPB5tfqDZDHskmaPcPApQPnklBG3X
         /DSg93g/HZCzzbjneuvjmDAj830/qTMUNQCoozH81ogJpsEoXHF3gxc1oI5gddiMoQTP
         7LduYPKB44Rh7q13VVxDIc69yTg80Wsv08bTkGxQXnS5WMdptahj4SgBf8Ldv1g+/YH6
         2bXb9dDURDiIO3ry74Rtp03hbv74RIWrvXgR82phzzHUQwefBkbOLCXUHcQsjXToQQQ8
         CWR4hbvJ7ZDvQIaZcqEl9yIM4Dw+W6untTULurTNz3aSHS7DWbDHkBr2oOnc8tPpxb38
         NC1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726752; x=1797331552;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eVdX8leOS+IH7XYyHAMG18hopZ/s/KBRkyYJRgiBQ1s=;
        b=gBsIG8krzES6a4lbTRtJWu528LmU7v5JpYWIVscB+I0SYuIticIo6kEP/+1l76Rl3b
         FwQqyyLHoSk7fOvQIj+/1b9JhcDeQrgMIngORIwb78mQD3wk/tZDz34nsNUyzuCZroQ9
         wSoSHwGkQsUSf8CZC9hC6BPZk4vSQgwAzvv793o4u+QCdE2xy5hVVRs4konQfNnbnsRR
         dvWs1sv6dq4Gh5TMS8OTrMmgeaAJnvxFCD/Reb4TRJxI9kXxsqgo8J3UiQFod4ybOk1e
         l1SjuhShvANExCmquN0g/Q7ZHrmgqCSaq8ne6BRf8q8W6BT4om1Xe/2N3RsZC0T5BKdG
         2xkQ==
X-Forwarded-Encrypted: i=1; AL+hErEnqqKWE+doJ1cj9AqYqrYCEos7BqnSUJ82DR0IoxOmQbDD7Jk1MphaQhlLUuwkylzfIQN6cUz8V2gL/V3AVw==@vger.kernel.org
X-Gm-Message-State: APuU4Z86W1yOMPstGxgljqE/SaKQZtgM3Xc95EcdFgNQQWaTSZ90fdCb
	CVOv7wdpUiwM3KfGlvmsQGwajcBDWu8QKiULHlw0YJ0FWZiaszk5go1+8tLbFB95qFJvOIJMywp
	1ubITeDodqzMwVtziZuLn6d9mYHP/MZQ=
X-Gm-Gg: AZFdTZdUKoDN+6qWSBwdZeWpykdiO3hs0m6N9PFbcS+JruFHY5jzg7aVUvHkWlB2/yl
	uoj4v+/Wlmcfhyu2Tlr+MZ+HYQ/rShiQOZ2u63+/VpV6+9ES5llUqWEZG53qcbYgWxwckkalKKD
	loQEvACWPJJ2Bnv276yXzWA3GeBkEHdluyZYRkeqAK75FTzxZKmGsEL1MdAnzQlKwjAiUml2oPg
	YFz0VnYMZchTXeMgOosgisZRuGwDfxW9Dw7uMl++iGYzLp04s9GPdPQN42KGyrZ7C8GgZ0CZ1iO
	Sjiq7ogNoTNDMTcaAdnkR2TaFD1FMkW5qdcXzJEt5I2iooBM6q97jdFmv5gCbS4m0GVIdeRe0QM
	XXAo91lb6OLhcWUWh5e6AUsZJsgTeNA9JtUQ0
X-Received: by 2002:a05:620a:458d:b0:949:6193:acd0 with SMTP id
 af79cd13be357-94a82f12e31mr2004133185a.81.1796726751828; Tue, 08 Dec 2026
 02:45:51 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204231941.2321126-1-tomo@flapping.org> <20261204231941.2321126-3-tomo@flapping.org>
In-Reply-To: <20261204231941.2321126-3-tomo@flapping.org>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Tue, 8 Dec 2026 12:45:40 +0200
X-Gm-Features: Aa3M54rkduMdbjCqYomIKAyUMhXL_idnO3K6ia1ZVB1SV1y6oPxJ_gT1eTqKwQ8
Message-ID: <CA+YDrKD8-=yRc_ibgvD+bB0A1BZcc_19NhaknNbdWnZbp421RQ@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] rust: bug: add warn_on_once!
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
> Add warn_on_once!, the Rust version of C WARN_ON_ONCE(). It reports a
> warning only the first time the condition is true, and it returns the
> condition every time.
>
> Move the body of warn_on! to warn_inner!, which takes the once flag, and
> make warn_on! and warn_on_once! call it.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> ---
>  rust/kernel/bug.rs | 52 ++++++++++++++++++++++++++++++++++++++++++----
>  1 file changed, 48 insertions(+), 4 deletions(-)
>
> diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
> index 6ca323051dba..b675b0654431 100644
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
> +macro_rules! warn_inner {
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
> +        $crate::warn_inner!($cond, false)
> +    };
> +}
> +
> +/// Report a warning the first time `cond` is true, and return the condi=
tion's
> +/// evaluation result every time.
> +#[macro_export]
> +macro_rules! warn_on_once {
> +    ($cond:expr) =3D> {
> +        $crate::warn_inner!($cond, true)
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
