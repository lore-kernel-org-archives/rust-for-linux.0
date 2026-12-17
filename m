Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797495877;
	b=K0LYFBdbjfZMCXuWZQMH7yBLSU1ZzamHuZ1sIogQJvkwhsAMkRfrS5DI1NK7NX4ziaK6
	 6MPYWgSPUtBbDeayxT8eU6qubSWSiGODVYnMVnMXiXRs56CPGW/Jugey/mvLLglpdbetg
	 L4DQMM6dURpoDzFLlUWRX1bhXVWogkqO6KUxKKd3aYyZ72bKrNkwibu9OsIhVUBf8VuSo
	 ElJW2l2YmzwedmYGU9F/D5cH+Yvzd/jjaDhRuuUq/D8G090w+S+QEXCC1GZUlN0DYre0u
	 5xNrPI75gLD0lPP8Hsn2k4QIygI5rmIYORTt43YBcOz5PuKU0ye3vmHLjFy+NIawPcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
	b=nHbLgFem3AWpAGDsxE49TOI4eSCbsD1F2TggXjAUuwW9mNYiLJHUcSMrTwkGgu95ugLq
	 r+gZz8QEARWp6ulZVSbLwssJU/24R7jOPgcmZNHyNRIzCWSS6sRupgoeu/t9kDLaOzbXx
	 7+JwUxfH77G6O5p42HRmFn6M12N+u4FSq0hbvx5Y9e3RxlzaZAn659pGYePiPggKi0kt4
	 niSzwvQY6CQts6u/wPu+P14txaXuuk5n+NmKTUi0S0vU1DNHYtrY4nTIIlUjxGS/LWkkq
	 n5fafy8EUzp7ztMLnyNG+K2lZgsuYOLMjNeuifrMkL+ouqICebuSVhsBnRN8nQPwvgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xANvnS+b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DE4606A683
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 08:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DE4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xANvnS+b
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3adfe7a31dfso493511fa.3
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 00:24:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797495874; cv=none;
        d=google.com; s=arc-20260327;
        b=fhJq3C6D4H2Lh6pk+9mwirNMdYzdkeKmoCzgqghyEN7OUh/KCJ57UL6VxKKlwC7hPq
         HoD4v1X5WS9OBC87O9ULE3BpvwnuiDrFlori/nbNK03Y9mZNkDZi1hSeOYhuokM8L2ns
         fUrB3rjuba/ScqimaYnnQZTY7j5BBUG465LQcNgY07Rf48xh647P7DgWKgULXrExgsJA
         VJzTYKBVnbdIaqTpVnQ2GNVmCPr6CSx04ZjxqiW6tVUcN/vm+eq6q/+xCSNnA1w2M17r
         mp0tfQ/Ds6ZxuGtOfHMN11/b/kFKnja2UzIiWH01ZczpUKQkH0xrSm86OpqZ7cPRFVMH
         dU8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        fh=crKSzBDC2rCG4ciR94SLnbzKnStUMNuraFuV8u0EeqY=;
        b=fS4zAkIz/V6w/S0HcPpj07Gy+ossLvRHLJWFuSqaqMCy0Q8XAhxfcoWaeAIMJE2B7b
         O5L/Hqdr/4zq+vQmAVeRsWm7YJeNCBvgjRNnUtIKgDmQkoo0NYb7Zu8pvvulaFxQD+Re
         HO+2vrDula+CGD0oErc5Vtdgr9ZpP/aBxxQbVidpf5vrSaTcZLa/bX/9hnWmy9cxG6wI
         mVgwXRnhYjqJg2tKJgpOMB7NyHbZxM3mM21M36AGHaZbmzpDMMu1Fd7SiwoVXc0qlTVV
         eHC09qK64L1BLYbwULo4kfBjkJlRRKBm7O+2xEYI3+1G3nzM7v1viKIBUpexA8LfpNcZ
         DhXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495874; x=1798100674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        b=xANvnS+b95jqf+lz0PrriQPA7aYnomEAKcyCpKN26y7pTOWAuLAh6UYujiWmQq7wld
         waRJEF9O9Y9UgiEpAToQeS/UpcnV3sOye1RqpUBtq5UDTbdB5Ph3JunrtQHBkIavV11c
         rYPoawH3fbaTPDBnwK3TBUktZc214GrX4RumNknUh+nz/1uCXsUTyT9ShAfX0Mn5kUKo
         TyYmCnJ6do81pGebWvsjmv9bNZX/QaG1668oDbJTEG2jfA156be0i072BVaQCEerIyf5
         7Yzs8wE11se64HOqpyqRKhPbrmqikSL+KeVdaZmFJ105w3Cqbte5v3f/vh6mc8oS9x00
         FWwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495874; x=1798100674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        b=HPj7NkzP3e8qSfxRzFOJaKWsjHMx31ptQONddEJcZTB3+OM+2c/QqS049NklesIzJi
         WUpzuLWXG++6dALOKvvZ+abtUkuTvLWOvbpUSIA1tRSoi4Y+ftzAUbYVzmBpHLZIRNx/
         pxui8qgQLXK8EJWjIpIt6n6Ic7IzfJBm2C5c75kwyxQbTBlZs5jXIBOZK4nJFR+xAiOo
         ewQX93QgoJ305iHs9DxsEs3KhQyi1RDfd6oERlQnv20oVpek/4WxuOI5YBf/0hhndomd
         oEzXCWm2nttiRf1h2IzRnizd/sKFCqq/oM+5Sz2P/DPCWmsQVsGrXl+U1xQrlHhY+4os
         79ow==
X-Forwarded-Encrypted: i=1; AL+hErFx65K7ywuPOgnxaVJUY6d7pYEwfgUGbrimzvG0/WhPz+1UgTUxs0fcCCfeRSQfE18T38cPk+BC15X1yo4spw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG97yVOZOWCefLmbYnbrZNUKnMPBq4ogIgWPaLfKYBdkPVTFhUX
	3JiP3B/toLtoy4iQgosk9R6dGW4VatAPaZ7jnS8Pb5jQ/uikxt7XD1vmHvkJ6Ro8yf/z2ZFESoJ
	US/Ryw7VyddYCAxpJRGCoIHkCt7QFLLY=
X-Gm-Gg: AZFdTZexSPTOVUDAgFfx9oFIE+rrAX/eKC+KQR+/pOzYMRzdz1BDclFgL8wawy6HISj
	nZWyfsqxVZKMtEoceP4RC+ezI6v2uFAonHe4aoUKvZ4S4gzkwSyXb/JwD+E+3HEt9/T8OEpzfBy
	OmjUAKcv6T+5DbIZjjAVomG5dw7Ncc23h+8MFsW0l+ZTq71pqlbIWuMm7u8PytM/jMrPVXXdg1s
	L4qNNR8CZrEOLx+jfW9BZnfmmMn1gCW3flOX47/7xwMnno4do/yBfateXplPRuN7RIt02czcaEM
	mnwZdgrpXNxea49wXMo2blkdclP0CeStTwxiov2Xle1Ya1Lme0P50gAB8ggAECbCU2G6fmywi1l
	Q9i6F7dV0LrNJ9A7/8h1IdVaV17XRaU9lA4J+mmFp+ekF2H9P2LZ7AGAItpjbRE/bYd7S6CAQod
	9X4ylovRJxjBOhHaJ0/VMLrb28TxaLcf2TTZndv++QipNH6y4b3vcKm26wK5D1ny0T+NuAtomXo
	+q6SX0iaJpSdFRKk8EoQOQDzt4/kaLx7z62s/AVpzBi0HP4KZN7SHw1OjXEJytqJN2AtNY3ZqUz
	jI1VhEz2SV2QpZqWMXo=
X-Received: by 2002:a2e:bf07:0:b0:3b0:3bf2:dc4d with SMTP id
 38308e7fff4ca-3bb9ec6a0cemr1877281fa.0.1797495874336; Thu, 17 Dec 2026
 00:24:34 -0800 (PST)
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
Date: Thu, 17 Dec 2026 09:24:22 +0100
X-Gm-Features: Aa3M54q7NKPcFDjLU3dKJywA0HhKMmROkPYQ1YvFltAI9IFi3W-fjCBGIIEenMA
Message-ID: <CANiq72kG8q6oqsS7ddx09OOAS7NRJ82a=8_g_J2jmiPXrQ_8OA@mail.gmail.com>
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
> Rustdoc strips shared common indentation from code blocks. These code
> blocks have a "///```" instead of "/// ```", causing the common indentati=
on
> to be zero and thus the leading space of code block is not stripped. As a
> result, the rendered docs have a spurious leading space. Fix it by adding
> the missing space.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

By the way, I requested a Clippy lint for this a while ago, so:

  Link: https://github.com/rust-lang/rust-clippy/issues/15023

Cheers,
Miguel
