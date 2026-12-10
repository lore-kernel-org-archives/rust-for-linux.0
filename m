Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913309;
	b=4mH0LAD0rAbBW4CN1bpEGGXbf4C72GsmhDjajMrpFRSUOyIyMqvaZvt8ZYgg1hsNH2En
	 TjH3TL/S88PAl7+Q6hcrFK2Rfi0vgEz01QMgLTOoNOki+iL6OBMIRWV7DvrYs2GaV6Lm5
	 H+CY9wIx9lqPP+aOuD9uSqgzlwCiCvhKkY09LCoZBdboasdSMlSIYlRdwl59tkho5eDyB
	 OY4Su1HFxGUg/CkzNBKxpzJ8oViSP+9vklKVSRI3cYSxXbEeLRcFKlxBg/ej1pldQ4YVV
	 9EFSVwZzpja3lmHStixDBxZ1pOgu0RyEXAayyVM8dYUT+6yESBshI2kR1zE9nuNPdqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
	b=gavIqReh1yhKkrFqWpG0sGrgvhfa62VHpADDjBfB2NhqIMsE73Ji8Ab3u+Ezjx6mVtQB
	 /3de6HpQcCxDMefb5KwJ60D7gkbEZMzPkjAoVKXOWeX+woseiscelqaeYHmSziIXZ1jG5
	 8ypF1Gs7flwh6/S3Fy1pGzWYIpdIhwDSyGAfcrz349Zhpttj2B5mSGnFCSFz/R2mZnFDv
	 HqYI3RrtbkP2bix2esSZNEi2dre3x9kC81u9r2lYoL68RQAIrxxfwWoOqQeRQy7eeoTBe
	 23E466y3Zi92FiLUCISG224RNvg697sH9MVaqEI9RaFB1RAI2I8mCsnWZCW6keqdVng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYcObxC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EB1606A32D
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 14:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11EB1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYcObxC5
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b03d37ab97so3343271fa.1
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 06:35:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796913307; cv=none;
        d=google.com; s=arc-20260327;
        b=f0qNvYFJR9Q7iwRgN3zvolOCXjd3NxZ0Zv9uQgDLjus9E9/5bWQ/zZe9POOMQJ2oOd
         9fF+t3/Vt/Rp0GiOmpDjrsOG41Hae9TmEBixpduWrV4FwN6JzjGvLk19bvdLpZ/l+VES
         EFgGlK/Cwi+edA5u/NEFCzfw8jCkGJ2bzR1wt10dK+Se4BYeaSKqzuLPM2NxsJWsXLAT
         kIYGPeHRElVeQCxU4R0h0MOIJppGSTmA2XhR+er6FSB/wZwbv64rHa7lBOjYdM9g+m/C
         vpnUHfdtcP+I7rFLXSF2nO7tt8RRiQQbr28MZjkSZcrb7duPsvjUXLnstD9seqWXtbVL
         bXCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
        fh=usCyN+WbQvnxbpFpbJyyVWKKg+HSh4YvD6UZFoEKE9g=;
        b=GqR8Kbqpaj7HO/j/5Mw76DT9MXYti4GmJvqRHiE0QQnaR/QHLRxI/DGc//jKTubOzw
         H7IGbJQdO44Cri6goi89zGrjREbqq8Q+TmHDEIy6UwJRixFA9mhNysKnpCcvrk2u1d3x
         Ljag758EY13ckezWi4fLVW38r7M0hFrY4wtpC5AL9xSvTI+JY1kIYj7uVqpMC74TkUky
         yD1wHLPshiuxdP5pxk1855aLN9uD2FVe1vt5Drq1ZM3907WppLIi3V4evtX6ge7iwuP2
         9rcoSjk78zWn8qi7gUImXR9xauzPQXVO+gSTKjMyNHzAV3haIZeRALCZnE2kjLBMadoH
         m/4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913307; x=1797518107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
        b=ZYcObxC59CWEL1OMliMPG64Gup6Cih9GbpFhxQ/iN8UaJZg2C8KHloNiVOVrnaVX6f
         fIJkJPnx86YpCy5HylsD8U+fIjMuQbNcTDOEa64UOXIF+PR23VGcY8hkquWd6NCPyAbW
         AqELL2XJ4GS/uxoZSTWOOYQ7M/86t+R6OeAau4QBZbJTDUoI0I9RoHfLKAoFyqzAgUcF
         o3f++RaUg4wERhsJCfLO5tr772FCYIpku5nJoUpu3TelRHngPrNw0659q+lDz/u4vXWg
         L+Joie6RaOZt9HeU2bo9KoOb3esSODChQoTOJR1/5R9UVhtGwD6csuKxOPbkHNGckhgH
         a+2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913307; x=1797518107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
        b=HPXCBLx702mGyYMvvS2JNLohep4nX1Bx0mK5VMTO8yUtbRoVQBIlP72sO1A9baDtR8
         lbIg1937F5Sj+B4oYmR+LpsjgGQegaVWSS36EcnLZY6JCWX3upeawOfOnJoyrAUi/6wf
         MOT9Q3SYNp/IgjFN9h6K/ygzV9sHYH/lbQRD4In+6E4xwhkioqPpUEgDnS/5VTdgRhnc
         YNHYzFK74F3hxubp7FFwSJ7YI3SkYS+IVvpHve8x5V1JySWBMqEk2jl8p1TjzOiNErsX
         drp6WsnREXzFQtOzVmA+KgzL7X6U26QyffgkngMzNka72qoRgjtUoM6XzzRq7nVFUUSu
         jzMw==
X-Forwarded-Encrypted: i=1; AL+hErF2Gk/nQwWNpR2GQoAW1qKafxb+InXt/qegFVMRmokZf6n8wO4g71bkt+JJMmFFZ/3qQKtEapqEbtjD94Qy2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwmLXassv6GHajrrOpGLKKI/Fn4DVsJu+Ps0obqmrxLkkLQCHL
	fnWmiznAB0O7dmfCZP2suyPMu8ewrM9gOgejnP1lWy7pTucnppPsThziKBD7rU0PgsDpzxfL24a
	eAgD4rbUiMr7wVQ4woVB7y6kLtxDQMb0=
X-Gm-Gg: AZFdTZcCKkbFcr14NIurVB0zC2zH5gTnHiNP0fJMaqxtSuPzJ+LhxcwI3gSlTI2LQ73
	PzJPkShOpleU8oISHkuCDMvLLSaiIqm6fJmTBitjBQi0k7EHR0IqonqPTB0r2JrqtaAwxmyR0rB
	KjhZl/RFZGxj8tUwpCkdXKA/li6kTJU391ta+0KQ9P5usz1Lc5UmjED2HIOo8eI82E8d4Pb80RM
	n/zRh04Lu9iOkyQyjHdTT6ewJKZ2Iy7r0LSfn6/4SxkiJ7nvF2AempfuzMB67PwpUF2Eh6uq1TV
	V6GF/9AmtjrmQE8sNq5YhobX2CLB8snxOUsIsoJzFB7AG2Tp9mSZrbtjlXiW106q47YyD06DbR2
	AmMGxtMM8eNiZNmXAjJuibgqMi1WXZskFKVd06qJG8QHPclI00y2NIf/Sgkq6WEOpfIEwPvBGeC
	scEPsv58P0cvcL11rQ5c2lGScVpFpM12iU8FXYf42NMmddwZRBumGC/3itOU4JToYBuVgE9wUHm
	HiQq8WjYAuvhttZ1Q6q6Bvo96qHBjed/b8CquUoA3zRg+2ZnHjRUlCLH5+ctRHHSEQDhmNMmw==
X-Received: by 2002:a05:6512:12c3:b0:5c1:4e17:1ed6 with SMTP id
 2adb3069b0e04-5c3b85e9158mr1415699e87.6.1796913307189; Thu, 10 Dec 2026
 06:35:07 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
In-Reply-To: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 15:34:55 +0100
X-Gm-Features: Aa3M54pvPRfovM44scXWA36Dn-9cp894R5eX247cFNNPJXkjE9NvhSFmhO7NDAc
Message-ID: <CANiq72=Yn=owcyTGm9bZtW1ZMW_fggsRu2dGH8oRZRAdzyiukw@mail.gmail.com>
Subject: Re: [PATCH] rust: io: register: assert RegisterArrayLoc index bound
 in offset()
To: Alice Ryhl <aliceryhl@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:30=E2=80=AFPM Alice Ryhl <aliceryhl@google.com> w=
rote:
>
> However, a much more direct fix is to add the bounds information that
> the compiler needs to optimize this out as an unchecked assertion. Thus,
> add a call to assert_unchecked() to RegisterArrayLoc::offset().

Sounds good to me, thanks!

Cheers,
Miguel
