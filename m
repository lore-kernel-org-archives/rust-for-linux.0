Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797254781;
	b=Q1tGZBMiI4lwORt5b5Du70CI6XR4wh6WzCuixJQlXODQw2t/noI2AjJnkiD9UbomQLUN
	 kM59Qm1rEjnLzGE8lr/uy6EdYncrCJWcaV4ciBtXFPHHrnzsgFiteZB+x/pduEMor4Khx
	 bjVWBIlPyDjtCgPmGWDExHK41wNRR6Qgi6uvvKof4N+02mu4aMkmbeE56U4u0THVtYjNn
	 5dra+oUJT8uHFfLyRsY+EQYHHoseiOr83SAvo8ZTjgHTON76sULSF8iYX/VzVfWG1cr30
	 pTcKrDRn9singTfioj1ka5JaqRalzIqBVuIU50pfka9AI7+0YZE18Dc7ylhIOxLPpkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=b5t0N2Xbm3chjRrjGXpRRfMNiJYZTtYYku8Uhh6wY80=;
	b=m9U4lbeLG13YI2w0Uj52WmmTUtbDw0idVApo+bxPyRaScLhgiS2GBl9D/xjevchVwCVO
	 lc5q2q3WvejFmAL/eg5Dkjkw7oLcShT3r4wlVb2i5xEbhE6tmksCHlR1+bgootLoVFEUy
	 JHUqDIZ9H98/LS+6v6wf6Ru4ChJrGiF5d/IasjMHFNEWK/5jlxmIoeFZqG1ICvfoDg8t2
	 NUVp/yYAqLOE7tphzu4ErSN9Ile850TVOuGSgRcjPYynyLfBASwsQptmcfMD4LRK3MOL5
	 hXRF0VR/VhdiGVEqAZvmAw7cXoWT6U6YxDWy3Fx5KW6YuLDMbW/KJeW98h4eJO77rHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7MtgjCA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AB6606A327
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 13:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9AB6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7MtgjCA
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39f4c0791so346233e87.1
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 05:26:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797254779; cv=none;
        d=google.com; s=arc-20260327;
        b=S7flLMzpZyBrqw57pciZCz3Ib3dgmWaV5KY0Wd0IH18kd4DelNshrqrt0dSu/OMNhh
         wvq7kLryDQOldHmYO6teEutivOtFMvRbN0XINqZuvgioNB6Q0Pi9W/OIV3B0o2El6ktY
         pzkzpgweJsEE62uoXMGkwW63k47pH09YE+gVbE4QvtbVtu9XLrJWtZDRGSdbfyW9occZ
         NLdr3nOu4vRZhAYO7H87185bTHUpNLM4EHWO3ZpDFEd3l4CyGStqSfuX3uTs4ilaicYd
         ycvFPkuLvI30N2k/L0hThnvjRSu+OL3qjmZwOj8bLHN3oPLeRfVIxJBTA9NscI2FFLyn
         w1ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b5t0N2Xbm3chjRrjGXpRRfMNiJYZTtYYku8Uhh6wY80=;
        fh=5nhDXAd0Gu/alRnEIV2foXjBgckvC3JF9fT5ucopSLQ=;
        b=YGhVLC3u8oRMxySyZ3n7Dx9eiaoQ2IR1EGJVUYDTHC9XDi5vgwwkJCfJKhQFRi47ZC
         XtJ0b/3upBK6WpLys4U6liCzrAUNbWKAs4tRo6f0UmDG+f7veb+yaDrsppK+uwIGyRMY
         fWvSfZXp/9ZmKUaof5QTlEnGUZZZe7NfbP8STrCSdfzLdNP9VzjWGClU9HJzBAfAtOEN
         19MMok6UInLNjJD/U+nH6dp4uJVai5mNSXnMGi1a6yo2bjJ5ONmbGdQLTZgM6NUcgMys
         aVHOYrxKBXPCn5lIWJjVMdonIgEfoNfKjMWi8MPPuF5ZZhh7+9d8MM2wvN8Jy1uMtNl9
         il9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797254779; x=1797859579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b5t0N2Xbm3chjRrjGXpRRfMNiJYZTtYYku8Uhh6wY80=;
        b=n7MtgjCAL/ArXOfrql/UrZuaZm0Q6/Jgh7gx3oaEfKQ/6uyHd1JQX5g1omWdwaTnHo
         M1GmzK1Kh3YVFAc+cPHrXY3fEiRyPqNlRn2gn7S9N3FPn1FzDs6v/caDnfo9tOy4ggn/
         HWHzUX+BYDLbEO3fcxtvdgh5rZd4mU/1AAwH2znFGZSyErE7EoaXzgwsXzpn9Q7Z63dg
         CgKorcavRh0r+s/8JVP0snCy4TtHl1evpU40xGzcT5AdqSyIYuqHYWCSR24BXS06nHbU
         3e2ZIv7B2U8kfKT5PumVK8oylM+HMDed5/EkfjIt0QYgQ4FvAWFHQbgOP//wilsM4P1N
         uFsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254779; x=1797859579;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b5t0N2Xbm3chjRrjGXpRRfMNiJYZTtYYku8Uhh6wY80=;
        b=jd5tBYeBa5/GUmLTK/8TQQ8wrgJn3InsjhwRJlkgx1Zu/VUpTwDk0GE83l2pyvP0aR
         1pzMHzAwfvVgMuGN9+kk/U+Wj4gR0SOElA1rt1e+8jLNCpSbkercghxye7axr59otjNN
         bGHDR63St7j5aYipUp8qzPhVj//cDuda+LPci1JxEpol4VsFwfOvcz7Vu4YsLNANwfPj
         lk93eWc1L/RR2qERM96tmYQgFSDkxIvKcYvm7XEkM8TsyR3i+1ATFQiWSlPHHopIyD/1
         V+jzH2QxNhCKxjON3daBEOz7S9B1mCRpjluqtLNIRNoTQjIsEROF3C/74nm4oONY5QyY
         1jug==
X-Gm-Message-State: AB4q+uFaYQi9SzR3trSS+MdA5nK1xCce5bOK1zMav/TdEnOGaLRqEYDN
	oPlhlrwFzxxdzQV5D1KaqUj1FrkX/QghUaHbex/iiz/r4cQyuOyuQDFmcUrCo+b36rfysFoGiRJ
	/0Tvwt6Dppgv9qxMI9SSRdPNdN+IdrrE=
X-Gm-Gg: AZFdTZdGPu81H4h/2rNZSrw3Pl2bLqScs3i1CTk7nH4zph6BsxiWgchAsHMxpfGymHZ
	i3pCd1Jpsg+Yj9sF6gkdp6DbLyhMjEV8Z6Xs8KZcCwdSfDA19QPrKFz/vA7I8ZSnUlwEr1ZKOwI
	yeO/Tgh9DwEuJqipn2BvMl8Qip9TCG1BOk+QpJcAgdEB65ITo9SrPSzVheLw+Miyi99yoRqzddl
	2/VRm+mrADzlEx+NOX+ErYk+jD+dX7JADbDcUtVlOV356DbXoBCDelISJs5HSJFxBfXKBnhqz5I
	viu7NJObw+19egJIIYeqhde/aN7KLeueLLoX5Fj3LMWlp7lYaY/MYFJxMEfUDlu5DGZasq88cfq
	k/bkKwOyZgniV2PccMiT2Oe/xtSCPr9iPmbe5uH3tWSF/B9U71KWNbQ/DCRw2lc5Z0COIHexzDE
	LPDJIY76SPtjdlEDICbWKN+2H5REKatTRrKhyBoaeVO2zv/Bo8RzKHB5IzHTcGFigTiHo0DnW1g
	TSN3FW5U9QOCoFim6yMaQyzbF7RTFf6aGL5gHHmJNr8CJGvdvYQYfzg9gyHO+AhNImW0J1wQkQG
	zIJcu/nSKYPMdO3k
X-Received: by 2002:a05:6512:1384:b0:5c3:99ad:64cf with SMTP id
 2adb3069b0e04-5c5127d15e8mr2241703e87.6.1797254778580; Mon, 14 Dec 2026
 05:26:18 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123171042.62348-2-ardb@kernel.org>
In-Reply-To: <20261123171042.62348-2-ardb@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 14:26:07 +0100
X-Gm-Features: Aa3M54rOwbSdnoXtFw65qH7Bwyp2EzLtytLMoLwPa1h7jR1JveD-x5kn3eyfKng
Message-ID: <CANiq72mwRwpeDMNjC4z+n9sUvEznJ15U0-cauTyUm_exjDVeXQ@mail.gmail.com>
Subject: Re: [PATCH] rust: Omit visibility pragma when calling bindgen
To: Ard Biesheuvel <ardb@kernel.org>
Cc: rust-for-linux@vger.kernel.org, linux-efi@vger.kernel.org, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 6:11=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org> wr=
ote:
>
> bindgen is used to create Rust FFI definitions from Linux kernel
> headers, so that Rust code can call into C code.
>
> bindgen is a generic tool that is typically used on C library headers in
> user space, where hidden ELF symbols are never part of the public
> library API, and therefore ignored.
>
> The situation in the kernel is different: hidden visibility is used when
> using PIC codegen, to force the compiler to omit GOT slots for
> references to symbols with global linkage (and to allow the "i" inline
> asm constraint to be used with global objects).
>
> So withhold the #pragma when __BINDGEN__ is defined, so that bindgen
> does not disregard the kernel's hidden symbols.
>
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>

Applied to `rust-next` -- thanks everyone!

    [ Ard writes:

        This is not currently an issue, but it results
        in very confusing errors when you do hit it, so best to have it in.

          - Miguel ]

By the way, `bindgen` only seems to skip functions (for C), not all
symbols. Not sure if we want that behavior upstream or not. It is also
not clear if that omission was intended upstream, and I was about to
open an issue about it, but there is one:

  https://github.com/rust-lang/rust-bindgen/issues/3405

What do you think? (Also Cc'ing the rest of the team, which I noticed
they weren't.)

There is also an open PR to add a flag to generate the hidden ones:

  https://github.com/rust-lang/rust-bindgen/pull/3304

I added both as `Link:`s.

Cheers,
Miguel
