Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256423;
	b=DvHaPSaBpDb6Ff590IOkLYwTN/qyaaNBdPLPBV8tU8P/lL/2SjLIFRVV4ryAWZwC7C6H
	 Pty0VUkTRTTcaAbs4+Bb9arGdQ7l0rS/I/rZnUVxeYpGVg3AjsD31aNaQYJgv7ofyeezj
	 pylDwYRv+XLGTQX/Mh3E8OJuqSiaN83uyWopEDlI7BwfYHApw8g9MJWfLjh+3GRlZc9Yu
	 whKX6/XK1ijBTRDvuRJ7WWywZiNlCZnTOEepOCQqzFPpxTZrcvoIAplX0YCv3QvHphSUn
	 2WnI8d5xKDrVz+ONCc7U2lYLXv/6jV18hpgzlHluNofNxPAXG79ZeETmSn5MeNCll2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jWXEjI4m/QNdjctR3ZAzxgAjlbgx0EURl1tHD9ZSaWo=;
	b=NwFd513s+gEqvcmBr2CM54RBQI9IYvruWGLYJNTInPjNOpmUD3Y+ptgfHqEN1+z1dwha
	 tQ3BMUdcrIRQ5NI+M9fq6HoV9JJ8aDhMDK/VKEAkRHJKD+v/FAE+xgTnsEM+wtlNMztUN
	 5pyo3lwleoLcFAQExZv/vq6t95qunyi5GMust70sR76TPbaUgCj9IFEb5r+AAg4Bg4hYf
	 Vn3p3sHdyfsG0+nMaqBaOvQw6qaKqPZOQq8Y98AqgSuPFj7nc+flX4mZF75Z+hcDsUsIP
	 o7wu69kFvFOR5c6f5L5q7fcubdhtbhKkIjO04j/E4uKoi1EqPU75FFh6GOfvSptq8eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ripla2jX;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D90606A31D
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 13:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ripla2jX
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491846221ffso2353041f8f.3
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 05:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797256422; x=1797861222; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jWXEjI4m/QNdjctR3ZAzxgAjlbgx0EURl1tHD9ZSaWo=;
        b=Ripla2jXr7osNn/w/8qrRoMPH5YoHfDSyVmeenrNemjT1wM9YZ8gNmmIxMxW5bjOxs
         +QUpGiykU0gxZ2uxDaw0azu2mtKafaZpswA+Kf582cP88qMNdHbWu1OD/8qQ2ToGEUns
         A3PufmHlSUMGGabgI7xrILBkRr9DbD+UKu01mPVvyrL/Y8AqQgB3CXb9tATAtOQh8akA
         NOujTsrInth3BinZn4wbXe9hCh4vo2hPH4bxT1M9k3JMX72e42eZcboE8gFXfW/rlmuo
         YliBC14Ch44wBiLiCBVx+MlgkywhgAvo3ILAFDObIhSkUJT4H4XFI2ZYea4RwyMux0Ch
         a2ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256422; x=1797861222;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jWXEjI4m/QNdjctR3ZAzxgAjlbgx0EURl1tHD9ZSaWo=;
        b=Zhn/9SUx7sj4/SXKBhUdArJpaFYk4o1j9K2sG6kctc6TAUSIaQ8pXYVEAKeefr/72J
         MXoWxC2ZdLcvjRFC7TiZ8IDl2K2XtjE2ZVYg+JoTsJnGdqbK7QZEBYUjvcEVMro9Y9GC
         ZrhAzZeEsUQiUXmNsOK0zm0ThE7RvHwaXmw/Ug9okDE1alpQAnBrR62y1mqRDcRhVYxR
         CbNM8SwbP2p3c+wLSgUCHE+pZTS/zToVSGUfEljNVthcz5fRFo4vKHdJOukJZgRHNYI5
         6wJHZyq+T4D4TaFLy75NFsDCvLzNj7eIS4/CwZcrU2gm4dfyCusx/MnWYuoj6rlp2aF9
         WMew==
X-Forwarded-Encrypted: i=1; AL+hErFAyREIn+mRRY2eM46gOfAJGWkaBK8/B6WBL58d8UE73tvFJbLF+nU3r5rzuHwe+U7tKkjj0vTJH73KDnSDjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjwSgAiMWYzAukeLaX/6ZEXH0TklsvabEkd5LbgRLahRapi2oV
	5qxcBS7mWCl31RYZTv7sl1i9VU1Z4QC8fX0v15pQDJhU6QxrNothwy5VIJOfUsJReunFUw==
X-Gm-Gg: AZFdTZcY2NmtQkqIhOkYCdODu8EZU4dE6QrpGXQfZ9BoSNQi6lOEmJW2B+dJK8aMtvy
	BC0K+02rBuLF7z2cDHxD3hKPb5NCKyphOXOiZ6V67TrUrjgt+1Yj857SG0YNtuASxfkG2pAIzoP
	YHcCz04qrKHM7ZjD/d7NTML2ZoPHAIfGq5iu8FbxdezqHBUoWFgH8DIsMHDYApmbwn6KbamUcVi
	3CMmCRCS7fOlJjkNoB3YWobo2rvae7HzQQYc7Nd13ak4B3kkwj2ETxf0IySA8b8j93w3m04gn35
	N9bkoSb8etC/jU0xcENM5HrWRmpQJmpDTZNDFkT+RtOw/qBKF47X7jUUTcUTUCOE6fXoo+MrlmI
	68RLYDiZ0XH6h5aK7F759dTGuCvsjkmLi981vSWh/fSsCWrbpeM1aaUvwhfE/o+CDfN1+gE5ytJ
	pWTuE23Sg6k376ojKC5sZ9xKyx5XlhmZ6/e8ucDrFiXi0VXgzg5PD7zBivdTGPOxkLqBS2jOuKz
	VSTw3CG3QWRaJ3/ByCOICDGfdc1CHX/NYl3EXqsN8UAi1bXPHyIiBexTaAewIF7jaVi7nfPr04t
	BW/IM2Q55PkiImpeeO8Q17sdgU5BZqNZW72A36zgAX4Y5lbb
X-Received: by 2002:a05:6000:4b04:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e4e5b4776amr11568236f8f.27.1797256421691;
        Mon, 14 Dec 2026 05:53:41 -0800 (PST)
Received: from [169.254.83.107] ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm10229901f8f.37.2026.12.14.05.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:53:41 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>,
 Ritvik Gupta <ritvikfoss@gmail.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>
 =?utf-8?q?=2C?= Onur =?utf-8?q?=C3=96zkan?= <work@onurozkan.dev>,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 Viresh Kumar <vireshk@kernel.org>
Subject: Re: [PATCH] rust: cpu: use unsafe_precondition_assert!() in CpuId
Date: Mon, 14 Dec 2026 16:53:37 +0300
Message-ID: <179725641716.46408.14492651010178060718@gmail.com>
In-Reply-To:
 <CANiq72mFThdPxutM64Ga+=u7nkMKCQbCk732pR4m-yhJwrB83g@mail.gmail.com>
References: <20261213155501.1014-1-kerem300yt@gmail.com>
 <CANiq72mFThdPxutM64Ga+=u7nkMKCQbCk732pR4m-yhJwrB83g@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 09:59:11PM +0100, Miguel Ojeda wrote:
> On Sun, Dec 13, 2026 at 4:55 PM Kerem KIRMACI <kerem300yt@gmail.com> wrote:
> >
> >          // Ensure the `id` fits in an [`i32`] as it's also representable=
 that way.
> > -        debug_assert!(id <=3D i32::MAX as u32);
> > +        unsafe_precondition_assert!(id <=3D i32::MAX as u32);
>
> Thanks for the patch! This one I quote above isn't a precondition (it
> is a sanity check, really), so I wouldn't convert it.

Agreed, that makes sense -- `id <=3D i32::MAX as u32` is an internal
sanity check rather than a caller precondition, so it should remain
`debug_assert!()`.

> By the way, Ritvik (Cc'd) sent essentially the same change some months
> ago, waiting for feedback:
>
>   https://lore.kernel.org/rust-for-linux/20260518230125.476165-1-ritvikfoss=
@gmail.com/
>
> Ritvik: are you still planning to send a v3?

Sorry for missing Ritvik's earlier series -- I only checked the GitHub
issue before posting. I am happy to defer to Ritvik if he plans to
send a v3, or I can send a v2 keeping `debug_assert!()` there if not.

Thanks,
Kerem
