Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795951016;
	b=EsXe4OyMxtyyeVIkKFfH6OgrJE1faMn9XFEJwNW3TJoV/6rOnfMipzUZeVkijRaX5pSX
	 kwkbqAIoM7cnrByaOdc48MKWuIOWNjSQ20EUpmTlk5275ICtKKPcLS9rHLjQbtLCpUkh7
	 4fZyTOtr0BiUld3LL27k6UKBVtQDpUw0Nf7IN68+p4ffYDh2Cs/Zko04+Gu5tv1p0fJr5
	 AOyyto5TCb1tNaTkVRMAidmOEA/ug5YeUJGY+wD9wvURAE1EwnP6hCdWpkJLMSjktkBHB
	 1NcQKQhGRMPqiG4QJG7oYQfLDGTwcHsOJ8qgGJU65zV69Hmz/IiW5l0ON4Niw4j0BTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=rt28tDOGdfhgvRT8u87hiGV6rWh26t7na0x94a3usYo=;
	b=tiy27uets9GywY6jlBeAjpFwPGdSEqtpVHrIj610jP/Xo2woMJLTc2qMv0FocScXtKLb
	 04lOhRNc0X/Ez8tuiioHn8VHMMFBYyziBX2q0pHRys8dos56ajnU488pvkrc/wGOu5B9+
	 pH8dnlW9Azi3IWoxBKm5G47yv66T+LBteRyAUiiVoE9m4bmDYoVrbXhHujbLKqrvwI1Ai
	 tY//DHqHBArC9opZI1Q8Bzkv6AwCPbKjq7MW2x/CIYNJg6Gdl+heFDmVQngBEuT79CgYw
	 oQW/9YdCHeKWJ6YLJi411TLagHU15Yhz9z/ZhtOWCY0fjAyHo+fN7Zb8EYwu1nbDEAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="OWj/6whP";
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B7E606A323
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 11:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B7E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OWj/6whP
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a359c7f47bso78399875e9.2
        for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 03:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795951014; x=1796555814; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rt28tDOGdfhgvRT8u87hiGV6rWh26t7na0x94a3usYo=;
        b=OWj/6whPz23idrg48KLqCv4yXjSaQ+EJMHKQLpBjAfOhJiNjgggdDlCgGcVj3O4yyh
         kI3gtPbK//+H9FgyZEzj4OSB67no1Hu2YSEg4pzKcy4PnxWJVrJr79OxS44epW4+sZ5g
         cZ2ZiydhHzr4rlSbtf+Gx0GRUKY9+MkTgxVxH7xkaZcRApBMlE70g3wxi8weFKz9ypKJ
         xtKSAqRnIZC994BmkJ3VB8JnyZ/56LP7P6hl49gFYlkX0WQ2irZaD2hvDF4Bk4ecjrvN
         X3lbcN3P8P9gwUhdz6oK86oYdT4vySj3FL1duyMYdw+LLOBka5ddSKdU6OJvm8R4MlI+
         j4HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795951014; x=1796555814;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rt28tDOGdfhgvRT8u87hiGV6rWh26t7na0x94a3usYo=;
        b=s85vPRl87aT8rIzQA4lhfO9yEFV0eub8HsWZbPv0+WYwsxZFPyw0axAJsFKpaE30GK
         zoQEt4s03zpoGq71lDtH88lciN4JENKYrWr/ZiKOIp7VYYCwU53pxwmMu2JUv0yvimnl
         IL0QsaF/L+7HW060I6t6zY8m98atbja6qZr0Dm2MVxaZ6CDFFRQ+Zkbk8UVMmypM9Smh
         XfPL7+LQi0erZKrpWSewVTRjBCaps36nyIt8wNoiKoJf9WnFwaZJazrFYLHCIT3XxY2m
         derYF136m2nut9q8Sc+Si8Qe1q0G0WQD3cpbTbo0cNG7feb8VGJcrJ0L/3FB/DfLhHuC
         ZPXA==
X-Forwarded-Encrypted: i=1; AL+hErEN2QzsW8tdTVvi/icoz67PKMo0G0wkf6T+aTid80ZbAUOwzNUYxwNg3PTJz27CuS0YkHQQ5kEI3ApNU5TO9A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/a4a+ERB18zuOe8AG0fbnfQIWUd88BZhtC6JuydCfhwdgDHCvD
	KuSz/lWeoa0zC78SK3tQQDUs2/CANAZvQrtv8B0iwNqLHUc75pNLZ52JAyz+ysoMuQLtgFNlZHi
	1cO+3npIGa882ibDsgQ==
X-Received: from wrf5-n2.prod.google.com ([2002:a05:6000:43c5:20b0:4a3:4620:1d69])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b94:b0:4bb:6f41:39be with SMTP id 5b1f17b1804b1-4bb8880ca3cmr735385485e9.15.1795951013899;
 Sun, 29 Nov 2026 03:16:53 -0800 (PST)
Date: Sun, 29 Nov 2026 11:16:52 +0000
In-Reply-To: <20261128153529.143070-1-adhyanshverma2010@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261128153529.143070-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129111652.1264306-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust_binder: return ENOMEM on shrinker allocation failure
From: Alice Ryhl <aliceryhl@google.com>
To: Adhyansh Verma <adhyanshverma2010@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Carlos Llamas <cmllamas@google.com>, 
	"=?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?=" <arve@android.com>, Todd Kjos <tkjos@android.com>, 
	Christian Brauner <brauner@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Nov 28, 2026 at 09:05:29PM +0530, Adhyansh Verma wrote:
> In Shrinker::register(), __list_lru_init() is called to initialize the
> list_lru. When it succeeds, ret is 0. Subsequently, shrinker_alloc() is
> called to allocate the shrinker. If memory allocation fails, shrinker is
> null and the error cleanup path executes:
>
>     unsafe { bindings::list_lru_destroy(self.list_lru.get()) };
>     return Err(Error::from_errno(ret));
>
> Because ret is still 0 from the earlier successful __list_lru_init(),
> Error::from_errno(0) is called.
>
> Per rust/kernel/error.rs, passing 0 to Error::from_errno() is considered
> a kernel bug. It triggers a pr_warn! warning ("attempted to create Error
> with out of range errno: 0") and falls back to EINVAL instead of
> returning ENOMEM to indicate the allocation failure.
>
> Fix this by returning Err(ENOMEM) directly when shrinker_alloc() returns
> null.
>
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Adhyansh Verma <adhyanshverma2010@gmail.com>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Alice
