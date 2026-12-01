Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121327;
	b=T3zoehkFSN3e7foR7AUXKPbANbcoWbUKesSYiYoSJXxOjqPucuN4Yu6cPoKvcxr7iPAs
	 R/bU9F7BN92Zh7QArE5OgN0b9/LQZlVr/Lpz98ifO892BMzMdZBY6kr+brbpMpCsWBZmW
	 lDUvtRH+uCQ06SSqFAbNEGR5bJRLlge/eucIqPnVbUuI1szKsY7jejYSSk4vHaXklVJ+u
	 07mlVcRMiz40WifPI6KbxNMXGMkBYcuHyymoenqjPzecXHmHvcEDKW/C0/ETplA5mkgpA
	 ixM1o4ryuw/DVdWBXgeZf0pkcJ69TvWdtWyekMQV/xXr7ZKtv81rvof8jYPot/ZxkUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bpxrUHxhGqveAdH0uNZDIVtlc72IbqQ8V4pIgseg7rs=;
	b=0Weu42siwmSCzPNMraCj5pfaczexMG34tixDyorcrsaput0gjH15bQ6v0U5DFxbsS+4F
	 qMFCIg0dtywkkywUIFu5XvsMBwww3OofRFOAUS6pTCEXaDdDTl2LXe06tq4YcED8mgT+z
	 7DVF5vr+eN0C1EOkkuQqajRHvrrYeuds4l8BJyMqRivYv18r1iPnSjHSPrk9CIqIOmhuU
	 lCXloPGdKgG42uEx24/4K0DJMKEs4R0/mYoaXh/IoCzYfUXF/++/jE9UHXwsfOwoIxw2z
	 o1Ai93hw3Ir8+tkVN9AKTXGL+K/Aep+COWpMLLHM4dNi0xxPXcupYpk27qTOtys57Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHzwYfvA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7522606A320
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 10:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7522606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHzwYfvA
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9212dac247aso114883846d6.1
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 02:35:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796121326; cv=none;
        d=google.com; s=arc-20260327;
        b=HMqVeZaiaH4GES3Rmv4eriZOXoP2lv92z4iwXMLMFf3mz2SdVa2F1PsmYZafjBs1+x
         CEovhTvWOxgU0ik7nkHj3CqVZfFpmIZVzycJjsaE4dSNZr+xatNj7iSPHy8qhY3Fx49R
         DFA0dv9fVFfAtJNWInv/1jA1j+kqNxVe9qQvYALTw7OOlYA3m67j+jRCn1YrpgnwAnVZ
         aJMsDnhQD4Acy4hpUkfd5mkRBPI9B26X+EkIoBKDCGWQeeUmsySyn8mSV/GBgtaMgIsg
         0QkNKg/pg5puwow7aFPn2yN2/4hARSS7TLl54j71EE0zglA4mQTXUDi/nUCki3cAJDTQ
         Ya1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bpxrUHxhGqveAdH0uNZDIVtlc72IbqQ8V4pIgseg7rs=;
        fh=V2euUEYSobPrtIDis3/pJJoBtnWGgOJoqW3+IEWIQyc=;
        b=hXEY1i74/k9JQBOx87rYyDmEJPhcdhVPOFaYWYVWNk9xbjPWrUHbulRt1Xd3J01ufr
         DY02HL8j2vT7DxtdX8Sa1rUvWi3RcrkoVdYQ4DERfgBQBGbQy82W9Cxvfb334u8oE8tj
         BuZOkaNbHwRfOBRpmIdxyjjDhpQYDyMSrIlVZfx64OzI3jR2eb4KgRShV4xLgzhJ3LEa
         WkK96lr8IBWN0PXNm55E2wHKXnuiueQLgx6TzfZP+35haStjXjVBfrSLB54MLM9CPWOh
         GYttzBkEG0zbghne1/aJ1mGkcxBCDoe9dyMURYHyugSDJLQ5XKfV456lV0N0CSBtJnYC
         5DrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796121326; x=1796726126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpxrUHxhGqveAdH0uNZDIVtlc72IbqQ8V4pIgseg7rs=;
        b=CHzwYfvAA5jM926OybhTOMo+LEa7GawxnXAUmm73aTaDE5zCNZ2K4Ggg7f7i0v92Xi
         LLO8z6dwQNhGrHuX9apU2g7N8oY4Q5bk59jWKHc78eXIu4QPsu7IcPORdXUdq6EkYmIt
         +iBprBoI0G2m9lW66LqbRKrSO+jILqiTOtDZCNPhxs2Y+eyyESY/OIIMF7BkjMcooPRI
         eAgC3oc8AntCqEiGxxKy2GIRH0l3FTE9U5mUd98019jtvNfh4kFogXPffBjspLEHncTF
         2Mwpq+tTZYY8YZCCFafSvWquhcjSu4wAUC8hUm/2LNfn+agoqlEjdbxJCSk/q9Gb6b+U
         4FpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121326; x=1796726126;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpxrUHxhGqveAdH0uNZDIVtlc72IbqQ8V4pIgseg7rs=;
        b=Pjivh4c6Uw8h3H2DelCbeK+FZ9lN+F1/48eKN66PHfekMt0uvVvtMfExmWCr+hbqAW
         UH2U2JwWVxVGWDo3+HCUQ6UKQf7ZyklS67zsCT8uv6+D4BzNj7Bhm3ZLiHAmQwCbhljP
         dJvN6+2wJAfb7B3vqpcDI7XbGoLtovABtZxDHSwGeIoXfX/yTn6IMLEHgl3Ad0aHgUCo
         GASSuAvHXDf+oalEJGNdofOjHJPfaCU8REiDmDXGPB9oCR+BSzb6b2lRSjuxBGbk0oEw
         FkazGRyMvA7riXsB95gc1xkKnS7EW17DEtEMy+Ha51KNelplD/L8QDUORl3wt8YiYs5o
         2L4Q==
X-Forwarded-Encrypted: i=1; AL+hErHUAah14Pxh1FCOxp9swfsstSzr45RvO0auuc9Rw8qndJyzqMQAxrmPnuXOEEEVzHaXd9B0e4w9ThSzMdW7Cw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+KSn+6GANXGDMsby86aT5nWOg6T8CJ+u5taPJa1TlqDfO1JgLY
	s/dS8CMlHfc41FJru3cdsNTVTbU3+tMAkP/z8XzuqXClNem485JM236yy/P53Qmt1lT8Ul2Czls
	02K90wBEYd88yjHgwhTqn7nY3U290LLI=
X-Gm-Gg: AZFdTZfk0HMx4UQcxzwYfLyshMU+gmVO6f+Vo6QN/LhGjWZBi43TKfFchm0gXDKAH4S
	ZxvaOz5KcBX5e6uDOyAo8m1xnUVQqRzfGe8KzGS8wHOOT4qdJxd6jUQRxZCbUKK/Zu8tpb8aaPv
	dPVSt9Fwfhj19qID3O6NrDRmxHhJ7JgQwJIKBN6QglHtz0BSqUJMCmMi7XxET5yKYDxdT3gIlTo
	yw5W1MhVCFWGNNu4lIDacMxzQcC70MvR++uu6g8WF1kmWoh4+WmWeX6H5/oNj3TtQazfMMBoge/
	V9CCQVcX2LAYOoOpQw/9M9f3tepZ52ZElhi5MYY5HjrSbQ1I/3L5tTiWABiAmzvGbYlw5TbL6Fa
	kcxcywPXb/W4C4iei1+9zxkBqabzQUzmgQLz1
X-Received: by 2002:a05:620a:72c9:20b0:94a:8e4:ef1b with SMTP id
 af79cd13be357-94a08e4f9c9mr2595441085a.78.1796121325652; Tue, 01 Dec 2026
 02:35:25 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>
In-Reply-To: <20261201-binder-vma-lookup-v1-1-5e8b1150975b@google.com>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Tue, 1 Dec 2026 12:35:13 +0200
X-Gm-Features: Aa3M54rzdZwBKZEjm822Q8dMUiVQTZJ3IVQI5LH-SSM-gEwv_xzKhsRjOAc6L0U
Message-ID: <CA+YDrKBuf-NmNFxvkJ9DrONsibVaQokkmoAxfANkH6tYjGAofg@mail.gmail.com>
Subject: Re: [PATCH] rust_binder: check VMA bounds before calling zap_vma_range()
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>, 
	FUJITA Tomonori <tomo@flapping.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alice,

I applied your patch on top of Fujita's warn_on_once series and build-teste=
d
it for x86_64 with CONFIG_RUST=3Dy and CONFIG_DEBUG_VM=3Dy. It builds clean=
ly.
I also ran the rust_kernel_bug KUnit tests, and both subtests passed
(test_warn_on and test_warn_on_once).

I will send v4 for zap_vma_range() once both your patch and Fujita's series
land in linux-next.

Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

Thanks,
Ivan

=D0=B2=D1=82, 1 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 12:19, Alic=
e Ryhl <aliceryhl@google.com>:
>
> If userspace partially unmaps the tail of a binder VMA, the shrinker
> still finds the shortened VMA at `vma_addr` and passes an out-of-bounds
> `user_page_addr` to zap_vma_range().
>
> Currently this out-of-bounds operation leads to zap_vma_range() printing
> a warning and doing nothing. However, this warning has a TODO to replace
> it with a WARN_ONCE(), which must not be reachable from userspace.
> Another patch series has been posted [1] to fix this TODO, thus, check
> that the page falls within the vma before calling zap_vma_range().
>
> Note that Binder doesn't really support remapping or punching holes in
> its VMA, so we accept that pages in the VMA aren't reachable for removal
> by the shrinker when this occurs. But we must still ensure that it
> cannot be used to trigger a WARN_ON() or other bad behavior.
>
> Reported-by: FUJITA Tomonori <tomo@flapping.org>
> Closes: https://lore.kernel.org/r/20261201.110643.1613182710699989646.tom=
o@flapping.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/rust-for-linux/20261130230914.739923-1-tomo=
@flapping.org/ [1]
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---
>  drivers/android/binder/page_range.rs | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/android/binder/page_range.rs b/drivers/android/binde=
r/page_range.rs
> index b0c797523bc2..422ceff7e887 100644
> --- a/drivers/android/binder/page_range.rs
> +++ b/drivers/android/binder/page_range.rs
> @@ -750,7 +750,9 @@ fn drop(self: Pin<&mut Self>) {
>
>      if let Some(vma) =3D check_vma(&vma_read, range_ptr) {
>          let user_page_addr =3D vma_addr + (page_index << PAGE_SHIFT);
> -        vma.zap_vma_range(user_page_addr, PAGE_SIZE);
> +        if user_page_addr < vma.end() {
> +            vma.zap_vma_range(user_page_addr, PAGE_SIZE);
> +        }
>      }
>
>      drop(vma_read);
>
> ---
> base-commit: 89f33682b2c34b12b3a7a549ba94a808f0c7c98d
> change-id: 20261201-binder-vma-lookup-ce9d22eb3dd6
>
> Best regards,
> --
> Alice Ryhl <aliceryhl@google.com>
>
