Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197950;
	b=h+4jRq2TsBAP4BuiNjsrns80Vjpz09OQ/vosyR4C3X/09GKXGeLZHmRzQuNUsZ14VGnv
	 YOYIlxBhbdE2zZsn0bvWlDoCm6mmea60Zm3cF5zjoHH0Q3eSB+4JXv5xHl9zKnV3HWW4F
	 2D/ii52zmZGzrwXRXMW8UtiCW7njoplkh/S/Aa8iWEP+3aCOsGeFBt/t6gYf3b0dURsVT
	 PKAQGG/Do40NTVIusQrw6/FVwVTZuois+hGtPg0HNqu66flSAga6BgQqvbTu6NQhnBUAi
	 vYUKG/OuTLTy9jInvw2PYAoWTE9X0VmB2hYeX+jI2cQAu5F937+23DYNdBhriZKm2ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cS2ivFnbNviRTMTAikaeFE8WBeg4/YEYxMjBDFSaFYM=;
	b=Ny6JumjT+l7281kHa2ERXw+4T4Gz2Hhu0K+Erqs08VQ9xv7BZHQC/KOljmkuDge7JI+H
	 OdXEkxUp6Vk2yMmQx3X1zXk0f6W6uXtrysqpOGHqL/K5Fdju8VE9wEOsml1v4htEgm2rp
	 Jsv0IGjh5BBfvKHtIB+Zh0349m179QDtaBZb3q6WibWJyKi5wMbE3+hLyqqurDUod4/Wi
	 Z9ayPOz6/grPLBcstytwZOyaLN2AFKL8dTrUiraB/k9+gXdrr4XYFzkJQ34YHF8b1eDuA
	 MfhKA5o2smT4lGo6UY0GHr7f1XeMwKB8d0d6fRCHjzcLV8bJgrbwW3pcvUqDwMvNt0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hAU/mK7K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FD9606A32C
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 07:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76FD9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAU/mK7K
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92107df3f13so120096366d6.3
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 23:52:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796197949; cv=none;
        d=google.com; s=arc-20260327;
        b=oKfrGa0NCLowZD/FXc9wWgyuMKCmav2Ydj8cG6PMVxw2kTXMlF+EZqPZhYV/UR0/d8
         ZJRug0W5/N0JbV2JifMdolPpnhEiAo22otnjDbLTelJnkpFWef0nf8cNSrzKIke2kTdy
         vJk8Av8Nb7o18OtdMZzgoNHUR4V+DlAJPKOyTp387HQwlBpO+PTUfWVbUgLO8cs+Rpan
         6e8s2r2NmKXjfXWQgquwW2xQNjE8BzYRqf55RZloI/Xe/qIAboZ5I13b3wn3O9ZmVTfJ
         rmPJI5+Lag1twXpicj/vdWU201701aTNN2NBRs5OIch3KFhB3DCvaT2Hl4EitcAW76Z8
         mbUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cS2ivFnbNviRTMTAikaeFE8WBeg4/YEYxMjBDFSaFYM=;
        fh=+e1ZnYhipWFqPOTnl1vv1kU8TZIWhEXIj/cz7OuiszY=;
        b=iMvEeqkamYFnG+iBRtLw6Yy5HSXsfpD1fqzK3n++Af2aZBu6ecfffHQPLtzde3nLUg
         sTzuD05AZCD1oJe0q89fF2FWpDlEsZeGSlWKLScYy4G765swT51/x3COFVZc0U0gQ6Gl
         rZKD/nXe96ZtwV0Og0EHXkCvqIfUztlpsQKK/k4dh2XIcMJ1B2hgLOqBXmJsXW4FiXg+
         FeAn2WYd5odfk5Sd5W475SUx/vZh5FQFQhqXALy3ILDrov+v6tpcgowQNIUK2AMIfveG
         DWifTxYGIGU5cEt0qSV83nshPEZ2qpgibqHmwH6FDP7pI/1yCGYWV+aqjky0r1pd1Bm9
         rr4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197949; x=1796802749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cS2ivFnbNviRTMTAikaeFE8WBeg4/YEYxMjBDFSaFYM=;
        b=hAU/mK7KixOPDIlXTOc4/2X1p6qrvZ11Ie9qP/N6MaJi3Dbd5g+oyx4fpHmVFMD7qc
         0Mt0d17ly0ON+db6IyR9MrFSSKSjOfvKKY7NTIE7Y8mYkFd/atmpwkmyi67pb6Nczpe2
         Bp+sWiwb++G7n09YV/+E3Dmoxdqmfsz9m06EkTNoByEOmwcDAVoss+Exo3HYQV6BY/1V
         d09zdX/TqhvH0y+HJbpJnWcMo97+fjwcfrcMIxHj+Z8+8Leg1NSiioiUNRYiQFqDk3UK
         wApZO0WBJg7//7XGEps40SO9oJ0+gSTKu1/1zmOFWq+f1iCU80k6dvX+3iAwrBm6Q4jR
         K8Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197949; x=1796802749;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cS2ivFnbNviRTMTAikaeFE8WBeg4/YEYxMjBDFSaFYM=;
        b=WiNcCtqH44pQwNfjtJR0dxAhO6paiUExCB07G8LC2RR7HhcyOY0y/JLqixH6pQ1Ete
         9Dw+z+ciUFbsg76GkrJ84E7bdPtbBsPeiXDh1uoz/VkLDa4ISRgpitFb7g4yhIaZURFX
         bFfXxQlHOKPPzEVbsJPkw4XjTdGoeUvvGzHvAkav90setTAjHuermME8nv0gQ63+BJYh
         CExN456aMW5+Bhpx/+uOJRkMobfXf6pp2zObhCpmqxEWYmmZK9uuk0wWnMF5eb/rByhk
         NGIGPWiS0gnNFPI1IsReWliNbaSnxQny9OiQfApzQfI8PDE5v/w0WPcNPyuEKmh4gQk8
         zUFA==
X-Forwarded-Encrypted: i=1; AL+hErFO04cjLgft8g4JXWUKxN59yHe07agNhJkmYoG4/36TBt9ysDdanUiwP7aUzas16LhhjOTU122+g4wsJ+0aCA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8x4bgBe16yFtUaVqka/Ja+RHF5uQBuzsTGqo/6gFMfj50SMGv+
	m8wta1/HvG2oW3qWNw+wWKN0tU53OPwMyjR01nzI/zy3WvNUAkTjaD2uWmrDV2jE7rSC1uqywLj
	IaLr8I1CQ8/QOfOyNHfAxx8H+wSTeN4M=
X-Gm-Gg: AZFdTZc/meE9obCJ6RZ+bbpemy3s8JvRguagLpgfguqBmyou5AZOsxacZrKjjsYRhf7
	eZhjBNRpxdqBQGTVogjWB8r11CBWdN81MyomURuPv4w+4jkkH+xdFAmvm8zF8dIZirpaawVfdza
	FuAI4U1S+wDAAuIdQ/sqiR/2d5zQVKTEsUse46u1HIIsYVd5zygzMKXlQ1GfyVPT1MYLVT6/nSr
	Yem7yT+YkuI/RzFKYgULRRNeSgGGeXOk3cuz31N2RnRwuR0bNEncqvXAVMbUOfV5i5aaTTpLi53
	8V9uAX6fAJLLIDD0MClrbLTWtGqgQ5lo7ATeCaHiSqk5oySUsRXD7zqxbYDJrUUYHtNd2b3TtxS
	M+u6Fi7gkt1d1NBkpoOJAgLy5D+fP1YpM3eVY
X-Received: by 2002:a05:6214:f05:b0:921:8e7:9cef with SMTP id
 6a1803df08f44-921653b61b5mr557697776d6.45.1796197949485; Tue, 01 Dec 2026
 23:52:29 -0800 (PST)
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
 <CA+YDrKCR2gVVbZUh4iJrLnJXcrg_dRWxiqRjEyzm3Xgi5PKmdg@mail.gmail.com>
In-Reply-To: <CA+YDrKCR2gVVbZUh4iJrLnJXcrg_dRWxiqRjEyzm3Xgi5PKmdg@mail.gmail.com>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Wed, 2 Dec 2026 09:52:17 +0200
X-Gm-Features: Aa3M54oTt7XaDVWDUMMYN7kzaBUNmObQoA12w4DTNFHYAVnqWzvWVnCrFgf0bhY
Message-ID: <CA+YDrKBDvGJYCOUOPm2_Jgtkmu2XO1eS5zx48jTwt4wXDn0vFA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] rust: bug: add warn_on_once!
To: FUJITA Tomonori <tomo@flapping.org>
Cc: aliceryhl@google.com, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

=D1=81=D1=80, 2 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 09:07, Ivan=
 Tverdokhleb <mbkchelofficialdev@gmail.com>:
>
> Hi Fujita,
>
> Thanks for v2! One small note: if you end up sending a v3, it would be
> helpful to include a brief changelog below the `---` line summarizing the
> changes since v1.
>
> Best regards,
> Ivan
>
> =D1=81=D1=80, 2 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 03:03, FU=
JITA Tomonori <tomo@flapping.org>:
> >
> > From: FUJITA Tomonori <fujita.tomonori@gmail.com>
> >
> > Add warn_on_once!, the Rust version of C WARN_ON_ONCE(). It reports a
> > warning only the first time the condition is true, and it returns the
> > condition every time.
> >
> > Move the body of warn_on! to warn_inner!, which takes the once flag, an=
d
> > make warn_on! and warn_on_once! call it.
> >
> > Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> > Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> > ---
> >  rust/kernel/bug.rs | 49 ++++++++++++++++++++++++++++++++++++++++++----
> >  1 file changed, 45 insertions(+), 4 deletions(-)
> >
> > diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
> > index 9efb63e00355..add9fbfa4fc5 100644
> > --- a/rust/kernel/bug.rs
> > +++ b/rust/kernel/bug.rs
> > @@ -149,10 +149,10 @@ macro_rules! warn_flags {
> >      };
> >  }
> >
> > -/// Report a warning if `cond` is true and return the condition's eval=
uation result.
> > +#[doc(hidden)]
> >  #[macro_export]
> > -macro_rules! warn_on {
> > -    ($cond:expr) =3D> {{
> > +macro_rules! warn_inner {
> > +    ($cond:expr, $once:tt) =3D> {{
> >          let cond =3D $cond;
> >
> >          #[cfg(CONFIG_DEBUG_BUGVERBOSE_DETAILED)]
> > @@ -161,12 +161,29 @@ macro_rules! warn_on {
> >          const COND_STR: &str =3D file!();
> >
> >          if cond {
> > -            $crate::warn_flags!(COND_STR, false);
> > +            $crate::warn_flags!(COND_STR, $once);
> >          }
> >          cond
> >      }};
> >  }
> >
> > +/// Report a warning if `cond` is true and return the condition's eval=
uation result.
> > +#[macro_export]
> > +macro_rules! warn_on {
> > +    ($cond:expr) =3D> {
> > +        $crate::warn_inner!($cond, false)
> > +    };
> > +}
> > +
> > +/// Report a warning the first time `cond` is true, and return the con=
dition's
> > +/// evaluation result every time.
> > +#[macro_export]
> > +macro_rules! warn_on_once {
> > +    ($cond:expr) =3D> {
> > +        $crate::warn_inner!($cond, true)
> > +    };
> > +}
> > +
> >  #[cfg(CONFIG_RUST_BUG_KUNIT_TEST)]
> >  #[macros::kunit_tests(rust_kernel_bug)]
> >  mod tests {
> > @@ -195,4 +212,28 @@ fn test_warn_on() {
> >
> >          assert_eq!(suppressed_count, 1);
> >      }
> > +
> > +    #[test]
> > +    fn test_warn_on_once() {
> > +        // SAFETY: `kunit_get_current_test()` is always safe to call (=
it has
> > +        // fallbacks for when no KUnit test is running).
> > +        let test =3D unsafe { bindings::kunit_get_current_test() };
> > +
> > +        // SAFETY: This function runs only as a KUnit test case, so `t=
est` is a
> > +        // valid pointer to the running test.
> > +        let handle =3D unsafe { bindings::kunit_start_suppress_warning=
(test) };
> > +
> > +        assert!(!warn_on_once!(false));
> > +        assert!(warn_on_once!(true));
> > +
> > +        // SAFETY: `kunit_suppressed_warning_count()` accepts any valu=
e returned by
> > +        // `kunit_start_suppress_warning()`.
> > +        let suppressed_count =3D unsafe { bindings::kunit_suppressed_w=
arning_count(handle) };
> > +
> > +        // SAFETY: `test` is valid as above. `kunit_end_suppress_warni=
ng()` accepts any
> > +        // value returned by `kunit_start_suppress_warning()`.
> > +        unsafe { bindings::kunit_end_suppress_warning(test, handle) };
> > +
> > +        assert_eq!(suppressed_count, 1);
> > +    }
> >  }
> > --
> > 2.43.0
> >
