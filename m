Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143611;
	b=2rd7YQS9e/alEirr5Qsb5OB0/wGTrClX3DVKPNt87EPQp5dS5ryvkrlRFIVrAY1oXqf/
	 ZpSbSQZkuyMko8uMJ9heppcYdbBQLF3iCq84YZaefJ2szMB7mKnt/1GDYRZHtcuQKclK5
	 4ZPXuW2HYZUOIw0pveBJeggxI9zsEkH4bFGLSKl2/4LlbVUvV3VciE5Qq3DlT9XPA4d1D
	 UnSOh7BbVtQHaYBfUR1+QFNu0gu0iHZUOj1pBkuB3tgWOYhKIXks37SblUp20X4duFaeH
	 RR1JRFG6KzqNsJaT0aDL5ElZl8MoEiS8qBGnkgiuKAM2BzPVw0YPDSsG3cDlIl4zyhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
	b=mFtmPfm/gr6tdEKGUWzVG+y57rYAhis14Yuz9FFjSj3RSEdDcDBJzAiICBS7B3qBGu90
	 UKRUCPknXMROuzwOJdYM0MNJXxjyP9aia+6moqysFt5i2M44xG+fMSf0peaWhNOYHBnRU
	 9Z+9rVER4GJvape4gPO/XDGpGiBtx9koC539bt4/FcLw3MZiO/o5eCglayUI6XtZnP8PP
	 vu3LLeRCFVllBGShceGIRQPV1gu01/98HNXX4DWXfDgviWYtOv07XvMumVpP/SWPfvFBC
	 MMuxUgbWwg0ov1yKTCtWN0qMNC3wOXHFKSzzfTKN8+PPTbAIUSTBSA9VtPF9SzdQGEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DFG/2SiQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55E3606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 16:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E55E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFG/2SiQ
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c34ba1de84so228771e87.0
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 08:46:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143609; cv=none;
        d=google.com; s=arc-20260327;
        b=sR+hMuRmpK8i63Jww9XpWBKLUyaGxsMGrJbmMOae7InYlqo7jXZy0gfymI8DzJDlKl
         CbLLPPWu5ghlugpfhomQ98/GoIf0Azb0nNjbNNVx91kJTNv/OiH39mSy7+nutFtqreUV
         gdaatnbldWa1TadFmna2t3a2bNHw6+ZdVTAMB+5Ey+WvHMW1BlFJ8fNqvrcN+nBtPHVY
         igSkooa/xBun3ByuU7tw3dES/eXGp0tTGqNPt9nhtxDTqD5ydG4Sg3oAxFvh1Xk0QgF3
         7o9gYubawFDZXIdv5dtB6WQLBpPV7WEDuUZCqnCRpB17Ew4Z/sPdxg+hsaZLr47GUxCf
         qGIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
        fh=m4PyskNgCggqpwswA/0BiYrqaCD29FmoavXVxhSWLwo=;
        b=oHvVplai7u+o37Y58pMpRg36/gBkFJHeANpYxnDU741NEA3jBnTNXDxX1JsplTElL1
         4KscWqk60PSxavAxyc4hitrjOHAXrSFQjfcXBhShbVDr6QRrOcbylyoowhDEvNyJGHaY
         Ez4LMEP4PkPX4Qk1X3vthJRvWapc+r5yJYPwgQ1DsRi83BuIGascKmDerj35i8x2KxY8
         sRPhkL/8Fq04DMf2W6tdficUMXNwbR/4R2CVBlOtNYY50wVXcNIr+Wi1c+sILsmP4iPK
         hxO23aoknCK1DlBaFFzJ7jNvZcaHcVT0O+sdcOAugODesojn4fJWx8oIcOmO1aGpfskw
         uweg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143609; x=1796748409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
        b=DFG/2SiQ4gxjICqtQHbtt5RgV6XkdX9NdD3s3tvpX88l9GGSxlObgtlwQvQH5APCl0
         Uhfq6MY0aqFrYm5hi616FQcOvstvOJOjRbBHZRVg87EiPXm8U5m5Ko+IDyYcm+YUxIWm
         VgN9jSxZ8R3g86i5jdeUeNjQ6se2/5kIXF8scGQW/dUSJhVPtcm3rJNU1do7aTJ0ieff
         FWfVt37pUW3MmWeKkA6XSlWYPKDaCo3OXx3anFMg3o4J+M+YmKTwMos6IULZpPuoWBEk
         exo6fe0miGNULhqoRiInyaADI2NhUKodIiLEjhoHX2m7MJ15YHuvlfIJFzeOnQHCDaHj
         WeaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143609; x=1796748409;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
        b=hR3Z7S3T0TQcyT5q7rpRrR5Mw3EjyoSssWnXt0YuuNmVzv570DMNOe9eT5dmOjtr8p
         PUbrVN39G2g2PXjShYAnuZbpqoPjSdPfcqWIXIiLtjPvzZJ+4T9Y+c6RtL7PFhmVNVqC
         bMlSMdaugB5xbHd4t+W4eKAzB1M4itT8gE//yJh9DEwGXWFQQdVqpC+3X8qnfZN8a92a
         hZ8hMEPODx0Dhxgxtmq3mRISY5zv2SPhnemg2AJnF7NdI8ibYZ/gGd1IM8HD4kGS564n
         4OQogHi6aqs5yvMv0HTjGWlXWBvhD/ZonZVsZcyfkuqSPd5kK61t+siEgHnRCPCA+9/k
         5Ifw==
X-Forwarded-Encrypted: i=1; AL+hErEZ33K8D0WQdFD3MHnmuDd5Meo6Vsz8bvED1KV2nVfoav3oBe8kwL2EVE4d96LH+qLg4eEtEIbrJ5UpHhOxAw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+WhvmUe2MFNrlR3nAYLfPVIMPLTKoAwuy+brwznJ4gC45FJ0Bb
	wdvWd5MRuv7Ffaweb0HFfZIVKDhnvDw7PfqekWmfpI+atF05agcWcVIXnMvIsNNngGc7qXqY7uW
	RV7WuGTP9D3dE0uDilGslIlaqmr279Z8=
X-Gm-Gg: AZFdTZfV/nk5EF+cOK5fgVbTvqzhTL8B8b0toZbZ5d2XuMiKbAO2U5RVzQgAZSyl2ip
	aXPQu1GpwcgmRt2rtfg4ms4ag+DrE7eCC9eG6AfkwSLYPzpvhkNjNVLRSHWpSVYpE4uf5n1Ri60
	i04nyZLyvjf5uIiJEfgCbzuHMl1PkGZ80PPOx1OohwCGzsCfmdC+LiketGlgV+NrzZN63TWggyV
	YypK5na0uttJFoCBKKTjbJSoOhd2jLZ4JXhF/V6qbCmGKMDYNi3towQKXDOXre/pk3JNk4HCa3U
	houAkXlvxIVEG0HjJPhs2bxagRwboL77jffkWVyWhqfqwgB8YJQcOeQOtKZC7EJvaGtaBWZuSYU
	0OhVFNF3atNdPoy3Bqrg2WArU7gOqBFOjegC07HwL1hyxGfrOP/+m/yxtjU9IgTJrdYYkndbmKR
	J+hgwC4/J+aWWxOOBDOcih0Y35eAyHHHcj3qKqMFnUrbC5LB41E3DfM6Yef4MqFy1r8TE2G9Gl5
	kx7M/Wt3Fm6WgPm8j/D4MPjQ8kD42CLOudZNmi0Ko63UzR95U+Ekbz3EfbeDM0lQNi47S/W
X-Received: by 2002:a05:6512:2381:b0:5c0:b5c:4084 with SMTP id
 2adb3069b0e04-5c1bc69bf21mr13477490e87.1.1796143609151; Tue, 01 Dec 2026
 08:46:49 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-fix-rust-build-error-modversions-v2-1-1c2271cbcab5@gmail.com>
In-Reply-To: <20261119-fix-rust-build-error-modversions-v2-1-1c2271cbcab5@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:46:37 +0100
X-Gm-Features: Aa3M54pcNWRbmz8FBiULx-gALZ8K5fLNt-1awAB3CpY2xrjGjYuUcNOOX-wLKEk
Message-ID: <CANiq72n8uwO5ST7Rw3ihFnpw5F5-=D_Akm=YERQHbmw2A1syJQ@mail.gmail.com>
Subject: Re: [PATCH v2] rust: kbuild: generate a symbol version for rust_build_error
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Matthew Maurer <mmaurer@google.com>, 
	Masahiro Yamada <masahiroy@kernel.org>, Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kbuild@vger.kernel.org, linux-modules@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 19, 2026 at 11:19=E2=80=AFAM Peder Bergan via B4 Relay
<devnull+peder.bergan.gmail.com@kernel.org> wrote:
>
> From: Peder Bergan <peder.bergan@gmail.com>
>
> CONFIG_RUST_BUILD_ASSERT_ALLOW exports rust_build_error to modules.
> When CONFIG_MODVERSIONS is also enabled, modpost warns that the export
> has no symbol version and records a zero CRC because the build_error.o
> rule skips gendwarfksyms.
>
> Let the existing Rust library rule run gendwarfksyms for build_error.o
> so modpost gets a version calculated from the Rust definition.
>
> Fixes: ac61506bf2d1 ("rust: Use gendwarfksyms + extended modversions for =
CONFIG_MODVERSIONS")
> Reported-by: Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>
> Closes: https://github.com/Rust-for-Linux/linux/issues/1201
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>

Applied to `rust-next` -- thanks everyone!

    [ For reference, the warning looks like:

        WARNING: modpost: vmlinux: EXPORT symbol 'rust_build_error'
version generation failed, symbol will not be versioned.
        Is 'rust_build_error' prototyped in <asm/asm-prototypes.h>?

          - Miguel ]

Cheers,
Miguel
