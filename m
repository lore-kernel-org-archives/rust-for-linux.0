Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838912;
	b=O0tAf1HyFlOZWn1rP7hbuQK1oZefMWxS1DLUNn7fIeWRBWwrvmRB/J9BiECF97MtLOx8
	 /qmM51jBZTPdcwgU2vsKGB0bPYGgTWqaJiQFcRzUbr8HA2aAlpfwODfItzGEftFqy65uC
	 3QIB/upmPW20GwV21rg8jNs2RDeaEm+ijtTx0Yz8KjfQQE0B0v5rx/NRNe2aeb0+gy70N
	 avnxFGQnemq5Y9Ks6DrsmwvND/klGpvz/Z/JrSrtMEUZu+ZJ9PWeK09YTc4R/tZIGMVUs
	 nhhvKhq6n2u9Ct5uhZcT8TVXC2sxBLE8JaRG95ZPpgmXgjE7LA5EyeJdCoIckx+jvLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
	b=FJxd1TDZXpu+cbACjwTxcI7UJ1RIKq4s96d/B0JkYlLaHjvBJeA84I3M7eKIU1E0D3tw
	 jyNh0fhblYNdaAuzwkq+ZhH8kOu6YhVpzSiaZo4eAFFYWDVeB8M0go3IAhQVBr+zlKink
	 A4SxgzvdG1EonHj7inmLVl2E1rK4gay68LLNICdfcH3szaUJmkRGwdUIRxjejuSz+3YIi
	 fTvBEIx4GL/h88Obwh3IGLIA6QAb5MATmdYfV7D021IJmLxDYSd42jYTczIsmW3o9EB7z
	 o9bEiPgraMJ6s3830PzvD7tM0MpK4N3LsULg74bLqBBw2SqZGyItxK9R5QXZRKGcKGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gZ+Ku2yr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D53606A31A
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 17:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gZ+Ku2yr
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so909644f8f.1
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 09:55:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838910; cv=none;
        d=google.com; s=arc-20260327;
        b=iVLJP1OYuXoIu1+dKPJrRXjML5U6HjtaAvGlN7JyfEWpJY8vhIFHufz7x4rFWbbmq3
         EqNZi0E7Z1WN0TN1Tm6bvU3d58HmcBD6JFr7JKoZB0EeM2LyQHpdTJvKglM6fjiq3tkF
         jv5GLS7ujXVFCDQ+bGTsrIoVZFf4u5mjCJQppIvsPz9YqqLn9feLrxB4fJFbDRoqNLGo
         5vuWg/vMwL/ESxb0JrBKDnE3DbvszWGsaIFGVt85wRusL1aw5RjenHsYEUMg1Dhsrtbo
         d+8E+ALoyi+SkS2tdPmq7xPzx26bsFap5ZfDoK9v4zyATpG9Qf3qtHNHWdusqw09rK0A
         0v+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        fh=QgFQFAb3IhE3GjvxvmPcDZOUSbxSoJBFuFvi36vTV9c=;
        b=XgLGeviXHFcAEHWrUZWTJKBH8EfKHXhEmNv3Aw+4rjf+n0XNXEz9QHmfrPBSofkeIw
         mOXiUUykQJtyQ/HEzQbyY7nSfPjp2YYTbH5BxnPdglJ4/R+OZ6AOwSpBWLgyKf4najci
         4J/4cm451oayogJ455+AeoEbr+YT6CCIfjKx5e3EJE5jEwScuzio7XD8LgZ0h6jf4uQ4
         DTuhmr2Myczj4zpFHERrMQ3e4j1DBLH1F0QQwAnRt/ejtCrrEwbbt1kUjkRhehpZRDr2
         c+3hH8FgYGE8x8+R2H9DGxZ9JBEr0cMoLsucRIE2Pso5i2E6TFAgXB4gfDZbLcihDMZN
         HaUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838910; x=1797443710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        b=gZ+Ku2yrvazLuO41DIcXFyQ2aQeA1DaMhyEedZrdfHBMFb59a9ybjCLkzCWzGtj2KU
         tp+QT0pJsHbTOJ0I12gjXMJ1RDuwkrBvzqJ6aGj4TWu0v76b5ezr8LasxtgDsQE3TtNQ
         X9HdcfgTf6zZPUknkiES6Spu4e/n/rcqbywzUwsRxAY4LpVihCXEWMfGF+TvI7p5L+P/
         J1y86XPeAoTSXw0HL1oCwqE3Z0RkUD3l0stmDZdED9+QUkKm1vpiRVrK6GLTrXDycEOh
         kOuB1RUApm1InDlBggWUyqW67TpMg4vEUKMGb64wpk5ZZlbTzpghXlbfZjMx+V2QTvxI
         2wUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838910; x=1797443710;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        b=aarze43Vsr+3087wjGW7GAkaxndt3S5eN2aWQkMAGMeSXqEmHp++yrkUtzJf7ooC/a
         cxb1HQVHpnJUka1k0Q85WHecVL9XMxGk/1e6vMPx6sElP4VnmkHm7rvmBAlVGnhM214P
         L5VsAYprHjsbcgbV1Rc+hAAi+MUD+GQ4emxU5RY3uxTBcXyvIj+/kPLBBc0L6OM+hJKY
         iDn4rDOeAqirfn0F/l7I7AcXD8Abl/zjl30N4ozKS3ewVrgxGnvgOdeZiA9esxQW1aKq
         xVR9EoBiIBRb4l5RBzC34UepuwOGk70FijS8pMYGiBzLys+sOOZLy95olg+3noIQvYfI
         EQXA==
X-Forwarded-Encrypted: i=1; AL+hErGUucqxNkzHqProKXk2afsP6UbVI5WXChPiPeQx1ywp3Tmkf4gZHRf1jwBCkqIgLPU2kVahpwP8TYGmvUbkDQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGglVL/1RNuY/jMKsNxNW4UXHjugJ/TMZ2tdveo1ckqeqJftMxP
	fDGdZ8MbCaJ/lgLug/Fyp9aufo4/lr/T3Ohx/IKwAtIjIgSP+ZwyRUmYHwqzhoChd5WRAmikWcn
	93PV3j03qmDhFs8KJ6aClr+cG6LFZ7exF28Pi/j/D
X-Gm-Gg: AZFdTZfcc0qJdQEIO3lbkuR16OBA+mfOSDqB1i5SLjhGHdK1KCayxVG7ZJKEvwvDrxz
	wRYZNwCteGDvUKuSnG4BXXcz1OejuyLWdmzjO5QbL2UZGUIk4fyyWZUnJXwgGVnvYjKczMz/90k
	jg2rd3uhJpVHzxJ9pup4Jd1GHhl7Z0X5de1BH19DZ2J3U6oydKk+xXNJaPI8rxvZNj+X/UIHiVy
	OLunhBN4fAKzJeuca3LRnBMLgITycxMNPMbkL45sbpWx118HHEsRUuEXimXFPeeroEtDqdGJ4PK
	a4RsRGHtxEwaT+tWH3Qcsd0/AOpuWi2TUlZivDBtHazcuCCtNPs4hRixUZcMJR/Kw81mevIhJ5Q
	rYky+dGFxZCBsGbDn3oQDWZsfumw+xPgtqdY/7UtpzgOc6F57F2RsNtosIw/On7CVJmYqqeIHzA
	3QtVr/nlJtSTGczhcf6uZEmr+82A+6PQTEPYFEnVloAqtcBeRnRaRV5jAbUG9r32kPeiYXtFEba
	emAvviIR3v2QIwZ5MxsAdbLwz+TjFHYbauMf1/fZcMmaeG+Zk6IvOUgnPjlwA==
X-Received: by 2002:a5d:5958:0:b0:48c:4f6f:62e3 with SMTP id
 ffacd0b85a97d-4e04879880fmr4679264f8f.18.1796838909501; Wed, 09 Dec 2026
 09:55:09 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
In-Reply-To: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Wed, 9 Dec 2026 09:54:58 -0800
X-Gm-Features: Aa3M54o7liwidqvVlmLzTuyzQ9kqHXxlQFTdE3GvoBYtyVvGWXBJNXbXh7zKPl4
Message-ID: <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com>
Subject: Re: [PATCH] compiler_types: Disable __counted_by_ptr for bindgen
To: Janne Grunau <j@jannau.net>, Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:37=E2=80=AFAM Janne Grunau <j@jannau.net> wrote:
>
> rust-bindgen fails with "use of undeclared identifier" if the counter
> field is declared after the field annotated with "__counted_by_ptr". This
> became apparent after commit a1b818879100 ("iio: add __counted_by_ptr
> attribute to channels in struct iio_dev") added
> __counted_by_ptr(num_channels). The num_channels declaration follows
> channels and results in following error:
> ```
> include/linux/iio/iio.h:663:56: error: use of undeclared identifier 'num_=
channels'
> Unable to generate bindings: clang diagnosed error: include/linux/iio/iio=
.h:663:56:
>     error: use of undeclared identifier 'num_channels'
> ```
>
> This is not the only occurrence of __counted_by_ptr annotations followed
> by the counter field declaration in include/linux/. Work around this by
> expanding __counted_by_ptr only when __BINDGEN__ is not defined. Bindgen
> does not seem to make use the attribute.
>
> Reported as bindgen issue in [1].
>
> Link: https://github.com/rust-lang/rust-bindgen/issues/3570 [1]
> Fixes: 150a04d817d8 ("compiler_types.h: Attributes: Add __counted_by_ptr =
macro")
> Cc: stable@vger.kernel.org
> Signed-off-by: Janne Grunau <j@jannau.net>
> ---
> This seems to be the least obtrusive workaround for the bindgen issue.
> If __counted_by_ptr had a #ifndef guard it would be possible to override
> it without source code modifications with `-D'__counted_by_ptr(x)=3D'` in
> bindgen's CFLAGS.
>
> This currently not a problem since the problematic pattern is not used
> in any of the headers bindings are generated for. There are downstream
> drivers which use bindings from linux/iio/iio.h and there have been iio
> related changes submitted to rust-for-linux recently.
> ---
>  include/linux/compiler_types.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/linux/compiler_types.h b/include/linux/compiler_type=
s.h
> index c5921f139007..99c1c24e03b2 100644
> --- a/include/linux/compiler_types.h
> +++ b/include/linux/compiler_types.h
> @@ -388,7 +388,7 @@ struct ftrace_likely_data {
>   *   gcc: https://gcc.gnu.org/pipermail/gcc-patches/2025-April/681727.ht=
ml
>   * clang: https://clang.llvm.org/docs/AttributeReference.html#counted-by=
-counted-by-or-null-sized-by-sized-by-or-null
>   */
> -#ifdef CONFIG_CC_HAS_COUNTED_BY_PTR
> +#if defined(CONFIG_CC_HAS_COUNTED_BY_PTR) && !defined(__BINDGEN__)

Why aren't these guarded by a __has_attribute guard?  (Guessing the
kconfig check guards buggy initial implementations?)

>  #define __counted_by_ptr(member)       __attribute__((__counted_by__(mem=
ber)))
>  #else
>  #define __counted_by_ptr(member)
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261209-bindgen__counted_by_ptr_fix-12d0a13be21d
>
> Best regards,
> --
> Janne Grunau <j@jannau.net>
>


--=20
Thanks,
~Nick Desaulniers
