Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796225434;
	b=lzq/Ffd5bfY7O70Gc76qxN0xkne0ImzJFqtIklaBqXPpviXEESZFYcwLAxFnmBedjUcj
	 +GD98+PAQXQixV59fqTP9/rhTDDH4ZpP3DkrtLMiODkPnqfeV9OkAtRAknP/GYhLQ+SR3
	 hUKz8Mwcx6VNQ6YYeGgz1Cb2EU3490yfS530HIfismJvrQJwIiCtzw9Df7KHlrzwaZ0AC
	 rrbiXyo9yb1rJjpugR0LaOm8rOlc5BXB+3nbhiPI1tjx7Odi9ElvcsbdOn64K+/cTT2js
	 WsRKSPwY5Ys4ivjjok+KjvkeiV1UDfMAXEPmtQqsdlHblk1z1IyCe1ic/VVzn7wWJ8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uGVnCaLy+Fb/CJsvV2azuJ+CVWfp0zb33FewESSFLdY=;
	b=5mXAwh9eod8PQmOMcfZODpm51+E3YFr4hfYCgYc7qGk7YpHG9KgQ/RXSCZezDYkunhOG
	 MgxWAb72FVI7n2VO4cJQbWnMHCpoL5Q0XOaRVkB7xHBKbh7LQr5xsQ8ISyI3wDUAOv8kq
	 TBqbBL2w/HaMZlbSqsXHVJLX16LTYF7MH0xhAhFB949DVlGEbQycP7nmPC0Jas79640i3
	 2dK/i7H6cJBx6OZquKbnLV1rrFFFupGsYVpuIjsvdyofYwfn6cvZUmyegPs8FA5SFrdCD
	 s4GNr03HkfOqHx9bMtfGLt8XQny6uDfLDkRi3fpGmTwqywMT1vED/1E0spfwv2E4/zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGZomMWV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DF2606A33B
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 15:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8DF2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGZomMWV
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3adfb744fa6so10991331fa.2
        for <rust-for-linux@vger.kernel.org>; Wed, 02 Dec 2026 07:30:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796225432; cv=none;
        d=google.com; s=arc-20260327;
        b=SfjWQl5CDcsqvCpVGSXNGJyvPGNlj9bkEOQ8rsz7SYe/JBtuxD2FxzRHXwwWqlS9px
         X8bZ0aMf6SJlgp6fdiN+xtMeCZyPwHq5C490Lk3PTtUjgk6mDdDPjqDl1+DC3hE879UB
         pfEgFX44Kz1AnZd4vPafkB8EFJikz5KFMtg3hRWwBLHNSe83HfFHEIPwA7tKovYc7bNW
         xv1Ti8MRsnNM/nWDut0gtfqsevWhizn1SkqvoiEHd9AxLrX8c8G7JA4zRoRieNlHLZZe
         v28J6w1vtsNaR+mk+LjiU180ZzIUEp5z4AlhNeav9vVBGpv0Q9dqs3DyZewOjHUsM/ZX
         DzLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uGVnCaLy+Fb/CJsvV2azuJ+CVWfp0zb33FewESSFLdY=;
        fh=Y57eAKl8Cq78ywYFegWzWrl93wMPOg5WndI5m21PFN4=;
        b=an6oNUFecrYFdGctelDGrJKCZg62lvYuYnz0Vt3/m2nLX0Z2aXRhBtlaIScvlmyE0+
         vbgFGtvpvYVAOgWCDjpIJHUn012c0h1isDxTtkol80fttWIF3UEg/1ATwP6JuFB0j4zY
         fchnDXGb+SarW9J9l0Lqr8KMWxkqtoOj9Bng0X5uYSRpfP+xvETbMZ14XRAGH/jUJNH6
         +GZQHJt0yj46xdKtmX/ZhSXYi7PQ4pPkd1aC8R4d58/408MiMEM4IBbJsKjC+p0uXGvc
         OYEaEHfop6zV/5ZiMCUxFCbYJEmz7Ri5DavElhRkKPG0NFOf4P8T/dfuRpfF8AdNK+AW
         Vntw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225432; x=1796830232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uGVnCaLy+Fb/CJsvV2azuJ+CVWfp0zb33FewESSFLdY=;
        b=TGZomMWVY9jYZ2u7874j+waWAJERTlSMRMy0wchizEgmL6jvYl5aAY3zLrgZTTiPcH
         04+y4S76Ey3nuyRcMY8FYVV45q9HvCYmhV0Fv4XNkU3pTxTPulv4SQNSc3CPJVwUWdpB
         QgTZYpMkgUZzXtXgB4QPhM7BPTcntCyPcnmEFMw5Y/2sddt1rZiD1dfwzQSz7AfakyXW
         mh215PRBaEmPjNY3ah4dtBuSJFsEKn9UVv54g7H35OpZ/oeRMXVhckmTp3aAJfXlN4pI
         mi0evNCKgB1s3RY+QSyW2WjFDZPb5Jg2b7UdovYzjn6ZD7d1Ps0yvK2zDpz/7PpAUr+l
         SNMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225432; x=1796830232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGVnCaLy+Fb/CJsvV2azuJ+CVWfp0zb33FewESSFLdY=;
        b=yVGXZGFNd28nMvttQolfU3FKoKHaPlS5iAaOCgleFLvbt1LGRexRqdlsfZ9GS6g4PG
         bklX1PwMGr0M0cYPXVWClfaKzExZM47+94puZ3X5xL6A2iijw0Xqbt4Ow+pQxpXDI0uK
         PAM/QKoN6pLB5DsHjalO6HBHaJpeArUNbh3MamFtDdpbSEN3lgBDLGH/uK6plyYdKnlz
         cqX0aAnwroTfXbaWA7rPxBHfPdLRT+k+/At4QrIlzS4t5JfLCTP7YbElWzmbiKSCuJOf
         MBRQ0ZuvFMebY7Ekdf95MD5D2YxUCj4JEj59FfHUxkTvve4EPx3bQrwEUjIHDGrx7Pl+
         8lmQ==
X-Forwarded-Encrypted: i=1; AL+hErGO9j29MveNEc2FWwF5rdBUQs4MSE8Nm+ze+T/q/CIr9UDyRpWcJEH0opaaH1b72AcxbMzM6cXllAB/jRP0Yg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8am5oMWbp1G98loIZnek1xrHr5ZM8q4KA/76y3BQJqEslZFSNF
	G4TOtoAPnNMWqcoO2ED9Ay80jJlU6Y/qEbBIaZLsOJx/pV0WJprMUdXE7a3U8IHz1uYz/lM2qCu
	/FYxQy0YBO8wSR47470yRkLTTOdnlAOo=
X-Gm-Gg: AZFdTZf7CMRGGL2SlsvErzkbShmJvNflAk7b8Z0bMkyMSJOmcQia0CjKu+CfDtNpdck
	YvbRjAVWTprYgv1tYo0Q3TObYCH6D0Of/ibvIJpIu5lw1NlQv1W2/30unYcVEAz/OfatHrxFAbs
	Hgvp9GGim/uM02R/acU2RnLUXO2wAp7cqr2NebBYvaTs9XV5hy4C8VcEtuVZjUnlzUydjV1JOTB
	DClOR9MOn2UFk0gYFTwiVSAPB+llO+35eZxIomWR3TKHNXi2hBRBdhPCjxTl/F4vsPDHVmCfG21
	gZ2Tdw1FOGmU0zvqgJ/B5nf8yuVv8LGLxfaKSjSbfFlsS+cPKKvC5l6fF8KRdq/5SbY9dZWf3gx
	5G5ttQLAuhMUNOY6ASOaTQCZVYOvpz4cmKtTqt9qu884pX9lkwbBgjNz3pXCzprbVDJnWp2zgZT
	jMbFAxIHJDjqqO6qdxdmm65O0NxsoM79MEDUPBPz+Zbxzdq1gPGce4nUhU6GUEd3x8A/XFl+q/0
	ttH4qBtE1I/3nAGvU4hvEDx1BSNIm8iz5wqHRHZwuF4Jgiyy+hcXw8uMvB7LZjXLxL5bYHZ5w==
X-Received: by 2002:a05:6512:31c3:b0:5bf:e6a1:3115 with SMTP id
 2adb3069b0e04-5c1bc76a33fmr15713430e87.2.1796225431666; Wed, 02 Dec 2026
 07:30:31 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179610727734.137620.3884652165779521586@gmail.com>
 <87mrqps4a2.fsf@t14s.mail-host-address-is-not-set> <G2qApChiNk_CsKQCqgnmmAoSOAMIr8pSquzhVF8i7Vrc2sL5m3V2Rt6VwnSzQvwZfXyj4yvjOdHYKhh9e2WQiA==@protonmail.internalid>
 <20261202080306.898547-1-yusq77@gmail.com> <878q27sq87.fsf@t14s.mail-host-address-is-not-set>
In-Reply-To: <878q27sq87.fsf@t14s.mail-host-address-is-not-set>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 2 Dec 2026 16:30:19 +0100
X-Gm-Features: Aa3M54orCbfPVNFu8eYhhRtEn5M01J6aOAhy6JDtbmYnu9_7iO7zlblnTckADUg
Message-ID: <CANiq72n9phW+=oCoLa+y23xUhmy9WR2zYOKoOaKgXne4kBxM4w@mail.gmail.com>
Subject: Re: [PATCH] rust: time: keep Instant invariant when
 adding/subtracting Delta
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Franklin-Qi <yusq77@gmail.com>, Lyude Paul <lyude@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, FUJITA Tomonori <fujita.tomonori@gmail.com>, 
	Boqun Feng <boqun@kernel.org>, Danilo Krummrich <dakr@kernel.org>, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 3:37=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel.=
org> wrote:
>
> I think you can add test for the clamping. Probably not for the panic
> though.

We will have `should_panic` support soon, but yeah, we can test the
rest for now.

Cheers,
Miguel
