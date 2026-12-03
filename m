Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296542;
	b=mn0KVSYxVp7D8OC66z66RKJq4VUcODJbbw8FjwK3iJUe4XQq02RCypSGvYR55FXYdAVc
	 OThsjsUPl3MfTjbERr9eCCkJnvXg1y2kQwVmoSmAQ+1bRQxPiPALQrd9DcTZ4kY3ji/dD
	 755ipPnXhFanaPyQZeP62EiW/zvobI3IX9/zlsrWok4U2bDLVjsbTs068silmtrH/yD7m
	 +xopq4nd2hRJRpCzHCEMLYUC0/1lfzx1/xZjmzt/2GXQfUmvY1T82G6fFAJ65/yl5ebMp
	 1avl27KOSTFC7+sJA7J4rUx03O1KPLztwAM6xZCyMC5aLUzvr+n7Nchm4wj2fgsAugg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
	b=qzdT+fpXfkxpyrOWneIWTIz+XMKPIcW7zedy30fORTlVHy3JqUdKy4904CzSQN/ssWZR
	 Q+AR8m8vZz8Q5C2/uwqId0oXTxH/bWL8jD02miZDaR+GUXxnuFsryQDk0cMjcYJ2WP63b
	 q6tnCTKKeoxWB4sPHHNrqxfZ5Q3AHkawmPe6EBde2KPZ+8JyXZxCY6LkFtNG/e4S+0Fiq
	 wH2LtVlY4G8TT643R6FAVXz4MRyYA8oh/QfoWxBIPFwgz0skejskFWKYDICbN68dw+zbi
	 w9xUF/IWy1Xds+rb5hhFVG/nobQ7Xx2tqVLpXquwnh5HkpyUBegII8UwQsIUytfGn/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pELKH6Zs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE72606A688
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 11:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE72606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pELKH6Zs
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so388693e87.3
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 03:15:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796296540; cv=none;
        d=google.com; s=arc-20260327;
        b=Ss+8s0rumYon3YAP/czyG+Gck8KQnV9pVT1XRm+00R8giu2CBZ/8y1NaPbykAFeJ+v
         +g8Ls+30HQ/hrSxvN/v+cQX8Fc9tBFF2Nal1NxFbybx8jF1gjNSKo4/+vqFCQcTTmktC
         586MX8/QFELlxi1gnoYFzeruYlkJAfpuU80MbTaKOU1vVe0tIldAbbI6lNJTR6eJTVtl
         8FN1uFwkf8ckuurKgFU6QgJqb8NVg9vDsJSmQ2z7Fr7VGcx0Syc375puoN7CUox7Q3do
         j1Ed7BivuIMhy+m7f0k7yCYlwBZoYFN99DL1WUmK7RK8XgPOgpwLey60Y1sL1BAR7aLC
         CIDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        fh=R+9iLiZiCCuQBXS6metL6Yn8+32NwbG7k51b5gL+6y4=;
        b=nl5nP5UyKtwn8w3JnFvziQQPgpUaMLe0Wu0YS+8oxvM60sK2M9ZP/UuQH4BsfxJ/md
         9tMUTsRz9uEDemsVROaAcpSi5NXcmgbzbKiPc50tRGd4bA3W/heGMsGSE4CyaIBx2bZg
         Cg6SWPFYeS2cSilOeOKxo66SsTyE87sxA8VfEsx0IUdauzfUGZ7L/SW22XTIZ07ZvnXq
         pwQQMPEW7Bo00iekKw+4buk4hLteNN+TVlC6s0L0+culxHNQLyJr3yQKWCNo9Iic7fyD
         6xnfYNKVgfoFq6asONKSkdc6Wxl6wv7g7tRiiK8QQtgN+kLlI9KRfkRB8A61XjI9Zx5x
         tBWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296540; x=1796901340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        b=pELKH6ZsRLMaihk+znibkNsdCNC0umGqMYtLP7rDvsH3W//zGEtmxR6Z1k337MZ3iw
         9XcpNpuGoXlIql+K6p0RwqS4rmIIPis2UEX3pzAF7qYPKqk1e7Tq968d9e9PC37y9Hz7
         5dlmdxbb0TylbVHjljCp9DPb9uQrzfPiMzCwZndWhtGL9hYwYEc2MaGhTpRBQc0jzZB5
         xK56GTFf7VjEWfAkE0AhH1XS3Ha31PE9/t5PgSnYuuVy5cf8bn9qx1ZfJLcrK16mfFyb
         iNcwX19/feVX6tehR2Nqu3zpuitw3SSllQ31K5DCKX9aRE1V80VJC3cdN42a8uiQSALo
         Cfzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296540; x=1796901340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        b=0DqjxkjRO0/pe0/JGeqnSEqDe/9TOlxDtHudHQYM9wpoSxZt6pLIzcV6bMKtka0GHy
         qSw6zli2rhsg6hyOHsPTTJw8ESYplsjygyOXNL+o7Uxo05d6tCY+EDn9Yq+knfvQCWwn
         HaUj8R8DhFF36Ha4JBwEcAorzfKPI63Tl3xkzyY7bW8KxXT1HARxYXhD1N/bo6kSSjM0
         GRKmQkTPGiseAxKjcNazuIestJreKB/t6UfoFU+wQRUegusWVPa0duIITGCAsg8MCFE+
         lisec45zVoe4oXAaTs3hmggORERxRHohXi4GotUwKQDCByOvxms/0lS9IraKoC5dTtmV
         uHTg==
X-Forwarded-Encrypted: i=1; AL+hErHCr1zQhIMZ4lr/70c/6dR9d+SaUa66Qx59hlmaM+T62ZhlYmzxtWurR6na8vzbSZ51R6cmlHUPfrxEQWhCAg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+5UtYLooCNRr4ORYjoe2nft8vTro0qGYQOn1iqDN0KqusgL0Oq
	x6/HWFp2iQ594Z4KySkdixNfsJmHYohliuyVu+RXbAgcxPT2ujBgnmsaMslTO0dPfkzLbAa7WHU
	/6db7awhk2G6riFT6QE1HsUbJk/cvE1I=
X-Gm-Gg: AZFdTZc1NqbGAPTv5gJgWJrryyta6anjAI/HhUKA66t9JYpfpAUTMmowAgmvviEmEci
	dY7jjTu1YY1igNifgfdeZ1tCaAoQkvEL0OkC9RK6dU7B3mRd6LIb3M+ff459EHAgWImZ8tVaU3S
	x2fDLoCARVYHjegootEWLUPJ/JIqqdXsXf5HqszKFcWreRMOAETFayhdzRWiyUzIMzpxO3Dc7lV
	YkoIO//LDr2zyQuPGkSH2Tm/gN7eFiKUY6EJEcSziuUQwwTSAFJJTqTJSb8tqnbgTTYzALfrUx4
	eE1W1XbXU2wqhhLAQNHm9QkmMAWN4uE3YYHXUcWW4qpvhazeop3gEOykzWUSmIgWTuY/sMT1tj3
	lxUv0w9z8oyaWS2him3VXvZvwYPsMdvHMewu6ee3AmT19jqeTuAQ1cbUYW8vsTUYCm/cdyspshQ
	pWQjk7xK0W1fqso2MZOpK0Yuegwpsx8uumHuV0ivAOHqfMHDPYgCojBOXO6Q5xwagZM7mvtpAZY
	sIR/Cp+Xwthik8zk2TvxcNBFlxopfAPz0mx21HTesSXtG9AB98fVdOmUF0XdRd8Jy0f7f2i
X-Received: by 2002:a05:6512:3d1e:b0:5c1:57b9:90b2 with SMTP id
 2adb3069b0e04-5c37b103562mr593420e87.1.1796296540287; Thu, 03 Dec 2026
 03:15:40 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260518130157.362555-1-stijn@linux-ipv6.be>
In-Reply-To: <20260518130157.362555-1-stijn@linux-ipv6.be>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 12:15:28 +0100
X-Gm-Features: Aa3M54o1BgW3b_SWqSKyFJUpP03mJhKGNsgUtnKcUFd0dpDwhy-HrkIq_CQMpT4
Message-ID: <CANiq72m8318m+hfAQYby-SpWRHfCK=Es-Mu=_n3PrvR-jTJ3bg@mail.gmail.com>
Subject: Re: [PATCH v2] rust: bindgen: disable GCC latent entropy plugin
To: stijn@linux-ipv6.be, Kees Cook <kees@kernel.org>, Emese Revfy <re.emese@gmail.com>, 
	"Jason A. Donenfeld" <Jason@zx2c4.com>, "Theodore Ts'o" <tytso@mit.edu>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>
Cc: ojeda@kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>, 
	Linux Kbuild mailing list <linux-kbuild@vger.kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, May 18, 2026 at 3:02=E2=80=AFPM <stijn@linux-ipv6.be> wrote:
>
> When CONFIG_GCC_PLUGIN_LATENT_ENTROPY and CONFIG_RUST are enabled, rust
> bindgen fails due to latent_entropy being undeclared:
>
>   BINDGEN rust/bindings/bindings_generated.rs
> ./include/linux/random.h:24:39: error: use of undeclared identifier 'late=
nt_entropy'
> ./include/linux/random.h:24:62: error: use of undeclared identifier 'late=
nt_entropy'
> Unable to generate bindings: clang diagnosed error: ./include/linux/rando=
m.h:24:39: error: use of undeclared identifier 'latent_entropy'
> ./include/linux/random.h:24:62: error: use of undeclared identifier 'late=
nt_entropy'
>
> Fix this by adding DISABLE_LATENT_ENTROPY_PLUGIN to
> bindgen_extra_c_flags.
>
> Fixes: f1385dc670fe ("init/Kconfig: Only block on RANDSTRUCT for RUST")
> Signed-off-by: Stijn Tintel <stijn@linux-ipv6.be>

Applied to `rust-next` -- thanks!

    [ Made author match the Signed-off-by one. - Miguel ]

Some months have passed, and I didn't hear complaints (or anything,
really) about this one from the Cc's I did in v1. Taking a look again,
it seems like we can't really break something else with this, but I am
Cc'ing again here a few more folks just in case they don't want this.

Please shout if needed.

Cheers,
Miguel
