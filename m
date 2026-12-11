Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994767;
	b=beP7QFGpRgDtVfBCgysLIEy3ui3yfBO9LC9WYazic9fjPOo7ghOGaxGsYNAjHNRyeBlz
	 CUraYE9e4twKaHZJInL4RG5XVlS4QrtQxSIdYUpsFCsmondFt2DF35y7WL09KinHiEjuc
	 pYXwK/kilDstdMbZtQhmJauu0fULFPlxhNTe3FgqiVh5RLASW6shbZEOHHZCKYxS0WcJp
	 m4GVUodbfsT+dpl//D/Vsr4n3mEAx4/WI/oGibCbAKENMRbhA7AeurhLHypktkImAlXm3
	 uRiU0tVvgvfP9pcM+CPbV7j3ISSTda4bIOho88vs1io6plWvgY30wv4Y1OkZjft3yIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=sDA9dMQo7nXUDJVNRR2WYJHiMaNZAVI1Tm5p7dEdv9E=;
	b=bVsiEWqas5oJSlkCGOE//6ELuzHypkCaBBrywGipjvjsa2sn/xoErZP/eEwzySOYOm9V
	 g3EVjfX3LjfAIZk6GbvYZ9X9nTQsVuPS9BFuHwFDfwZLpv5kI3GgHJZX40A0S47cwc67M
	 SO0eG9JnfeJpw9IZxDM+KAYprT423DQQbe2SqTjLPGsCRVSQRtxCac9sxEwZUNQvPFd+8
	 J/aw+OjprQLWQhRPfHOUmHOUeSGp/pV3hbPP8yNPX2rXKYkQXd/nRc7bgjvwMGLqvvL3s
	 cqEyrScaElK1XfQlxnLixVl62JRZ1RpRJXBL2tvpjcQJYQmXf0I0bHYLkuB8Qft+n0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2hV3NIh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31092606A330
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31092606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2hV3NIh
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3adfe7a31dfso638621fa.3
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:12:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796994765; cv=none;
        d=google.com; s=arc-20260327;
        b=QpFOdEqJA++P0iBe0bRD8MqDFQCJMcSvD0VfhtrRoJSU0uE23oc4tGEm6IvPkV8dhr
         LzMC111IQwwjSRrpYP0yBSsmtD5rx0XCWjSSPjM0DLeva+8fFsih4u+fEsY+jHyYBnPs
         dapV4vv5gix6ZnMxiorzQLLMYFeE6htuIQWYK24e3ue9iB8owpu8J/dVphuxb8CAjTyz
         cMupcjlJau8ol2obfsgX/GsVP2V0fblFFhcV/GUVmrI1JAcfJaEkLtBNQ9haUXpCCYB5
         lb5qzG1OQ6POJ6wy9iPDpArvr1TJG3FKN6Jjz+RoPx2Mkpe/EOa71iRzEhpSR08kX1Ye
         LkRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sDA9dMQo7nXUDJVNRR2WYJHiMaNZAVI1Tm5p7dEdv9E=;
        fh=5nhDXAd0Gu/alRnEIV2foXjBgckvC3JF9fT5ucopSLQ=;
        b=gNDaR9mVcwAlTUzY2GhPP1RhRH9XquqA0iNTXBI6kaXpr7ebUjCKfTmU1Z3z2oxV2m
         SdNaBo0V6qdUqQppCk934Tm+rwdyj3d/PTAqBqsb6GiYMmLHNG56yjvBwSgR1pYnKNEd
         fJV+o3ZyIpQtJ9PxUd39z61ENG/hnxzPS9doAuPk2i75FcHSsrWOFl3iu71CS9inPQLn
         o0xTDj7Lt+qUqMp1ALuPH1vkUn7Y6YVXPZwAlTai8WfzKTeG54hzj5ooANLr9GFGvLxi
         Uzn/YhJKLW5IC+NGZbKP8+VKRD3gvsZhge9fuRoyQwMKvUjCeittL3AXjOyo3aPJF7Dg
         h9EA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994765; x=1797599565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sDA9dMQo7nXUDJVNRR2WYJHiMaNZAVI1Tm5p7dEdv9E=;
        b=l2hV3NIhTWES7nl6i5iNaIShWtzyQFGjjNSf8AYqY8XxoJiXJ9sbZcSafzbyULrMs7
         n3770X++cF/w6nJaolUWhQZbCtyvOwBwyDYnef7sH8GALpA8n0X+0e4Z9wpj94Dvp3qW
         36e3WB7QNdkx1IMma62LicXU5rXHY4nbH3p6QR9xtovYzP1VilB9TaacfzGQaJc/hhKJ
         wakzu6P24wT5WyOgAHpN/OV4feK+Oo77oTJYRVOXNDXocpCcCeRDSOaCUvbwxxwP18fc
         bPuHivXNH9oBCCyLeL2kGzFqcViHTixp6/I8KYAkZ1ttJIjaFj0BpJyth4I8FWIf1S9v
         BDrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994765; x=1797599565;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDA9dMQo7nXUDJVNRR2WYJHiMaNZAVI1Tm5p7dEdv9E=;
        b=SPKoTMZdiyJ4zltI7VMuVK96AangHOQfNhQvRmGivORzMugqqQ8Eol5PLZDj+4jpxq
         zOsUB+NWq5Ie+sywlY/qMePxFgBvimgcGNaQgunp6qWrJhNe1vD3mU8OjGuST0/NV2gA
         8lzN3BSP4qST815ssyP9Rl7DgGLF4gASiI7VxNUjIWQgOFknxEZh0ea8BsZ9wds2uf4c
         R+4FGiNUGIBQOOoUxC1ZEPdiT+Aoi0ScIO2aMtn0b6zDn/q5MIo0qOfRNdCmVtPJJ2fH
         /N0DxidMoaLigd5ZwMWGBw1jp6j5WuPXlNsYVweH/++xaEccqzIeJsgabuPQA8/9siID
         XFVA==
X-Gm-Message-State: AB4q+uEVSh7RKQ6Onri7426SnMQ+3PjQAELKqRIirF09Ec/+NSIBxvYg
	dfKcuRC9811TNfFy8H+TILS8zVf2d4vRC52rTgT8vwd/sMvsFQTKbBA+/gz2Zv4z9sF8xh5gNv5
	hJa5a6ZrDD7zoNKEmYmxaYCANmoepUl8=
X-Gm-Gg: AZFdTZfrruNZpH4ApkLVelK4aJImlcQU9/ez8+ZGjqCJruyTT3LpTD3ln20ICH2bu47
	XfXILZG7vcZ7xPrG7N2/GDZnEJxQkI6tssz16oGhTAQ8WsLzgoBuftoiZlRASL/UfVUruCMcuO2
	rOzeV0ROWbEUn0P3iec7CIi+LcS6O4cH5EqcteUALPizbq7kaYr4NifPGwxloJO/WJ1ek+QuqSM
	S4mEYGy3hn/RuRonlL7VlAM4MAlVHQ0ERMtg4grsbkSM5FR1WL/R+Cfc4r2/fMEP8UL1bVseQsC
	wugQVxLu764KsMHsXPKpZt7Ai+o6LWL9aBxVL0tUEQuJNw0f+oTnH874OAnQFvbfA3X9+D13JM6
	8FAzvZVd+gkloLU7sgUqa+LODmcYAeenAaYjEJwx1b5LLcKO/eu40ebypuTAcNeZcCBR3N/DuGC
	I22rJmIeH35YAZLHBSrCO9mGDJ514w/2VQnjdiWC1ZB/YIE3FLqiBLuJt65LIdGOqp/qQWvZ0yk
	WAgtZZr9MXLdYqnEbPN7e5hZ9IIbOc2hXAaw13PntAODVKTPxK8FzceYSMV3qY7h6z1yWYL
X-Received: by 2002:a05:6512:3da9:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c5055a963bmr674333e87.4.1796994765149; Fri, 11 Dec 2026
 05:12:45 -0800 (PST)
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
Date: Fri, 11 Dec 2026 14:12:33 +0100
X-Gm-Features: Aa3M54rXdKxqXWlrOhM_sYXDKARH8-XW3kY1noM67MaGBcruSt-lNyvacpBZgVo
Message-ID: <CANiq72knULRii8=wmw-479P2n9N2Eqgmkw43buecFeGPJ8S_jg@mail.gmail.com>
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

Ard: I guess you meant for this to go through `rust-next` given the
title, so I will pick it, but if you were planning to send it via e.g.
efi or tip or akpm, please let me know, thanks!

(Cc'ing the team in case someone more wants to take a look.)

Cheers,
Miguel
