Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143553;
	b=YaUWUCWsVJtUe8OjMa0HLIcEjWVaN6AcoCpW89Rf6wG+01VX5p9Z9GOl1aXDbEkpqCRU
	 WArIy7Sc0DWIfXrnOJ4kMtF7BPy88ovd5y1jGOPiBqh4xJMKBaaBhYiotJf0eEGKCaFzx
	 m3KicZ7rycu0guAT4h6AetKAHaSXJCXD2TMC/begp7OKgVUi6HXKhGwwRiG3eHYCsPW8Y
	 XSghTflTrvV3H+XCulbjGEbMrwxoQT+Mn07RU2yCZguGH+bXcmIKqEbcfsVYKJ0GU5KHL
	 /b1k0uMsBrcDaEFxdD+KOoiHvw8XZU51f9aeWWCXsTH2gHct7j8eS/KXCNPgXcRq4aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w6ygTxoDgo1ws6MJPQjtClEwtD2rG0W5m68h+l0I+Rg=;
	b=WWqyhvCjwQhDesYtkjd42a1cQBHDXaYxF51NCBidVvVkEMo4xI3Burr7g1QvEPmwtif9
	 1+iMtN+CL6oVi4PUyVqAc/emVwPKfkjpa91DTzCtt/xpt2jx/uFxz2iO8mATEzwUUx7/6
	 rkCKU5ZmI0CNR/RwUhsiTETfmmd5Gp8OhCmKW5K2ogb8knUen+J742sCrxcbKJiO0k90G
	 b9Qaj+K3LletpLyyQlsishHTaI9FKlQt8pMlrUb6f2DzRavBXMNy4joiKJtk3s49QVwg+
	 GJC32iFLqLm+GtiugwaCAkGvdOWwmyHrKiplcotZL/YV/DS4FrJjQiga79mkm6QRp4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0eXiYjq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09AF606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 16:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B09AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0eXiYjq
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ab1bb9666aso8980641fa.3
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 08:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143551; cv=none;
        d=google.com; s=arc-20260327;
        b=n4qHoy1vsYesa78DQLK+iLHu7M/ioLkCHybYr/TeU7fEvYwSrAuCxPZ3iXR0TVCpdv
         dOv0pbRPOrVg2P5ORXSC1tPp5qWI6LlUgEg0ViEpl5OMrfKDBv6T6tn41msVDhNJerqt
         sVqalgtNftg5lpJWKrrYQZ/IfKCDzf9GEKuyOc68WGhFytGTxO7H/NIZofAoJe8JrCdH
         p+HcnsU7P9dWDYsRbx7LVS0NGJL5a0zpuFDhZIuAFcQE9cld38s6B4tWnabESfHzHMQp
         xaVDOt4MVKAU1JVKCle2wZ3KSZ6Qxn9dvfTyUe+i6/RAeTbGUmf76w/eo4tzxjsO8rhP
         e4tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w6ygTxoDgo1ws6MJPQjtClEwtD2rG0W5m68h+l0I+Rg=;
        fh=dGoXNnJHDCsapBLt85i5EB229NOdrUDRSaO7M676oWk=;
        b=FzOQsBJHRZ/8dkZzHaeFSlzEXlMh5E7+l8T7OfyEg/xdg4lAPF/IKiarXVPqHNjgol
         wHJ8D3Rd+IogE+VbzBrPaepfMXqk/mufKMAlOgidSVdFKTDFXsKCf3MOXv7Swfq46f1+
         C7Jw/1Gm0xGBWGWxBok0mhYan2We7jjGrgkULPSbXOscXPGzHtpt1PKbn3Fl2eLPjREW
         C1/zJJ5c3E4W6FLlIOfUz3YbivVloqp2kGey7joEZxoUnuRvg73W1nfFga+/aQJpKPpx
         QO507J0O+B+Z2YEygokKlcpT4cnlIWC6f4Y4MuMqK3uR89bKecoo5El+GLKof5sQJy1n
         GgGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143551; x=1796748351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w6ygTxoDgo1ws6MJPQjtClEwtD2rG0W5m68h+l0I+Rg=;
        b=t0eXiYjqBOCep7X461nRFjrS0/qyaAZNg1rJtbp5tWsH2BX8QPj6K45PFF9rh8Td+Y
         c00tUc6tWAvDezcAkgV/WM5PcqwBN2TQ3QP9dmjhz+cwc6bFvcg0ifuiNuQFA6OaZBvY
         tAVrAMxL6ab9diztcvbLouDeCXL0XuzOTx8s/kO+Imvxxwu4yqB/YwL+P1Mo+qyHWVlQ
         c/OhwKtXkSf4ISkR/ugqz0pUFgX6Pqu+tk2f8t5zRGhshgraKXXExUnkoSjT/L5sgxyf
         BZn+k+fYenGudr8HI4zLR8XpUNKfs00iKTN9zEoMLuUClV850JTT+zEEhq4W6CKr0lfv
         +u2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143551; x=1796748351;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w6ygTxoDgo1ws6MJPQjtClEwtD2rG0W5m68h+l0I+Rg=;
        b=KyyxtbXWOZO+Omx7mmYmYWwqXE5hT9Q9YJRp10Wv66wTfat/PjiU6oeKc1PRTyjkgD
         tzQ4KYhCV+rgjWWBsm8WW1iR2p4avVfpMWpjUfEeUDcILqZzMlah7Bqaf1dzlYCbQQ91
         Hi1zr9RNFyHPt+I7iaYaZjv6gjCI8pyMyZpvr5SA1OpHI4AJQ++FWWiIIUWzxndR42tz
         +sL8q0sfR8XtLJuLO7KbajFibWtY8DAZOqcvtkyBIDF6GzYb0G1TggYQDo+gAgk9rPVX
         0LhAyokgok8oCs7Yshowwi+2jOiFgTNrL9T3AR5OzoGLEwJsdaM4RymEdJT/M2pTjpUB
         UP1A==
X-Forwarded-Encrypted: i=1; AL+hErF3EGXcA5UYs4LQncpYtTDgeVJDH/E6xKAsm8AAtMM03kBdUWdlZUHvLtVhBwJwDwjODmiN0Wtew0i3IaJ6TA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/F6cWjryxvcEsmWF4n/bldCVSWuioy1tumfd8PGulpYBc4HMLG
	uC4q7vOt2Psnq8d8XWjlKa8Hhw6OoZG/3vdxUPK3J2djq1ysbzwUkW/8/u0aEKkAe/WSTndmrZT
	o50acswHHdjHWR1Od2FbQK5aokR3uOsI=
X-Gm-Gg: AZFdTZft3gg93i68sbVMX1UV41TH01+mxyF1nvQUFEbeL6exEPOf15xMj1gGGdATHEe
	dP2LKiqOW35X1eC8n1/6urcpJ+o1n2AYyo68pIjvPxrST4VIigjvMr6ImoGzMiAMN7BeWR57+WL
	noXJyPgNRknvKhNeRrrFv4L0NjTU3tNL2fpti1q9NdbnVX9ksf+Ul0raEgqWB5Gj3koj8wqVS2l
	/R8Af1LlTOfWKgZOa4PZno0rNXzzWOORQLAhwM8oOEwXjPjRTNkS7EKdfH2PoLzlkEIbz89u9mh
	Dzs7ogyr8q/1t30AOKNmbbD6tI1Wrf1KgCdI2QNqbF/Kn9V7UAfVSJTbuxS8IEJq+2AZFSeCqG7
	Q5OwDn0gDbZZ8CbHnegQB+cv/9472O9fMNEfIQb5c6KWE29y+j4yg5aJqEcpqgGAzSbdCdiEOAU
	4oJwP3V+6bsO5Li+CQPSsrBwnf2aGCkohjPQZGshfDoqjz792e8S8xC9N4cC/0NEWwpPgfSolVF
	sxl3XDUjkcehDgjpJAe7SZL0EP9FwlnioUaQ/e9agaLJnvXVkimL5yUwEKTo7mAXsfdNu5j
X-Received: by 2002:a05:6512:1394:b0:5c0:da9:407b with SMTP id
 2adb3069b0e04-5c1bc8722ffmr13804033e87.5.1796143550581; Tue, 01 Dec 2026
 08:45:50 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-dev-optional-v2-1-c29e08707002@garyguo.net>
In-Reply-To: <20261130-dev-optional-v2-1-c29e08707002@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:45:39 +0100
X-Gm-Features: Aa3M54ow4jN9gDTrI_ejhscakrBTCefXbyM5mgy78hbwf8vP6Ovle2pIcP2lFr0
Message-ID: <CANiq72=PRsUFxcc1WvkaSOiEd+4EcjQzH+dj3udye4j_EWL+YA@mail.gmail.com>
Subject: Re: [PATCH v2] rust: macros: drop underscores from `#[optional]` methods
To: gary@garyguo.net
Cc: Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:45=E2=80=AFPM Gary Guo via B4 Relay
<devnull+gary.garyguo.net@kernel.org> wrote:
>
> From: Gary Guo <gary@garyguo.net>
>
> In the `vtable` macro, `#[optional]` methods do not have a body, so they
> should not require underscore-prefixing the function parameters just like
> mandatory trait methods. Add `#[allow(unused_variables)]` to make
> underscore unnecessary and drop the prefix from existing users.
>
> Suggested-by: Miguel Ojeda <ojeda@kernel.org>
> Link: https://lore.kernel.org/rust-for-linux/CANiq72neqitKHftQ9UVJaKLkcUd=
X8uAWLtoE08-G784mqX+H9w@mail.gmail.com/
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Signed-off-by: Gary Guo <gary@garyguo.net>

Applied to `rust-next` -- thanks everyone!

I had already locally applied v1 where I dropped the underscores too,
and I also was going to say:

    (I didn't do `open()` since it is unrelated to `#[optional]`)

Cheers,
Miguel
