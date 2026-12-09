Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798108;
	b=2DeXg73INqJjXkPKmhflNdxaKD11vWr7d8xyaAGE8r2aSTbDWTUTyCCQOh14kcVIfeyH
	 QGwrbL7mfMce9nqd5uKDlu5vXXmo3tqzhW5IwE7lRX/rj//HVKF6nLbMYiintdZhnUND2
	 2mziDHJNrTdh/rjBFsVrXgHMZNde2zrhz/t0gNQmD3xdt+C3Aig2rZDyIJiSpsU43P5np
	 37IrADwh0hb0fGn6gBf7kP19oo7e/85QswIZojRT5BRIQ2tPl++pgSvT208ZM635fKtBt
	 IpbJIP1U+PEd4Ch1MQzsGtPejQ9BgCMvqcuW8GlXpbdjHuFuuj7buKBjCKNJDipdt5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eriL7YXvQpC6TRuFV3OR4ufI85QFBkg7TXYGvaULA3c=;
	b=xRk+ODJ7Iesf9NeeDPOY6mnvI7f+2NRUu8NStuTdO5ej4iDsDgtM7FuYS0KwZ5ZHHOyy
	 m4DLQPh60dbjTokElUZmU3V2pZG8mXAVYQ1hei+UVTt+AYoNP2g7o63xG/9IeNDFn/5ZN
	 lxa9vc2jH5To5RB0gh5IqnBXux5sULZxDN1H66bLL5YrkjP29NHRUUPrb1qUQH9G9pNMd
	 joVoJzIsrCtwh1VmxeM13ZvKcthcEZzlAVuuya983RtWROruPFH+kDzCQvu4U6ev0Oi+n
	 NY8zSg4hYjWoPdLesIzo+te4warRKjuzJJ1N9tJV1cdlf49I1SVsD3CgLxfdW00B/CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOrYcj5q;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270F9606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 06:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOrYcj5q
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0fc747a7so487753f8f.1
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 22:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796798106; x=1797402906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eriL7YXvQpC6TRuFV3OR4ufI85QFBkg7TXYGvaULA3c=;
        b=NOrYcj5qlL3a1PPNo0IhkK/T+X4Rd7dS+ZHmcsORjd9VFelVJsYoEuWueiX0ft4DC3
         gFZe4cQHRSlVTwt+EVK+EBSKRscSEe2KqWargzXqXVEm2wF9jPAGhOZUg4BPa0Nx6wAd
         T7iCXuW35Ywyi0cN5Qa/OQGH3c3paJgGEGBf8n1I7XEnliQFDf2dlYaPI93cH7pLZpN+
         90cxLd6krTFIHCZ7fmhsheQeRXlXmdOwWVhAtXwTiKIDtr3IiPR926tqvIiE8LAzN4H3
         EoLg+OLyXw7cLvUZg+xb8V9stat4X/IFWWoXmP16Z64zUqAKiw+wpFd2csofiMOS99Q8
         LVTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798106; x=1797402906;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eriL7YXvQpC6TRuFV3OR4ufI85QFBkg7TXYGvaULA3c=;
        b=UDZbhGQiMRGI7WMxXnTcSqRn461sr4HiUpQobIvq8LhUL2ax+wHINg1MbRXlIKpfrB
         +5uWJCiSKyw7bK8Yqhb+GFpJBpKxxjZ0qDLbkY3rhFFOICk0IHebJLpDK/1GenaNWSwq
         dVtT50jJ+DEnAv/HF/Z19c783CiZozdTMH3fnRxmpi1gzsLaDogDf6QDLBfqnlxUnIUP
         AuwNVvbKBfPpCJwL8coaERSd+PVelmdDUFttTkLeudbkS1OKNzkRXQpnaJLK8pFV18T2
         EFI6ukPjn+t8HlMa4HmQj3XsOR0v+Iv96WiQmuGnwqYC22IbmG0c1zWfGwk2nW/IKjqX
         B6pg==
X-Forwarded-Encrypted: i=1; AL+hErFdGr6SQ0Pkd1ssMrsYwM0pxwwDYeQW8IbF5WUFfvg6CTa9NLO9T4PkgJasrqZEdPTUrN6TjmbC3aWnKOGf+A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+4Q+FN0W80cdd9wTI4ebezdG9Ss/jMHJqG1Aq/g0mxNmsx+HcN
	rH3Afme/1kkws1WIZUzFSpmconcYO2XOOo88oVd3wORQrH0bh+3S31qENsw9UHzTmWTnmszo1YU
	k8EgLks8KWNYQgaOlyw==
X-Received: from wmjq10.prod.google.com ([2002:a7b:ce8a:0:b0:4a1:7a50:46c9])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8b84:b0:4bc:d9d:f46 with SMTP id 5b1f17b1804b1-4bc0ecc56afmr35987885e9.3.1796798106416;
 Tue, 08 Dec 2026 22:35:06 -0800 (PST)
Date: Wed,  9 Dec 2026 06:35:04 +0000
In-Reply-To: <20261209015319.1395201-1-ivanrwcm25@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209015319.1395201-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209063504.335918-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust_binder: return ENOMEM if shrinker allocation fails
From: Alice Ryhl <aliceryhl@google.com>
To: "=?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?=" <ivanrwcm25@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	"=?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?=" <arve@android.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 10:53:19PM -0300, Iv=C3=A1n Ezequiel Rodriguez wrot=
e:
> Shrinker::register() turns a NULL shrinker_alloc() into
> Error::from_errno(ret). ret is still zero: __list_lru_init() already
> succeeded, and shrinker_alloc() does not write it. from_errno(0) is
> EINVAL.
>
> With flags 0, shrinker_alloc() fails only when the shrinker, its
> debugfs name, or nr_deferred cannot be allocated. Those are ENOMEM.
> Destroy the list_lru and return that.
>
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Iv=C3=A1n Ezequiel Rodriguez <ivanrwcm25@gmail.com>

Thanks for the patch, but this was already fixed by a previously submitted
and reviewed patch [1].

[1]: https://lore.kernel.org/r/20261128153529.143070-1-adhyanshverma2010@gm=
ail.com

Alice
