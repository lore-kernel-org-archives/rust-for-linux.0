Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796195293;
	b=EiFLue05xpP913+orIhVxtEZxRbShdZgsbzHCXuvTyhGAqxKZtNSiIbDhu5NpkscZeHD
	 GWDITJRdrTj2KQXWpt47phdH+Xtx78n+PnDEMDaQH2Dbkf2iqbcRudzesQhR87ChSdiP3
	 517AiFqTcbSLLEQInmO14dg5/D26x2TjOrwWAYl7r7Y8Y8BkVprM9Y6aTveZ3FuPnZ6dn
	 pLJzOLH0OcLVqmxX+FF8WLBf4pX6J47HKj88bMWanoOlDKhcKHcElIaANnvmU/jWJs6wL
	 qEQfJhtLI6ql4iIpBAvxOrkgSWCE+jgYkYrI1MiwRuBIps7OdHaIt9w3N2yZuKJPbQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TLmBoRoxCfDwFlC/oR7+n4MaVbZh0mDtxg93qd6OqaU=;
	b=oFnWgGrOIHpYnL72vfIRdCp5+ZILPfh5YqX2YDy2s85xrS7KT+4awO7DdkDgRHApmzK+
	 3nqBKgWGPi+uuBPFG7aTrQqjHi7mdy1KO7EajpL/Uxjwn3uqYMx436VjBwEs24RZVkknZ
	 2C/NW8aNWaxUi9l7M6j5HiDsH4/MPHVLOFnFbDnBJDWat2Tj0Vgw2xHKlSbCEyNAPDPnI
	 EXdgEkP24gEb7Fll+GRsLr7AfB4YBGVd82JIf384daXrozTPww3B4UZ+KNU9VXUb1n5fl
	 hPgxGHiVgKtnMYJCSyereS19SuxhDoTWkm+7Wuz3b0uDB+Hq8JBK2CKzwwntGX7KJdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KJJrb4/b";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A183606A31A
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 07:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A183606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJJrb4/b
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91e7af9a67fso77509666d6.2
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 23:08:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796195291; cv=none;
        d=google.com; s=arc-20260327;
        b=k9APe0sSreINLk/fakW1W+sLz0tx7GAJo/zYDcVvqy306NkNbURbRkUDRwPwK+bZ+S
         sWwWwUR+BOYQ1r2o1umdNTeCQT2+P90w8KbEZ8tTjO8POS34GG3ZbjcPXjH47RA+eziY
         KquGEOVqOcrxIKTZG0IxX9vcjfR9rCBO2fdsmbwPDd3XMFIfhYeNppteGoVV64Vjla17
         Y/dkeLrEuEfOiIqx8iAxRAhU18pdPp797H0DUkcKaZFVloEYY1BachJHFuExty7I8doH
         qQPDPAFfjJRWJ6g6jpy2oJyrKk9prkfHbsSrXChx0CrLR1lui0CBQhwUwDffw2p1A2yB
         4vsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TLmBoRoxCfDwFlC/oR7+n4MaVbZh0mDtxg93qd6OqaU=;
        fh=SvLlWuvKPnK4Iqv8WifvzZdUYYK89QGehX46S5JHT/g=;
        b=bccjA9HMLNQJht22Yq3CbUEVUzy2ygXJLUd5ljbmLPtvtolhP+PIYWXkwWtRkf6ljO
         Zg0d1reYELdtI3f2bbU8o832s/+Rhk2AxU1mwPWXgUIcyYlZJ5Pqec4e1mmGPqWrWaIa
         poGMqN8jTTOPyXo+89zunfMQAJK8BMviDvOttYhJVmys+6Xdr8peSBf2KJo0YwP2GWnz
         TaMCgFa1rfHCwNTsPFV2KYHpc1pZqcsXLWD989S2bFxniPGxRAsmQDy5pHj6iAbMKdS1
         VuBCV2KeV3JmfAtMJfvcIUBgK/HFEQlJPYzz0U7/2YnuxLUBYp3qyk3JvDjGP67BxFM4
         V04w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195291; x=1796800091; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TLmBoRoxCfDwFlC/oR7+n4MaVbZh0mDtxg93qd6OqaU=;
        b=KJJrb4/bDcMVuSvzPZiGrWKJG7mE2Q0qdIjLRW+NjU8u506MGhijNTU+rX7uEtfOCD
         wUFef8lEMlt7i6Cq+cRxBbMaJj46BVRt5iIv8LHXa6GjXfL6ECydc+OtaEsf1xr0AZYr
         gR0UQ3p3rChNdQOil7kJzKxKqPX+Ba5z9bzl8c0cpKb7ARPsB+EP6mEF29JbDj1vMYMQ
         ydsgCgtQfnSW6Q95mda9/37vVsYq8pY5uk1iFrgdsou0E/KdV4aG/fLEGF2uV1ckOmCq
         OES/ElYeRb4vo6/PDqA9NJsJv8vS+ubNoZ+Juok2f6Y5VlRQ9eOPczgiw2T3jEiVakYU
         6eTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195291; x=1796800091;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLmBoRoxCfDwFlC/oR7+n4MaVbZh0mDtxg93qd6OqaU=;
        b=sJe+1NfB2JIX6Z6HeteRgaUXenVy2nvdO8VSrIRqwz5vs6wlRi9oat9bBrkPGSX4SB
         gN62afBv8TBl1+/7EvNyGAV1GFc7hyH7cK7CoyXLraP/9J1JxXIMXQ6Cq115w5eZxy8v
         +fUeaVOeQriP27A5IU3yLWuDVzU7Hp6FopC74FPe4t6Z2LWhdk2NGSJg36YF7eb4AfFT
         l9cqJi9QjptMu0MwhI70Wr7Cv5US2KZUbp585RLkJ2Hcpcyd/011ASwj+kMr9t8hiW4P
         nJuN1qlZ0RQY0FsP/3hCIHPCEvPqe8cVYa8vw65vz9+nGxMjnTx6cve20YPYn2z9PV4S
         txag==
X-Forwarded-Encrypted: i=1; AL+hErE8rk9SVck9+5eCW/wlTSLQa552xzry7Mzh6gdzCzrCusUuv+SJ1RU/1Frvcum7WzRRni2Q2+LIUUrzvDMV1w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/61cm5VX3ltnroHFF1pKmgTUSOfpCOUrMPVW0pb3Z959xs5MeV
	BFTVyxCBBcL3MEjbtlbCb0gQaxoL991BcvPEEh9eo+f9OPXmbfQeS9+cgwNvt6VA/UZ/q/RVJV/
	nQ3QTGdRgUeliUkvQy6WXrly3A2kWPAM=
X-Gm-Gg: AZFdTZdSwYA20yYJftzBr0Ge4d3/r0qe8WBDDo7T76C5iMvFwpch95TevHPcdd8RI1p
	Mhsz8C/J2f/xOVnDnDmLmyvf+8IiTtPVbbdFDFwO16dsmQ42KwxP6B50R7UWf/9H/hyhyF7i0IJ
	b/9btpUzs1zgkbBzRgq9WA8a343P/YZO0pLjizUMrdXhV/tpUX2OgZSwaq/+ul2xO6L9J4o1oQH
	ucOTaXmFAU2QdBHRFU3MF8dSe2rIHp1/u9LdZxIIHr/n1zZRRZjv8qsBFF/jCEjwJjSe4nQgGr8
	fAh5/zqhuIFecP2wUtQqgfJv9fHORh6G9WMabs2EIR8bwg6DQD5sJsMmdbkEenenTjlAYof0aw5
	2n4WYz7JNLM8hgdW2i6HKb8NMRAJue8EdzFfv
X-Received: by 2002:a05:6214:458b:b0:921:318b:2ddc with SMTP id
 6a1803df08f44-92134a9fee9mr698974226d6.24.1796195291299; Tue, 01 Dec 2026
 23:08:11 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202010150.1202355-1-tomo@flapping.org> <20261202010150.1202355-3-tomo@flapping.org>
In-Reply-To: <20261202010150.1202355-3-tomo@flapping.org>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Wed, 2 Dec 2026 09:07:58 +0200
X-Gm-Features: Aa3M54rS8lwKjTpQXYrG0zswGmAurlcyyMAJHEhjmfb1mUAh_s2LGl55Hx281Jk
Message-ID: <CA+YDrKCR2gVVbZUh4iJrLnJXcrg_dRWxiqRjEyzm3Xgi5PKmdg@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] rust: bug: add warn_on_once!
To: FUJITA Tomonori <tomo@flapping.org>
Cc: aliceryhl@google.com, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fujita,

Thanks for v2! One small note: if you end up sending a v3, it would be
helpful to include a brief changelog below the `---` line summarizing the
changes since v1.

Best regards,
Ivan

=D1=81=D1=80, 2 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 03:03, FUJI=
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
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> ---
>  rust/kernel/bug.rs | 49 ++++++++++++++++++++++++++++++++++++++++++----
>  1 file changed, 45 insertions(+), 4 deletions(-)
>
> diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
> index 9efb63e00355..add9fbfa4fc5 100644
> --- a/rust/kernel/bug.rs
> +++ b/rust/kernel/bug.rs
> @@ -149,10 +149,10 @@ macro_rules! warn_flags {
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
> @@ -161,12 +161,29 @@ macro_rules! warn_on {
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
> @@ -195,4 +212,28 @@ fn test_warn_on() {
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
