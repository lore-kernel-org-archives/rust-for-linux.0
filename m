Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143428;
	b=l+8sSIj60I/hacvgj7lSLDzv4ltQmeSgEtOlQFUkJhnw9Wa0vXDAzId5F9Hl/gz6aR2j
	 9ZeLZbiy9TnUt7cUothyWOyzmW7rhFfWJxiBv2zJOP6DCMwgcBVSkhqkar5gL6fBgZ6t1
	 B5Tv97fxst5i6McHorI18kA7DwZhS92smuqzVlXpAXBpKgdS3wel1mi78OEAXeGt6GPIT
	 O0NUL5YtOcJPuF/6PAYxcqpdGvYz5RE2hSU3L9Fecr1mSi4yD7G492ftT5ZpIimBwCz/C
	 JEiay7XO+R5TS1sPXxhjJkuSo8SDrNnA2BXe2X2dK2+RK0HwMQ0Df/aCUf8wWKHyGkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hyRGjo61IQ1tKfu/JIqx+MEKXNNMBLnE8jWHot03MuY=;
	b=BIBtGLXKRLvUWk8eU9IHy5Ij/Oab75SoDI2i6H8dDG6ZdEfCL0LovuS5QJmRoPN4g9VI
	 iTuuBU7C+uuNF2ACVp/OCBnZwGpUcuOln4uSHP8auuzSspm9kZNUEW9Td8CsVZw38mQHH
	 ZLNseYW1YWXrngkSqepdu9n89oSSHb27KGKPYYYxKFZYBfEL1vBXVPzLq2/JCejr750fp
	 wUYWeXNe9dTfXalSxvM52ThohGKRb3HgfvgYRbpYZRGS7yNT3KnU/HpS16THdhobV9GhP
	 bZ4FkJPU19SMtE0045acAvdubOjA8NW0i4Pj7x0cdLRVzWrtQYEANES2h6/EUrjWlEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEiI5ra2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9F3606A327
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 16:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A9F3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEiI5ra2
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ab1e5a01a1so8923051fa.2
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 08:43:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143426; cv=none;
        d=google.com; s=arc-20260327;
        b=Oo+1n0ue7sRUbVBL184Hxm0TlmFxNSdkTGcvllzhvmT9Rh06wQiLN3Psr4GcNwqNwX
         ErzZ04ZujSj9t3ToKgNcQXTfP1VnqWzqba27NGP8ft1F4y0AjyCphSpfV6omqWx9xLA1
         T4Qs9k7rHf+NVEBSrKh+yKK1ayrm2vFU8Y6hl7qGRGgL+1b12QObNk7tPRpCw7t7cqUr
         v8pTzCGuDXj9AbAhq8ISQKovtUhGPNvLlzCoteBNhf+m6+Ft6DxNLhxQQPLhUaQJkuZO
         AF+KqOAI+tDG9PiypJlhtB46CM2aPvMdu3fat+wEPKO1/1S8azeIMLcOUoDBgtbLfYBn
         yI+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hyRGjo61IQ1tKfu/JIqx+MEKXNNMBLnE8jWHot03MuY=;
        fh=7pEZ0Up78cjv4Z4Xrhsx4i4/Bp2H7JUJDCtaOfjgxZ4=;
        b=bdGjm+kN/93YMbQeKjDudmLR1GzBBJ3tiiny7JV9gvriWyaOopN/lQ1UhiKbgoCUvo
         ti05D7lpn94gilezL4VxZW7ZVFnjF8XivsZDrBXlsmpi+h+ePlaZNLZz/J5HzfrlYXOD
         HMnPR0E5b4Ps+EpKrE0yisde94TwbQidq/xafeEmO2zg10g++6HfWHADbpoimteDL3W/
         HzDEa6Dhbh1dEWDvSq3vT4cVNX9c2lAZS7hSOuGqFfioFHCDdU2zh0RpV6pwsqvUU3WS
         huvWmWcBdc9GTObySTgMPMNbt2N2I551EFEnHww6R1FX7Hll/t/rXb9pMnfAsPKb3/0E
         +oBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143426; x=1796748226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hyRGjo61IQ1tKfu/JIqx+MEKXNNMBLnE8jWHot03MuY=;
        b=CEiI5ra2g97HyktFi/UsAHAiQps9oD3l3j7kvb6sA11AY32lsiAnvFxUaCr+A0igY9
         g60WY53vL957iPf7BuKMTchF9EzC6HF9JetdiDkOSGK930QWhVQ3MQEKIbK1vzSNvEor
         FgLXBrwblCf7TYrKqklPhXzYBEVDU0IClGqnzm3keEB7fsIzXbQl0vJ5s76vxdl6N669
         /bYM0abCFiUkvI2pGtNznNljMybG1N+Ae/iJWtmZftLLz2q9NixBlwBzy/nEhTHkCA+k
         AF5f3QauVAFPMD9mZ10w0HVpue8jReR0K7TxIQeZIOt7eKhGN0RDTBrXAzl1RsVeFjvl
         9qfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143426; x=1796748226;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hyRGjo61IQ1tKfu/JIqx+MEKXNNMBLnE8jWHot03MuY=;
        b=2c4J0MjyuJN8Xb/F05gnpNpoDnk3DCwpKRNxrO52ydab6oVcqsllI9ELWXo4jJFKLy
         1+CPOFrtpOTlW/tmcPgtYpRl9HYksH/am71pB9m2iEKFIFgjzChLLW0kj/T/PWRHGepu
         1KXszCGhk3JHPDMt+Ms7R+hQZrXn8ZssY6lJfAP4NzTS1BpNQEB0lQdEeu6LT03HFNIR
         uBP/j9577VvxqLK3wdpKDlEHRpnVk/MMcywf9aLYRCx31FEFp3tGgIYJ2RW2UynTjkTA
         Okcenc1xhefQmmTKOsnITSzcjWIoBpqPP8zanOYSNRnP1yzad33fTH6h+2hTzH/txBSD
         aSXw==
X-Forwarded-Encrypted: i=1; AL+hErH4OCW3osNCxHTZFRlRDAoT8cusirq28oaqFK9EmG2E7Bvth5Q/bsEuRndcRV3OmbHuxjvl9PBMIRFWTIKktw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+BYMDhfPClqduanGzyavm5sMq8I/zQAl/M/v4cf6jnFHbObpF7
	/qPL/uGrDbToa86xkpYHVHF+wYnlVOFLSAZCAHNwQPwKuTKKPBJ+56/2OMeBw4Be7ESF+w4/uq2
	QEa+09UTyAHOj0C+qXrUPPbcJZuIqxxw=
X-Gm-Gg: AZFdTZcU58ixjbK+mPVrUws1WzQ22nxN/uqWTtkePYKQJXigbASP482p6ZkrA6y+jLM
	fLsxyrJ82NRyWS6MUKFRdV1bKlC+p9XwrLJWpthyXaIjbFdnR1KV9u2O88lhjrRekT8Gl2RS0vA
	kZrgb4QfOO+DPbq4rW4IIMhpva1AQredfDqRI+Wihgdvv4RDw7EAcUg0590ozlYTYi5i+Mq3Gmp
	Q8SiV6OfklU0cMwYWXKI8Yqml8bbvV2p0XnBy3Id6jbWClvrU0+gK/20buaCvK8wvBIdxC3nBaL
	bj1HO132bn333OdxOeI6LVc65TEbo/MMld9PG3Xakroq9zzq5PPWBxJzEJv//UeZym7iBoPbRFm
	SqcM2zkx7o0zYDUZmdOcQHQbrSm/mkvZdPaNw9WU3U65mT+7RJpGhBjqiKT89oQvqpDJdVEYkn5
	6PRGEldU41OPV/DB4vCYmnKGkQVxwF1jbCl5zS3rRgaZ12pm/XMizyhA0A6LhkdKHJD3y1iQHAx
	6zd9NCjIv+Ttw6h5uvveDkLFEYh9zhYSngt25CwphUndz7ZuK15zlt/aIUbnNZJW3tGHEvP
X-Received: by 2002:a05:6512:6313:b0:5c1:ac32:9904 with SMTP id
 2adb3069b0e04-5c1bc80e619mr12073298e87.3.1796143426121; Tue, 01 Dec 2026
 08:43:46 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-formatter-lifetime-v2-0-e216d86ffb57@gmail.com>
In-Reply-To: <20261117-formatter-lifetime-v2-0-e216d86ffb57@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:43:34 +0100
X-Gm-Features: Aa3M54oWmQYdxUN8rcwJzl8mDoV8qQ-WQq4DChS4wHujPdIMWgxkT_K8SjP1-5E
Message-ID: <CANiq72mDkBkPAabVt3pO4vgzC7gemAva-ptxFSaqDXUFFyHfdA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] rust: str: tie Formatter to its backing buffer
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Georgios Androutsopoulos <georgeandrout13@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 6:57=E2=80=AFPM Peder Bergan via B4 Relay
<devnull+peder.bergan.gmail.com@kernel.org> wrote:
>
>       rust: str: add an example for Formatter::new

And now applied (just the second one) to `rust-next` instead -- thanks ever=
yone!

Cheers,
Miguel
