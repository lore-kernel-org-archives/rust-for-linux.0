Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993069;
	b=cGMIjS7ayZ+JQliDysTf+8Nar/muWYkrZ7Nwg1/xop4RbIoGIWSEiXv5udlj3yX/mSMy
	 0XnmjGNiGs2O7RDHkmcGFdhCrQAoCPt+EwdPfxFzSp+WD3eo3VhUeHTAd+BiyLWMHRg37
	 p5D5MJeMKAkPIURx46ZBziqWsO0+J2ENQ51QybsFeEalq28V4uWA1MyZYK6GlcoDQLM3s
	 oDYSVNM3xg5sPibhZK/A9ABMfVmYqDHZcaMQA9R+ptRjiO7IhctKiRMI2sd0thI8rBQSY
	 9AjJkB5T/6t5hCTBVkokrgkzt2DOhs9nOaYrlBOjzrGZCsNbiLshyVfWq3SXiBHyniA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PWmNb0yCZG/KHoj5iXpTZI29oK5MmvE89WkJ4wYyoN0=;
	b=GyriBkD1eY0BEvgdSZYo/rXSdK5efzyaxaKuOuFlKZEvkf2fZ0lAeuOxOrqrnP0msXTV
	 7EvvmMeMM5YLcI2k1TXXZ0/Bbt45gUZPPhoJyLL53PVmUDzPQVVq79efiPqQ7BLSBNxf+
	 yEZqfsy5iwebsz5V4ZUibrnUU6E8sKKd3RnF2BPhIIVbrQg9Zwglglh3pFnjTN4HeSfkv
	 5albejR55kkGAJilM4bt2gYu/ijkJavMMYdhDGOBmNwCoDnyXy47H12d37+MJXxqHETAB
	 eEXpdfU1H65lfGWStyG5mt9ML9VnbWjCXsiBBCtPaZJcjUxKO26nj9qZi0e20geKypw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4cMtfMx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D18E606A687
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 12:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D18E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4cMtfMx
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c50f9f5082so4634e87.0
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 04:44:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993067; cv=none;
        d=google.com; s=arc-20260327;
        b=idThUAShs4ULkYNjvixxRQG4uhujj/+JibKH8r6MVAqm1fGJYr8jnmTWxDUQJ3qHbV
         ny8dyn5GWuryOXL5ajD8QOqY8y+rYpa9jSOniljNnTMk5j/3VBXGLwI7KqZC6dqk+cTL
         FqufCyRP3cJjZbn/bwU/QTHZ03N5DOcB6AS4t9XLHDnpG2qIocWHOfuXRlGyYdr+D9nH
         aMBXrri4xIkSZrBEWk3rg4H48lT154ydZVsLFJh3b91m6zeWmEuTJ33c53zTpi86GSSw
         9VEj75T+4ITIMZiV+rGylosU7JgfeJQ/BINJpiPbkRf+5FJi2eg2q0Ks1ocFmVCIY6bT
         6ppg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PWmNb0yCZG/KHoj5iXpTZI29oK5MmvE89WkJ4wYyoN0=;
        fh=ghkNAzagLlRnsNp42+YMjcLQAV7lL6RQBAec+zpFLDQ=;
        b=V3Ey7TeCgKluALX7B0qZ3TPE+7qCPFzhCUE/KWB85tuQh1Gu4XGseZ8z9QbkKZSZmT
         8j5DARP7LN1eWvgrDNCi+TW7m2giUdqpRr48jnjBszwXFYtfFLHG527GEfXuQdQaOlV3
         RZsNd7QkzNvpEFvdA1tZD2v57BvFi2j0qgoxhiNqmbGJFodDr3TWUPwlyjLoz5+g6Nrn
         Wow45KcVURyutBd5j4TAWJgW/ZqJpgGYvi38N5D9Svu8Qd56rpVhi4t617mcF7Jf5osd
         lnzE9IE1YK6k53exMi6+fG1OQ/EN4vwuIEIFovJ+VC81m7Pwj77VLWwEpNxVKkofsN6E
         EB6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993067; x=1797597867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PWmNb0yCZG/KHoj5iXpTZI29oK5MmvE89WkJ4wYyoN0=;
        b=m4cMtfMx6sHpU6bqFx6g7IC2pMYM4it2TxVtwZglFLMW8DUr1U6WhtiCBXFxEisuDg
         BJMDw+c9DZntWt10AqfVnifbNIgxvS07zEzOunlaSyeA4CamNgI5tCZ8GHffFb1oVg5u
         c9ZTyxNytbqBZed8gPptKEJAY4hTLOaF7MBrxjpB7IfokOb7f8v6VhRX2Rkz8BVihJm7
         Q/TUijylXkTqNCZT2+QC/JaPcRGND5cmMBl6+F6IJjH7f7EO4+9bljVpORAXBzG5NnuH
         UzKbATWKnJM9ctdQog5i0yR877NSrxRCBMekyWb0YlpftVWkFWcTozQQe0Fvxrk2mHRW
         l8ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993067; x=1797597867;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PWmNb0yCZG/KHoj5iXpTZI29oK5MmvE89WkJ4wYyoN0=;
        b=f47XtzjzYcvmgS9BB/AUXkysgoM9WT6Oa5p4kOZja5Af5xbqP3BHtKOdHb2vXDH1UT
         OTFgzqjcDV0un/p+9qmHBTZ+7KM/+blnzbUsJxQWgc9nIvs0vZW7iN26FVP+LQVhKbSh
         6Y70XRAiLfsxtIo0MTMoIlIk9/Ixvqdyf/nNNPqjWV0Z9ZMjPSwprVbrefEYdbxjSYI3
         cSgALLwwl809HOpvPazLJa/eXsvuPTbIqoD33MMl2I8qD418pJU4XhO1wZlDMHi95Uzy
         XZRHAkyGcwbGO5E/024aUdOiStf/70HOwbXG+SpNgzkSlG9Jg6sIfqW0bGFBGoJ5RMpX
         8Ifw==
X-Forwarded-Encrypted: i=1; AL+hErHb6djugv9/ZhqZRzJ97x6P7dzqu0ciQjEcoJ4TvFlz2zmwT1zEH0zLc/Pir44F3YNSsrEoiSG3tLYZb/6obQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6qKF6pys0rENyykqrxkh31KgJmW7JzDrcmaRiFQF9/yMcCK50
	Sa11HD6LuXVLUEy52whqQcl8i9B43YVz/g6i+L9ctrxLMw+P2KyQNLxa1VqzD9ifNp57ejeImSX
	P4w6/VAgRQisVb3gm8WeWKuaH8tu+k6o=
X-Gm-Gg: AZFdTZerqP4/88qqwJMOqFSEMNvs/msT2GeTp+sAt8LK717Pcu/nZPOqz7liLN/Z+N9
	IKpskdc7kgZo+2vBwxlaW43YXmxFpLZ5RBqSxvH7lVeG9LWHNhLrU847Rk5ZFHFE94vVTdFB408
	HuMCGZMn8/Y0xhKI5cH0Qq8BodY9BGHRZQUKQDxXpVYxqsvUm6zzAyKJ/Bi96iFv4M7puuu+9tm
	B7fL0Hj9j0U/y4o0L8FdaMmbEKnAJY4RNcqv/DPOcyGRMxj88C2/PsCxXtLcgSDjRA/ij1N8+6w
	TfOogyZRjwhDxK42SkLdrD4YB40CVpj+ETOH05E7np7LtoMtuWMX9R2bJZOsI4+gh9RUO5ZpeIm
	etPGefP559faf73xxrnLfKef7YfHwG72eWpxTwXlQ1KOttaAigHgUDTscovnwaAxqYFnrMeqelp
	U5CbrgVfTG1KAdwkTvRkJ6D16tlPrYPlCzFq81CBiEQRhTlM/W3wtwju5hrzUA47L1dMWDX+zRV
	MiL9z9DnKrruNesQRnhsQlW/IdOfTGYdXV15vUrpUjY5mKsNJuhfuf3K9IUWQKIdY80rBij
X-Received: by 2002:ac2:4e09:0:b0:5c1:4e17:1ed6 with SMTP id
 2adb3069b0e04-5c505556cc5mr763338e87.6.1796993066409; Fri, 11 Dec 2026
 04:44:26 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261025114304.16730-1-sagartaunk@proton.me>
In-Reply-To: <20261025114304.16730-1-sagartaunk@proton.me>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 13:44:15 +0100
X-Gm-Features: Aa3M54pCwYsHcBJF8STmkYZ5n0AT_r4KdRmYRu2wQaaVOgBqMJU9RAeCCBQ91wE
Message-ID: <CANiq72=oPe_S+Z1Lab+fqkzXn2J6LnzNu5UteSg3mOEXJ9uYNA@mail.gmail.com>
Subject: Re: [PATCH v3] rust: workqueue: fix SAFETY comment incorrectly
 referencing `Arc`
To: Sagar Taunk <sagartaunk@proton.me>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Martin Rodriguez Reboredo <yakoyoku@gmail.com>, Tejun Heo <tj@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Oct 25, 2026 at 12:43=E2=80=AFPM Sagar Taunk <sagartaunk@proton.me>=
 wrote:
>
> The `WorkItemPointer` implementation for `Pin<KBox<T>>` incorrectly
> references `Arc::into_raw` when `KBox::into_raw` has been used.
>
> Fixes: 47f0dbe8fdc2 ("rust: workqueue: implement `WorkItemPointer` for po=
inter types")
> Reported-by: Onur =C3=96zkan <work@onurozkan.dev>
> Closes: https://github.com/Rust-for-Linux/linux/issues/1233
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Reviewed-by: Onur =C3=96zkan <work@onurozkan.dev>
> Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Sagar Taunk <sagartaunk@proton.me>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
