Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114777;
	b=rrfLhqnhN9UilG1ivjTewF4ygN+BGlQcQCxCeOSH5uyNrnM017bh+gKD2kVnIPuVdgCG
	 R9ytAcgugpHLBdU/pb5s/kBWxgmUJ1l8fmTmJpyQuVNI388fqcZrf2eXYn5kwHlGRdtsw
	 NGfuQdH7i/QS1SiyAr9vS0zGxlMNNtkyxyy82Mc3bigpsap44xHVHrqBozfEpYRKJ1BA+
	 WbfcV6/oS/Z/LMKZaZBktq6QztWiedW1gbTJhRUZbqQF7/bCdaavchTJeGc6eM4dqnkb0
	 tnGCE4RzaIsGCFw0mNcpUsgTQ2MYN/FdKghHkxqMwJ0tDMEVZ2EqGHrbJv+j0CoSsfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e4O6XIPr5EgaRcT7tNGmwmHhG+IMCnQqkymQXiCNRXs=;
	b=hbYSz/NxYFLJFyvdIUnJF6hbR5C0s+VFMu6bCo0XmYR7lSpO2XBGTt1goZ3nLEc6TFD8
	 bMx4JzXj2ouEQrhfJxLBaINPUTutAP72HgDxwSLMFcw8Nw8AJkQLJ2Tk+dEXa9Guawtnv
	 eDpNcRm3h4mVT5djaih+LIRR9xPhI4dLamID3mCCH+KTJmg+LLV+xDtoblh4ZIs1H06Sr
	 5r0PffbR54IXn6DVoTnO1Yvf9Of24K/CdkmwwlLzMwrHZq6ofGg7WSW7oOAEx2ppb7OTk
	 A/UUx+sDoc0kHULB825tMnSwfykdKRriJLJfNqaKavOES/TONh6M2npRjVrcFc0tIvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OM76nWr6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B41606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 08:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OM76nWr6
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55b8cd4e2abso116634641cf.1
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 00:46:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114776; cv=none;
        d=google.com; s=arc-20260327;
        b=Qc4Ee4lSTnzQrXax5vINebfSOo88wdX6iOfVh3dESbhyE5oSq755Rkx/H7Q1szb52C
         pX+RSHWkN653TPqW9e99nO3dqcGVmp3+3+7KnwM4xkljPCFlk8r5Y8HFZm8Z8fkrFWiN
         mTptp9xfTd8nUhglsyf3dI8M9qcKS5oUkckylcotlGMFWWworXgcyvpBEzmMFLuQCFRs
         o+uTciFVyu73Zm1uyDC4RPzACXpP4HfeueaaftlJeltLJP+kxIDXaHASECoo60RZMYOM
         UqQ4gbO7b0st/gVyAW5tvic3Ay226lvBNbcRBJrgJfdizDwIAq8MvVs/GiJjv4OikqGu
         fr8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e4O6XIPr5EgaRcT7tNGmwmHhG+IMCnQqkymQXiCNRXs=;
        fh=1ym2ptE5GBVMuRl9rlsBxurswK459CcJQLc3z11bDUg=;
        b=OUhgc1cMjRhtRyEyrCZfIoF+Qn3WkJndi5Su8E2ZJLlii9YwUSFDxsKmsbMRGTww20
         DDERG9TYD2RqgZfGf0PzGSw3CC6aabRTB49MCqewfafR1pKMKG47rWsIbiQud7qp/zB2
         pqol2sutl7DL1i5XDkE0tVOHApPigVbnGdEmRHX619MTHgThVo459CQuPMITGi0L8WKn
         L8Vst7ZdnsWmkYtepL2cOKUfJvwUNSr7NPGrDckPdSis9irItRgtLOxx/mOI9yHtf5+z
         FLamWasTsnyFOlvUBw6nbsrMo1HBJotW6+DfsBBE+cv9jim1It3nAEK+OJui+pHtjbSx
         hGKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114776; x=1796719576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e4O6XIPr5EgaRcT7tNGmwmHhG+IMCnQqkymQXiCNRXs=;
        b=OM76nWr6HayL2kV+UYcw4lW7S91M+t5SSepyjFZhBLxvrGmvNHDBuw3ehbhbpWQkNq
         kwlCxdsqQTd//4xImeUjh+LhKPYxIkPTBoWStAlJ7gAaZ51859bDfr7AD6rnnwc9aZ8i
         mr9DGtGsHsGA+isuMbSI4PsbPA2xBWRLNyTe1RnBWH3c+s3Eeh+L4mITs5G1F23TopYu
         wOicXqXndfq1f1DLuWqAdVUgEp0TVigTGGuUEB+QKKOkMxct/PTU2O5I+vCdtmmRIgnY
         wzfvpzG6tUeMtQ2FHtUf/tPYpPTwZroMrH/irhjOtTvG5WuRL2p2EhEITeE6JkcnzmLU
         vJPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114776; x=1796719576;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e4O6XIPr5EgaRcT7tNGmwmHhG+IMCnQqkymQXiCNRXs=;
        b=lsseGEnQJJou+hvOofmPExgybVhfQRRpd5vZ7d2PBCikku+/hkc4RKB1UfD94z4k8X
         T4tdONu3v3tuApD+4mcOZjrRI4a5XidSWnTis68WaXSo7o54gLgcBzv1ExOEqmqAH/Hm
         PycOU9JRHOnH86UOhW1Ap/GVDqRhzl2N6bAakTbdJVyPKIaxd4Luwo7DUX2y8rd3hYHx
         gfKkqKAcNyanFqBHp8/DpXTrRJZdh5tpayJ4SpqKIwyrUUcMdhLMlxaR2RwlBVln3jfZ
         TpDW6gWlLQeleJ7jaW7sS8HNgtulDYuVlgsbsa14IQPpK6V5G5EBubV+8DpH52g1RuZw
         /9Vw==
X-Forwarded-Encrypted: i=1; AL+hErEJmUuOXLHTAeo84cTvwmpQekJBhcXFJrEh6HB9DP1GUrqdoAiQJgLqVUVm1D+ZQSXLvOyEVNp8aXHVIxvYrA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/i1yNKNAh49Y7BV+kELokt850DiPFowuWwrfxzJi1u+udsNK2/
	2e/T5XbPW5h41LcXno2GKfdJw2uASF+ke6z9BaY6O6P1eT5hRn93v64w8ZMTvjxUdmX3/LYff0D
	YGqAL3pwI08c7VTKZZiPEqt07JTFCeFE=
X-Gm-Gg: AZFdTZdkjcxEfn/LwTsaot3cG5f1ABK0CW6O1EP8UoWBgGJjjX27+0MGWIPLSjd6IYo
	n28Od7Abq+XvAeayZadjSonC6dwrvNbIS1a29DsRCKK6DUeeZTPOKP9XzF1tJlravpA+azmkIlO
	5D8vzo7RBttk6UidBqQ/WSiCbt0FrDI5le2BcmDdroPCYpt5NbxKgvI8w9+vc4d7PTrhK5uI4Qg
	46+XHh5oXAKVONPJFTHmD0n8/ZQkNW02mNlMXFNoevSBRztFrqtsxAhzyJJ8ZMzsGKyKaTHsSGx
	1ITBzMEqnMfCMb1oSs9ZTWxGwyDicMr/JNJ8TGJdEzlI2hW1U00jL3DhS5sB8J7EySWi3IyxGQg
	hxc+PwRczHIc1wHCglWZWhI+mPnoNiWXZbpl9
X-Received: by 2002:a05:622a:4d43:b0:55c:96a1:b6b2 with SMTP id
 d75a77b69052e-55d76a6f482mr629775341cf.13.1796114776167; Tue, 01 Dec 2026
 00:46:16 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130230914.739923-1-tomo@flapping.org> <20261130230914.739923-3-tomo@flapping.org>
In-Reply-To: <20261130230914.739923-3-tomo@flapping.org>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Tue, 1 Dec 2026 10:46:05 +0200
X-Gm-Features: Aa3M54peQTBaIs7WmX-Qf277PfL0VhZZQuNiEZBAAzze58tSjA3ECaazqqO5gX0
Message-ID: <CA+YDrKDtdQmn=yLQb+CGriZ-Ayb3P0a2LAz20gZszeW1jvA4Qw@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] rust: bug: add warn_on_once!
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
> Add warn_on_once!, the Rust version of C WARN_ON_ONCE(). It reports a
> warning only the first time the condition is true, and it returns the
> condition every time.
>
> Move the body of warn_on! to warn_inner!, which takes the once flag, and
> make warn_on! and warn_on_once! call it.
>
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> ---
>  rust/kernel/bug.rs | 49 ++++++++++++++++++++++++++++++++++++++++++----
>  1 file changed, 45 insertions(+), 4 deletions(-)
>
> diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
> index 4c0120314cce..9c32747f4cbe 100644
> --- a/rust/kernel/bug.rs
> +++ b/rust/kernel/bug.rs
> @@ -159,10 +159,10 @@ macro_rules! warn_flags {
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
> +    ($cond:expr, $once:expr) =3D> {{
>          let cond =3D $cond;
>
>          #[cfg(CONFIG_DEBUG_BUGVERBOSE_DETAILED)]
> @@ -171,12 +171,29 @@ macro_rules! warn_on {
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
> @@ -205,4 +222,28 @@ fn test_warn_on() {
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
