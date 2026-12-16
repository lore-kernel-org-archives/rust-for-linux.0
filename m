Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797455798;
	b=Wx8WHufLp+IiweKc9gh6cU/HNuVgY2viN9XZDayfxU4kv2cuOznMtEF/ujY8he/U15IL
	 /2ai8EbzhmFlpkr65T11CsZrAjaXH1dw4SWLLREgKQaifOZ7bLxLGI0hdN7dELzG4+GW5
	 NDBnsPiFmh6g1c4zqsF1No4xv5oZMZx7qrVH9ynQVzeroftIFx6ISTRmKni8qb1BOTjGb
	 cB7OSdoCiaNIvYxBkwVYhVoNNq3BfPjoVDMOdDCEKJA3UdAyaYjXHCQdlGBt18F0wEwSs
	 OxSGUeUe48IeOG/7jHpKkhGgg9SQ/XzREjvYkiDlG7DcQYLpJ5LwuIwi6sFHJWTdysg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
	b=KzM1UhSjCgtwSrokjdxia++his5W0vK5WDTW+Pyt0E3vDyMN3Tygs1VB1jKFi4HALdZi
	 uLHp5jU0MnlgAIMchnjgwx5yZr7DrAsQRNjydhQDE3+JlXSs4xF40mKe9fN9LZAN/pa3T
	 MUDcigUrckL/KCsfN3uva08Fvxli5ybN+VsvUnMHOegGxVqDExWxPmYxLDXu6grP23Aid
	 n0oSeAkmh0m5Zo0djnA3HlGetMJqsnhTReEiTfyKnnjTE3Qd2Art2pDOxmtSzzmHodBSX
	 6r+67kE301JLAnnWUQB+jkwOH2L61QG5TjU+AQJg2E2EF2lYyk7TTm80XSlVpfjvjDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCll19sj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A31B606A326
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 21:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A31B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCll19sj
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so263547e87.3
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 13:16:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797455797; cv=none;
        d=google.com; s=arc-20260327;
        b=L6w36LAGppAQO41qo1mt1WYcJGyexWRmFkT3sRmcKIzVdbRqa1KnyP3T40LM1/cg02
         o6QuUVEPDtCDqqzTnU+nEX1G4SyB/mwHumR2veVjpZz4XKZMspvQaka3IHYhSOXjxSwR
         a+BGCK+1UdgJ9MPEJI4ut5FSOYz6MzrNaMMAAvvttMMDNOTRfF3jtVQY+PAQ6GPuB44W
         /ewLfw7KKFB7ZXFrV6TdgZl4QamTkLamoKuClbxREzPJptjsxKm3I7qwPnPNwvBlmYdi
         MFoR1otWyjiRRFLHKdcqOGMvOAB9vOgZYm5w4yLMYgVK03fsEOcIrFI88iSGoEdlOm4I
         F4og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        fh=6ft7lENN/0H+GdwoNsn+ylTUWa9hKMkDCykuHvYN3/0=;
        b=FI0M9AhICMFFKg71CQlYrj8GGmZmTa0SMvIbcU/j/pQ/4m5ew/hsZBwbhAAruhryx6
         vL4WvL4izS1LfKOA+8j1h3pGl8sW92rI1gHtlZVANKQm+vw02qw3FIlFvqALJhDTQw5Q
         jYpmPNZTJWFoRopQO7ObIiX8B57/W+A9+2lQW7K435kw7DbM6DoaZuhJsQAB7brY6jyt
         NSSjgZNTCBNmO0YzrmaUrPodfUFRbkCCgNvkfzBs3xzfxHrKOt286gL5I6fHZZm4vguh
         JB2WOObRv1LXHY7EPLN3jeE21uYaSqOlvCDlHCHHiBOIQIoxEb3K4a+xp8R+4HpBGQ6A
         I7xA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455797; x=1798060597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        b=vCll19sjrjmekOQZcEusdjs3f7tVNx6wGWIZaqTaKv5Fruo/8X4ayPcwX5I2PMHafY
         o0Ss6gyGIEDjPh4yzh83DhKUmYF+KIiuWq5RdRfF8BBZaxCZ8jbftT3ywcnbx2B2q+Mr
         ePG9rw9Ee1A/qUZGJM5TGWZH6mg1fv4mqB+FebK1jBJCGNHZFDiDdbAkcipl7Y5KaiJp
         nrCPhrc0I08dC1kpPOjO7rOLAwY0bDYaimb5xnU97cpdNOfRXG4PbF/EupHxfwcvNlot
         I/bV5JYaGvA/kM7SWFummiwh2CuEVpm3SQ6onlo8zuvomqkBlXLaC3lva17wHUxtM7mq
         3JdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455797; x=1798060597;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        b=IeFw6cNTs53hQ6uoJkOZ4JR5t/vC+qElPKK9kl0/Ozzn5l9hL+cHaeRGgCQ3i5hlVE
         nGzQIUd9KH4N8HVw0a0ILhxWneMFz1tF28hjJEt9EQagyzNWboQhDtgnARWvTyCscPBP
         XN9LyxwLO6Z7yKb9CtVaI9PFWpFF1bcYyGYOBdgh5CDN8kwtMczwQv7LfZPK9L/A9S5o
         OHBU3pItkY59KcD3qTkMNLBJ5fCEYGFOQZoOa1AKvQZTzfhpUgaBJbp9uWYBOoFKMDuy
         Frg2O8EtnEdLQlmVvix0tFu54gFAcFs42JBXNI3YDmcJpkdAbjGJQ64ufdvJx9SnPDlt
         j/kA==
X-Forwarded-Encrypted: i=1; AL+hErGRPrRZs0SJb37JibY8J0Y1qn3ZsXpqgoXiBUjx/Gaq8C+ieO1a5R7UG1s/eDpWSCMr+66wpZCy+K1eI9cxWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgiFBzg7yd1jBvDOe/PUHRSyBHG4o/2ocLFBn/jZKRqcSB4kt2
	HA2UjaXkg9bMPxV6BlS0DyetGAqkr3ZuTI02A7WXhjvsWSVoxf32ECuSZp36cvLRzKQ0kzKMOo0
	LgmK36IoVr+6l0WbfEjmhQs6JWNa73k0=
X-Gm-Gg: AZFdTZfn5D7UiscGeX33xYiG+AQFB604+fRuZslN8ugj8JEXECptoigZ78+nz97igjt
	wlkq2wBqdEIXq5kwJlK9UGvC8jKXj5vJmAocftWVymFva1ycdjYVtB/Pb8LFcScpjI6QDV5W7hH
	ArT2saSVA2fU0p3fYnoIfu/wdOwV2Ub3h7BchIwH+3absiM08RdhXYUexJMacSXtgtDmyi7aGkG
	8od6HlnSr2jF/wBVWpe5gkoijCINOp8eirhrlJlca8315u9Qmo01yhpmFxAunf5sMZ6EFGjvreO
	mtYK7scsjXTDZKy2AUkNmTZeCv5pM5iMJRXUclQ3wmZ8TmY6tb40U/ox0WCnVJEBzhjlekgROgD
	ectLWbnH/mBwMGFE8dTeku7v3fE0lwHs/e0mWyyLb9QQ197dNOUC1xVcmdxhWzcX57wMsgpq8/5
	jBWEB0ibf/AYzSolXZfoy4aDH4a5hOsVVnsE9B6AjHYtelaVEA+pJw4bYni422ymMIWE2BuI6dp
	kufVvqcZZOgbEBsqz2B19e5xDySG7VJ1Ofn5RqYmVusuuC8hRILjUrRCIlERnC5HcvXLcsdaB+R
	iQbRt1DomAjVY58Jduw74hkwzURcWcPRUEtIpQ8=
X-Received: by 2002:a05:6512:3e12:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c54bce314fmr1131847e87.2.1797455796399; Wed, 16 Dec 2026
 13:16:36 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216200806.1110049-1-gary@garyguo.net>
In-Reply-To: <20261216200806.1110049-1-gary@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 16 Dec 2026 22:16:25 +0100
X-Gm-Features: Aa3M54pCCyeCmmltWjZKkWg09LYS1Vl1zB3PxcbBjyAC8fMncnG54NASgfUBde8
Message-ID: <CANiq72kgBExcPkzZKTmuBFsUWVUpSzpsOsUmer6HmqaOuuvctA@mail.gmail.com>
Subject: Re: [PATCH] rust: doc: fix incorrect rustdoc indentation
To: Gary Guo <gary@garyguo.net>
Cc: Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bjorn Helgaas <bhelgaas@google.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Markus Probst <markus.probst@posteo.de>, rust-for-linux@vger.kernel.org, 
	linux-pci@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-pwm@vger.kernel.org, linux-serial@vger.kernel.org, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:08=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> I leave this as a single commit as they look like copy-pasted from a
> single place, and trivial enough to be taken via rust tree or
> driver-core tree. I can split this up if people prefer.

Sounds fine -- if no one shouts, I will eventually pick it up.

Thanks!

Cheers,
Miguel
