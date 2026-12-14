Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797254635;
	b=Kqjp87m9OSI4JhZVkHeVCOL6xzJzl9v8tpFYAaa96bWQZ7SlqMRAIHdQZ3yBo8cvuPpZ
	 j/r3m0zHKzjhb0QYYe91q68FU+qr9+hdjYmyCoCkTXLxvR7IHxy6225kagEUqUlIWE2TK
	 n7Z6sMPC1Hj784jdc8lje+s6e5o53M0WGpRR6LieFkQwbVzbV18Po+YV3WkCSwH17zZWH
	 zx8XzDBVR3D9HFmPKLAbp+HvORdqKXlw2y78pE4GcY8PJ8o51HKpVZ4NhF6004Pov3can
	 lxSIMBoQB12GZweGrKR1ofEzVPg7GAac1+L8yB81LNkeXCkr7m3FHnnNoOqZaQBsuaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Re2rE8qSSrg74hyNCftw+9XiXldOBIhRIDRpO6Q87x4=;
	b=cO8Ka1L8UmpjvxXNH6kTobP5KZXKzJEBJ2r4KqShfOhWpCFbjjj/zTDclDqm3blGMHvo
	 0Vj288UpDzy2WZERrWmXTBLgBw29mTiEqmy8PAoFwMFgo6rXXHKXV57M0UrkNAdr4ZLdM
	 S5+Yb8fN7ycR4Y4IsYUvwdur2ecRvVcvJtiKvweTSLiLXUR8LlMsb/kdUDxLtb0nkfkJw
	 a4PAFJ/teJWuJOlg1jXaLAqxRD8PIXMLUeWI7lj6IaOkNweSmLYIyL6Sp103alXaJ+2L+
	 Hgnwxu9ceYhiVpbHFZ835FXOiVQGGcdjKBZOOgjc/Y7fEbOto4UJ5L1yy2LyguJs/vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y/ZWHqrN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7F9606A327
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 13:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A7F9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y/ZWHqrN
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be4716d76fso315666e87.2
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 05:23:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797254633; cv=none;
        d=google.com; s=arc-20260327;
        b=M78+mX5UQH2C+gPK0dygS8m/XEIUEKKTNIUSm1cqABg0sy9msZQfPBLO5IEh+7cOAk
         tp+02psqSU5KFaSByhcOU8FpTOukhC6ZVUayvVlQPV1c4o4XmiscEQRCtoEQO8c/3+C4
         8kuehloGhyWQI3iEhDzjQFajpTfyazSqhomMNmS3yK285KkecrcSYEiNxy1wZloJJW8I
         5QwqpjcA7R8i9Ym93Ac7Aura917BIiO+xn92nUC9xFIbUyvXhhsZXmOzpvw2dTJLtb45
         PmL5HNOdfCxdUKGWksk1A7ATCd+YJQmUJDqq7mkLD5tLa1gyhANyWw7szlwRy7R8j5A1
         KCkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Re2rE8qSSrg74hyNCftw+9XiXldOBIhRIDRpO6Q87x4=;
        fh=aSJdwiXecOCyMoHgcnnLTDUm+YE2EnBFS857i4VHrJw=;
        b=LT4dhlP/pIZyXexDAkYGhM3kLh/lATm+dn0Jt0ejZwc+0dKrjZebNV3NMyia7ZFNNY
         brup4nB8c2OLU3aNjG9idQVWJPu6V7sy7juWh7Oel3x0mZquNKMKCgICvAk+puTNdtjN
         8Y6/ZY1WbHjSGnOxOAxOjCFOpIdRoQL0Jo13vTvs2NoYm+u6F8kRaqWN3c5npQuvqYEu
         18tmnXR4bxhc3aorL5stSSLhuTzU2QwhstywBNwp3+4LcPl/F6fhXuAdcmwFXTdMAMRm
         3ObxAzh2t7i2TK3vge6tI5Dlzn+Ph4Slj7c/TqA30e8qPsDVj7y5pujj4zB6YaYhlPYd
         ak7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797254633; x=1797859433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Re2rE8qSSrg74hyNCftw+9XiXldOBIhRIDRpO6Q87x4=;
        b=Y/ZWHqrNCVsf2bsKgvPS2Z8LxrjTRizOJseMYyevG3bPPoX6IkbXjoFLlwsgQ+zZe9
         /uee6n7dtBjiYihnITljgmZAY4i06+Dux1yUyObwZR9iV6TMEC4/udrmjEWSbyEPGwI9
         EQKzue/zem9QTgRSXlN96CAV3+t4qTaroV5lMZt9H3fXo6uvHwBB0d9XJ1dk6Y8ahTZl
         IsuH1+WQQH+4yKYgNeFJ505zca4dYvW/YIbwUYw+mZ9togzD7wcw8gYXi/Ko9BoY2NTM
         7utzPaJ196YNRwrgrUsqHw86auk+6mEN37Nz2DyFCUb1U8nlN1d8/TxgS/cv/st/C3Ui
         vIeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254633; x=1797859433;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Re2rE8qSSrg74hyNCftw+9XiXldOBIhRIDRpO6Q87x4=;
        b=s6++dWlS3dEupUZuEdwQ6xPyLcijW2hu0EXpSKgtWttVNvkG6m0F3kp8/KliDCqDBs
         1wzEEycFknkOMPNY4wp4peTWzl7S8heUPI/0MVRtNn7vdnsVIpqQLp03Y2pSXD5CQ6lc
         2NpOe+OmGq25z+/+VymtziukULPryMcR3yCiwNZaAUsr5xghhQAHe9tNETTDsxeVjXXb
         fxhHbOPNdzp81XNn9+F1qTCDq98tx3FIXSOvj0M3zCqGh8HDPvNZWYPE+Xhntk4AddIW
         G2MLIyAwThkZk4YUoPSKtGHInGQFD2SbJ8+ciKcsk1SANDc46dAQc62CrFMBEgALJiv7
         2Yug==
X-Forwarded-Encrypted: i=1; AL+hErFkbNMNdWedRyHznfjQAPGXpmpk83WTgcTZkMnkrw5HR8e/n6iLq3PRu037mT2bUzE2jn5kc7nwtqfR5JttUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEnDoRUldEdT6L1ERNBe/2OP0qAntDJBOvugwl6G2Or0887RgMM
	hEDuAoRbbbpw2DUyFJ+nmOJcZFkACf2elugAhv8AiNUcpeR7BMgugKfcolYtZiFL/PJl5VLx3Eu
	764OwNqh3x2wWuvwClGLoh+Ut5If7UNo=
X-Gm-Gg: AZFdTZeNJw/4eHSq4pXB0SsutJz8cmBcdrF+v5xXTEXrGY18SF/fwFVk5XB9PexGAeL
	85XTDlujch7ZGyZGBDGuMtGlFZHJzQLgJ7faAzLwvpYxMTJHI4aM6qBcEPfLrJbn8bQnRQxAa00
	NDtSK9swxc0RoMn+LSbxekl3qvS8lWeI0VIc+CVcCk6pEX6fnRBqyiiq/NE9bUWghE8BvXRT7ec
	AGNXCC+QvUF8olpDfPMJSu596Dsik/NLMYcPi4alt+xsz69YQTUdPwsHOQUPfgWPHtCXPsIQ1kK
	GXyB7YjeqtK8IR1xNql9BkpmbH+qaD76yGGCy5hClzTTC+G7E1iSJITd/b2mbw2E84mL2tZRqkB
	9ObgRHgEcQJheLZcq3uhLXSieDb/iOC17kFMSjFJuzRqSEJfwLPJUIJSiv1EjFq2fOHdvkGKgQk
	c2ueCoM0D7minq0+GTL2gnMxpybht/rA4wCe/CR9Of81piY8iwnLgJXmc1D66sXQKZOvLAnUXkr
	IP/N39TAUM8UJNWHTrk2Ozi29S7GrIScjf5dSgBds1XzTuTAHUj3bU6Zw5YE1nz+IwLLHx5EN8Y
	rgKzN4Vc/tDcHxJl
X-Received: by 2002:a05:6512:2528:b0:5c3:a201:eff4 with SMTP id
 2adb3069b0e04-5c50df0e8cbmr2430922e87.6.1797254633100; Mon, 14 Dec 2026
 05:23:53 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214021223.716905-1-tomo@flapping.org>
In-Reply-To: <20261214021223.716905-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 14:23:41 +0100
X-Gm-Features: Aa3M54ro1Oz1FxQBmShOCcuOf7BRyj2Q1Ricnys_TmO4jJWtn0GP9dJl3Xt4MDM
Message-ID: <CANiq72kK9jwN1CO9He08znuXbSPJcK7h5G4RM9=Y9wijcBF0AA@mail.gmail.com>
Subject: Re: [PATCH v4] rust: core_builtins: Implement __aeabi_uldivmod() for arm
To: FUJITA Tomonori <tomo@flapping.org>, Russell King <linux@armlinux.org.uk>, 
	Ard Biesheuvel <ardb@kernel.org>, Christian Schrefl <chrisi.schrefl@gmail.com>
Cc: ojeda@kernel.org, a.hindborg@kernel.org, acourbot@nvidia.com, 
	aliceryhl@google.com, arnd@arndb.de, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com, 
	gary@garyguo.net, guptarud@gmail.com, julianbraha@gmail.com, 
	lossin@kernel.org, nathan@kernel.org, nsc@kernel.org, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, linux-kbuild@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>, 
	Linux ARM <linux-arm-kernel@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:12=E2=80=AFAM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> On 32-bit ARM, core calls __aeabi_uldivmod() for u64 division, for
> example to format integers. The kernel does not provide it, so the
> calls from core are redirected to __rust__aeabi_uldivmod(), a stub
> that panics. As a result, printing a u64 value of 1000 or more, such
> as pr_info!("{}", 1000u64), crashes the kernel:
>
>   rust_kernel: panicked at rust/core_builtins.rs:92:1:
>   __aeabi_uldivmod called: `u64` division/modulo should not be used
>   ------------[ cut here ]------------
>   kernel BUG at rust/helpers/bug.c:7!
>   Internal error: Oops - BUG: 0 [#1] SMP ARM
>
> Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
> from core are redirected, so u64 division in kernel code still fails
> to link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
> and the remainder in {r2, r3}. A normal Rust function cannot return
> values this way, so the function is a naked function written in
> assembly.
>
> Naked functions were stabilized in Rust 1.88, and the attribute changed
> from #[naked] to #[unsafe(naked)] at that time. The minimum Rust
> version is 1.85, so add CONFIG_RUSTC_HAS_UNSAFE_NAKED to select the
> attribute.
>
> Add two KUnit tests on ARM. One formats a u64 value. The other calls
> __rust__aeabi_uldivmod() directly and checks the quotient, the
> remainder and that r4 is restored. The assembly has no branches, so two
> cases are enough. In the two cases, the high and the low halves of each
> register pair are all non-zero at least once.
>
> Any 32-bit architecture has the same problem. Besides ARM, the only
> 32-bit architecture that supports Rust is PPC32, where core calls
> __udivdi3(). It is not fixed here.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Acked-by: Arnd Bergmann <arnd@arndb.de>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Applied to `rust-next` -- thanks everyone!

I have added Cc: stable since we would normally backport a thing like
this, but it doesn't apply cleanly of course, and I am not sure how
many "real users" we have for arm32 in LTS -- up to the arch
maintainers and interested parties (Russell, Ard, Christian...)
whether they would want such a backport.

By the way, with recent Rust versions (e.g. 1.100.1),
`test_u64_formatting` passes even with the old panicking way. `{:.3e}`
seems to work.

Cheers,
Miguel
