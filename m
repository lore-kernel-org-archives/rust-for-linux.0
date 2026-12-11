Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000310;
	b=rrHd2+j52ZVuZeAoN7GYQX4xOghXEK2w/x8qBd5uT09VHApuOoTfHgpwnRENXPhakfGI
	 lpYNwMqXCdRIz2IzslFymsE+DmTHCmvwlCa5hbU8lvAATjh09X0URw8km1I2GtAN1RN4Z
	 EiFqyIYy+Z92AtFxDFtYvSqvFKJZPSBpNrcn/UBYPpQ0x6VCISfUaGbvDW74rxtYn4o0z
	 TC5XPJB1H5DK1yDw6g3Ard40n1UhPbuTq2Gs2BLf60iCsn8Yi8w4Wjhevt7zYiz0pgS+j
	 bWZLSPrqXcwiwTVY/LgYHSsa8iw36xjocrucxAmYjfBJ9Z9lpk6kH+pGfc+bqkzgUeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
	b=DxUKLU9Gs7K3Wc4HqOtgjlBJFMir60uXLvsugTYwvtxW127mpZiyWqy6RPHYuHXB7jSM
	 H9yrkLUGJfuNV9ct30yA6c5DlbtFiriT0o6+nhxy+qkv/XxSrb897YCTuzQk5x7JlbEMF
	 3mklerJ26SS7CjK2/C5RBlbfL5h2whXerLXqqmNO/8Ij25+I9SaWbUOi+o0LOaSzadE8u
	 9N9xtg9okck5y2dnuQFmJKh+fyN4ot9A/5NIrmppN++MnhKvWFRimk5GDhwZoHSJ6XIGg
	 82/zF9OuLhcvXOL/0FL3Kl2XIMX72rqT+ZwY3SafHBeA+ZLrGtbF28Ch+xDSnqzjp+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUqtWNHL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F12606A32E
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 14:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F12606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUqtWNHL
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so8887705e9.3
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 06:45:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000308; cv=none;
        d=google.com; s=arc-20260327;
        b=J5edFCin6bMNBDbQt9BW8DQ542cw3Y7n47U/0OuySy7gVANq+aglOiokSDz0RZ4/Bd
         TLcdjcTiUy7etGoN0+d/q3wMYK29K3ItmlsUcWy5C789/jxcU/ahJYx8oXvjErZZ1EmC
         xcM8S3twyDy/yIECDZ26EttG8hEHxiITf44fqRKNF2sRLOZTFbtQpZmGFfVoJvuN+Enw
         26+829LYUuAGvX26Zg22aQ3NGoZoPiVGofTnPJ4QbTzmpBFbKbet6k+/iucKfiE/Ryke
         9q1ZumncIWXsadX83WR+SM9NBJTCP8Zi/Okp7ykP/cZRNHPVQi/CbBMpVoaA+9tXuCOF
         Qd8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
        fh=c4rOSSCDNSU9knNCtZahL5FtNb+6nG0MLh3Xpvmvn2I=;
        b=PDbGEUXj1Ai+W3iEY8QrRY8zoqfkf65uu5qSL60VdY4QFDPQBK49r4ZBVeDqeiX5ug
         RG1qOjdQnSODjUpRLNpwNOMRhKiJ7FIvLR1uu2oeAxZR4Gc20Vip2P6mM0OMV6bl81pX
         c0JYp9jo9o9wLcs0E8Z3QNXqHYdj9lPHVAKrTbjLh6f1EnAFZeAQdsMoLwdGt2lbDE2P
         co+A7Uxka6TR7SACb4EFHgZQipfPPZHMKG2t6Rx3D5Xr+MgWwYDKxrFJsAThUOZJO/ce
         eWUylQ1Q/pUbAr8tliXluWsd9t2N9Q+ID2CY7JyS0DP3VL7Hh4jvj9RDVVMocKqNtJft
         fi6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000308; x=1797605108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
        b=vUqtWNHLFUmt1nQP5hyW/E7Mzn9PklnwTW6eddCiYkr9TE549HQmca70M1dkiiJw86
         JyIgwktshXKToNxcL3CNsxZ8fgs1eqCJktC48+tObYRhc2bg4EfyRvNcNckjnjRmrvcD
         lOFN4AzVT9e8Ec/yaxnPyratvLn83J/E3Wo+rxT1DyedIbWomfrd3WEHqCBvbIfLFsfV
         neQZxGjww5zWQY/kSj6GoprPggWLbd2IgJTQ0d6LTPYsXw7vySxT1KeJ4gEk1VRt8ohs
         a9PVD5PT68XicHQ/1pGVbmLd0JXq1fN82Bz/OGC6SQnXT4XvQCKLYmD7FmgvdTvm7S44
         stJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000308; x=1797605108;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
        b=bvW4lx8WlsGSONQlrBvjT2boP6F2h9LLYivM7/au6ysQ0elHFQ04k/4XbZ2EVeX+au
         FrCW+VH0gKjKDw1D/fZV/TGl8F5+GshnTeCcCp7+gnZf//UyFRLE57NXiHRQQEpRNLWa
         G3AMdSsIrwmnBlGqYnlgdV8L74I1n3Oi8ERsV2n7MxRIeGJa0iOPnxNAJp8onZo+OB50
         LWTMC99fv7JAKuBA/GoxIO8pHHFIMREsppQZebR8UeR9KQQK1+2jjB2I5F03XNwwmAIO
         mNveG5j/vcucET52kA8ysYkMKZohSUj+tTVzYqw6I8MBITxko/A+RyH70XxIu4OP/taC
         HvlA==
X-Forwarded-Encrypted: i=1; AL+hErHx14mIBB5maNtrcEeoUW96G0ZNRpMkdguVXyJ9OK58wsBrhdMXFBKUSWcX5v3pBsLjHP9mtH6+jymxrC4eJQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9inaTBTebHkFovcWIxI5HA349p5fLkuWKys8njBm1E7UPXBAB2
	N+sE31jSe2MxrW20OIZXG/tzh56zo/o8RLIrdEytRz7vyH4+200l+oDmA6o2rf21n9Lu6e9sBln
	1OIF41ENsSCuUOZ1yWGdJ/fpcXG6dn7c=
X-Gm-Gg: AZFdTZfEv4bVAU8asEY/Gz5sG8WIGU5pcP4DWoMnhSOMSY5IGuKWoKsxcKCDxbIrm1V
	PTkT8j2itWKbAHNZE+VycYwiamw7ahjQn4P7ml3e1UUvPWhqRCVbkvtvAvWKFhpNJcgi/s7DTKX
	AD3xcooYchA5Vd+4RddY1Fn0FgIXGuho0iUuphsPeBEypPv1Hx86KCgcj47YdIxullCfvoUdCoa
	aDbT7aTnf80EDsdvs9v/4ZrvFLUqeR6S9hUThzDmGfuI/RJyJoS6dG9Mi21RNr95569kEopLAu2
	IMM623TzRgE9t2fgThMyAn7Ih4rlh5DsAIZ87ef9jeiUxzBoYjmiFWrbu+1ZWkzNx4U+3LOWuWH
	cI6ShZZbEOTCzNpgcN+O1VGqUipqX4MUxnMNIciwp5POlkA4CV42Ttc32IOU9pyr0TLce2b9XjA
	==
X-Received: by 2002:a05:600c:8117:b0:4bb:e751:e04d with SMTP id
 5b1f17b1804b1-4bc27a20138mr54464405e9.13.1797000308078; Fri, 11 Dec 2026
 06:45:08 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-binder-review-13-v1-1-46874d536171@gmail.com> <2026121152-glamour-hunger-82ae@gregkh>
In-Reply-To: <2026121152-glamour-hunger-82ae@gregkh>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 11 Dec 2026 22:44:56 +0800
X-Gm-Features: Aa3M54qayM6tmYNIvRg8wBOxEvdvYOTyg9zGVSllMdZvfLmfmYeCVm3Zz53WjHI
Message-ID: <CAGdLfDcP8H4T=RYLyHWfJHCyLccAPrT5G2=0Tp8iKduvkE=PEw@mail.gmail.com>
Subject: Re: [PATCH] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, Alice Ryhl <aliceryhl@google.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Matt Gilbride <mattgilbride@google.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

Thank you for your feedback. We are sorry for the confusing submission
and the extra work it has caused you and the other reviewers.

We're a university research team studying Linux kernel drivers written
in Rust. Our research builds on the work that has gone into Rust for
Linux, especially the reusable kernel abstractions that make it
practical to write drivers in Rust.

Rust Binder has been particularly valuable to us. It shows how Rust's
memory-safety guarantees can benefit a driver that handles much of
Android's interprocess communication while preserving the existing
userspace interface. Thank you for helping bring the driver into
mainline and for taking the time to give us feedback.

We have limited experience contributing kernel patches, and our patch
management and submission were poorly organized. We will read the
submission guidelines and b4 documentation, organize the patches into a
single series, and resubmit as you requested.

Again, we apologize for the confusion. Thank you for your patience and
guidance.

Best regards,
Shengqiang Zeng

Greg Kroah-Hartman <gregkh@linuxfoundation.org> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8811=E6=97=A5=E5=91=A8=E4=BA=94 21:40=E5=86=99=E9=81=93=EF=BC=9A
>
> On Fri, Dec 11, 2026 at 09:05:20PM +0800, Shengqiang Zeng wrote:
> > Rust Binder registers its filesystem as "binder", but sets s_magic to
> > RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
> > BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
> > Consequently, statfs() and fstatfs() return an unexpected f_type for a
> > Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
> > recognize it.
> >
> > Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
> > The source already includes linux/magic.h.
> >
> > Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> > ---
> > Local patch ID: 0013
>
> What is that?
>
> Come on, this isn't how you do this, you know better.
>
> Look at how your patches showed up here:
>
>
>  Dec 11 Shengqiang Zeng (1.8K) [PATCH] rust_binder: report BR_FAILED_REPL=
Y when reply fd fixups fail
>  Dec 11 Shengqiang Zeng (3.3K) [PATCH] rust_binder: report EPROTO for tra=
nsaction-stack protocol errors
>  Dec 11 Shengqiang Zeng (4.4K) [PATCH] rust_binder: report oneway spam on=
ce per low-space episode
>  Dec 11 Shengqiang Zeng (2.1K) [PATCH] rust_binder: record extended error=
 for failures without errno
>  Dec 11 Shengqiang Zeng (2.0K) [PATCH] rust_binder: do not send a freeze-=
state notification for a dead node
>  Dec 11 Shengqiang Zeng (5.2K) [PATCH] rust_binder: check freeze notifica=
tion state before allocating
>  Dec 11 Shengqiang Zeng (1.6K) [PATCH] rust_binder: return EINVAL for ove=
rflowing transaction sizes
>  Dec 11 Shengqiang Zeng (2.1K) [PATCH] rust_binder: report death notifica=
tion allocation failure via BR_ERROR
>  Dec 11 Shengqiang Zeng (2.5K) [PATCH] rust_binder: return EINVAL for fai=
led ioctl argument copies
>  Dec 11 Shengqiang Zeng (0.9K) [PATCH 0/2] rust_binder: use stable thread=
-group membership checks
>  Dec 11 Shengqiang Zeng (2.0K) =E2=94=9C=E2=94=80>[PATCH 2/2] rust_binder=
: use same_thread_group() for process membership checks
>  Dec 11 Shengqiang Zeng (2.1K) =E2=94=94=E2=94=80>[PATCH 1/2] rust_binder=
: use same_thread_group() in mmap authorization
>  Dec 11 Shengqiang Zeng (2.4K) [PATCH] rust_binderfs: use the UAPI BINDER=
FS_SUPER_MAGIC
>
> What order is that supposed to be applied in?  Do we guess?  Where is
> the overall explaination for what you are doing here?  Why are you doing
> it?  Where is the "root" commit you are based this on?
>
> Please start over, make this all a single patch series, and use a tool
> like 'b4' to correctly manage the whole series and then resend.
>
> I'm deleting them all from my inbox now, sorry.
>
> thanks,
>
> greg k-h
