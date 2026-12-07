Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647350;
	b=R6rRdaARr+tGHxcfVwD/FYl2xpPwIb4R4hyE6KcZtV4qBjleY2T9g/d4jvCwWukKsHyU
	 ZCfeS6mm4yTigRfPu6G795SY+j4QN2pHeHNrrBMOaymCcHO6SQk1n4Dl3W4wfaXcrP0yg
	 u39mXVaEBc65pfVOkCN+08JxrbADMKm0rnhkUPExWUn54hWANcvNQUZ7JQfHkq5S1OKqz
	 Xs6/YXD/iDt/qAtIg561Cg2JgQ9qRyp6KKuIxif9ITbqNPSwACzlCpfv9q6FObJQ0INQ3
	 OG1HFm+VqkLBZQSY0Mzu+B0e5MZotmClMa+pmkgkhIX5ur5vnmJW+nynTmTbaOSkuYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4X/AjmprMGhHVY/qu64vaNK4lOYkU1yekOtUUoAzuo0=;
	b=3J569pQJeHKmUqGbX4CpVv/W7JXmrSUmM8yDsfYrPnTd/efyHDXzNSNOxCsy+ByzaWjj
	 JmWy7TdmYCETSv++xbyrp3xTcOlDGCfNsbTmaqeoRh1yBC+QPTMMWEYIPewj+b+f971J4
	 kGTR2mw+k61XP/gu4GfaXstxYjI8yG7JCeiyvKuJzzCHArGbMJLjAUuOfG/Qc8EJn9te+
	 HNZrngdimqXGAGOvQaX6JwhyN+k1P+3uSrYlsoFjFECU2457Y+k9vx3Kta8opi1lsZmTp
	 lnN2BRSIMdfd1Zfnowg+hwD1ctfqKC/XkHGinBMYaRPXTzV4AOUYBeE8MHvPtT+TVrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OoBfZEAc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992ED606A31F
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 12:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 992ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OoBfZEAc
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c1ad0d0b72so204978e87.0
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 04:42:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796647348; cv=none;
        d=google.com; s=arc-20260327;
        b=aCPUhvqVIQZYkTBv6sns3KzKNWBZdrHV7yhcUUAEeQYNiwzEIr1F5WDhdb2rF6FCxm
         bZlxSeSq/My/xfCUcDwCKXSJhXFXmrdiJHUm9128qFCSH1MbhCgkjyAtU8Ua7I7H95r+
         eSHGHtogIsni6qEkzp0I8+hb+DilBLyPvKMJhIofctk2ff0flexP7H0cHY+YbEU0MCnc
         UwmY5cAtwUBeVIAwgRxE8GfTzCg1i6nazFdDI60kcg5FdCXszOnGRxXD634YaWAqxu7K
         YVKd+JJHgp+KnLhfzKX+KfZ8RIqI7tj29t0Ofo7W8sHwPxi+aRQavRL3G5GoN/Z1pydg
         ZA9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4X/AjmprMGhHVY/qu64vaNK4lOYkU1yekOtUUoAzuo0=;
        fh=pRjGA/jm8DgeefSnNnIuqv9BkYQpKDuoNmRAWaFf3Bk=;
        b=CDee3LjcV4Whcw9D/akawi/BO8Ec0Z9RrJnwlBrCkJlEHf6/xJIYvDI6vsgkBVLVOO
         iRJ4wm6mWMyM6gzm4fcHgpYelmI4v9ADtcEzEjt7zHhz0cPGACBc+YHa55lLpXK4ZAIu
         xmDZiMVVct+bK0pgiAPh5dLT1AcjDy6Ludo3n4PdqIsR5AAQSs0TGgxCX0u+1Lm4DqeS
         n+m4RE8YkYhxGbVsOZhJmxSus8DWq/55We5xocApNXKNszLt+VUgfY3SBb5tSKTLvLK6
         OKlYJWFE6VwAxpMvtpUOo3PT6mnscRt7Rm9Aj2+b5b3b1LqzpcbxNFPIEKwpHcWEW6xd
         kjFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647348; x=1797252148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4X/AjmprMGhHVY/qu64vaNK4lOYkU1yekOtUUoAzuo0=;
        b=OoBfZEAcL4ZgTD++SFkm/hV/EhBAc/kjJQ4ca+4XkdDzDBuh0LCDIrEnGYVca52EEJ
         DD9aDdUAebuvCQCM41FbKF9HvsF0vHvF8C4IKDcuNdHXMVGt2kDmabkk9q7egRKoK8a4
         PIhn4hOkLvFfEPBrESDuf+vwA+3RB0R5Xmot5fWyqYLbJR7OIHDJpVFIhidxja9TxGSu
         kha4zoxw0hJYDqY6N2JlNm3u1xNYC/wD7C6N03izJoYe1VCVuYYxPxmaJwMwsXyvzL+F
         6ABLamuIQ6GBCM5qwxh/rFqANy11Sonuu+J6Dytxda4diUln/ziNCYo2gT3sR2oT/exJ
         d1fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647348; x=1797252148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4X/AjmprMGhHVY/qu64vaNK4lOYkU1yekOtUUoAzuo0=;
        b=PYFdiVeEqalULEOvMK9NaWsgkRXBQjhlAAJSY67frpuQyIKGNYh/B1eD5V6NcX0t7p
         SJ+sHkDTKpkXcsOibgdJ8tLnd81eOgSr4h4wrbx3zKYEZ6C0r+cE6IO9Hwp/IEaHdz6k
         D3Avlwjo6lgr/pJHjs1Jojwq417anxb0lkGHJpIb+MWSE4hUObbymtDP1Sl0IyJGZFeI
         1oLq0o5ApbAh5EQT7hWri4oAlz9MYtOjnV4ZppEfRj26Q+i++XV4QhXF9BekOJHmd36k
         iODODSRBs8igMpPKE4Na0Z3Sf3XZ8lyJvezt+/6mZbBJVUOvUY8icJSWAQkupe5uHyiF
         WFUw==
X-Forwarded-Encrypted: i=1; AL+hErGEC+NWGptm5x2/WFRnuHPjF7HOekhHY/pAzgVbRPmJEAijTZ5xs4pSQday62zgp9saZ02+FqMZqu8JxA73Zg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwGNHgswL6qbCQFIDirTSIkASi9k0DdpkappQ4IhD8p7tk2FVO
	45qwiM0jGseDTPS9uo+qLmU3OOqFkQfeCSajKtnrpe+4Lo+rzDnrw87Nt5LejV79ssZuqH8QMdn
	ONIBm3b+A4Bz+odeaB4yHNIaikBLC0Lg=
X-Gm-Gg: AZFdTZerf2TFrP/ZS/xnZ2TsJjF1YIU0cePyEuSwKn/smnY+cGnWr9WbdHwtjdBHafj
	kcFi7a/4U4t1wFXgIFekivA4s0DT6P/2U0BpiMwcwcB5YU9A3AGrNqOpXmHGgXvAOlr2QruPMrI
	yz/PQpAmef0O6cvC0Gw6c9GMu0PH+b29FTcUWIM+8muhgqXTvPn7j2zeZQPNLWTu+w52+BWGTzo
	NFu+9OdW2Lx0dwPrO7UpATKY3WI0YsafLdmCt3LGTtwAZjlOG9z4WOqlj3lLAPgQCQVGzKqxb6C
	kVD8COBP6jj/5s6unXX0meKCa3gQ+PnzlAAhKVzhFYS1KSe+xZatumbstSmU1mQv18KJ0r/Xh8Y
	KM+bynC+cMJeQfMPjesO3OsXHbob7j/Ybz48ZZDhivVbiVthS7hpw5iWwChER4BHy++Z9eQmLYa
	DYHmS0QM9ZnGZutxOemv6CFSxYBBdBi17VeeyOCmmaEdI8R5jM/ZjH77Z7pUVif5fN4WLPuw+xl
	IHWSxLD4xqeaSxzITT1lstkDHzsSugWYZSoQ8ZBXnqZQMR9KPe+g9R3VrLwgeah1E4QEnk3gw==
X-Received: by 2002:a05:6512:108c:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c38bb1f876mr2278767e87.3.1796647347541; Mon, 07 Dec 2026
 04:42:27 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-dev-prelude-v1-1-c93babe3c9d6@garyguo.net>
In-Reply-To: <20261128-dev-prelude-v1-1-c93babe3c9d6@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 7 Dec 2026 13:42:15 +0100
X-Gm-Features: Aa3M54qufymNfK5kM4fOtB2qKyYMrO9TgiZjF-WILFzmaWyCqPa1RbKp4TbKkYs
Message-ID: <CANiq72kJgwcY4Omm0+OxB_z5LCDXEehC=uj9BOpETUsTis87FQ@mail.gmail.com>
Subject: Re: [PATCH] rust: prelude: remove `size_of` and friends
To: Gary Guo <gary@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, Gary Guo <gary@garyguo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 5:07=E2=80=AFPM Gary Guo <gary@kernel.org> wrote:
>
> From: Gary Guo <gary@garyguo.net>
>
> `align_of`, `align_of_val`, `size_of` and `size_of_val` has been in the
> core prelude since Rust 1.80. As kernel's minimum Rust version is 1.85, t=
he
> manual inclusion of these in the kernel prelude is no longer necessary,
> thus remove it.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

Applied to `rust-next` -- thanks everyone!

    [ Removed now unused prelude import in `num/casts.rs`. - Miguel ]

Cheers,
Miguel
