Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795965093;
	b=KzlfO2DwX3IPpKGX8dUGOTxx/G2x0BB9IxZz2y0RvbMELaYRt8mlFjbCG7Y7AgU4Ghqo
	 mAdMsBizfQzt/dqsPFBOpoUA7YdY+jhpZRw5bXvFUVnTnmFykg8pKmLryJzgQweoc79lr
	 Suenc+OCCpBPXPL+BbZ5zNrsEwaEJxwgahQ7CqZ5gnkl4pE0y2aGlye396bIu43VNQc4f
	 zNGKEUL00u0xTiwOH7eWizUQ6DiF6sQAkRax52np6t2YZfzqHI+Rh+sUAgm/llm0ZY8zD
	 nAorNFEXpN5S+lsNt6STKES5nqS11QOCTHjZzZF5LFnRz5VBAQ4MRpPAHxZYCTdQUUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WLlUloO9MYXENslLC20i197rzh5fTZmUtEH9AMH3wS4=;
	b=cNFz8wGTZEU3C8MJGmxRhmgy3pSmNHY8IHzAsuYgPtf52MDkM38/30KGWMSkBKaKM6o8
	 HWt/gz7DT35qraPKkFmxcavZYNhbjrsTF1xn8zERZBfUK0io3j7NkNP/gPF9hWR1xOvz7
	 pkZas/Pe3ojLt0df+8X0rY83dQtey07nJ+jRBsZC0pj/TzQCxLxUle9E5cDWQOu+Cin5L
	 bzi7WQPGeSfEv1miRf9LGWK2tzUBpIrUSUp6lcpmcWfDIcjIVt7epYYU4YXTyQ6RnVCav
	 bA2RSo3vHkgB2uKLymAPgbdkTgVNmBAA6rnL6Wvdth4xEzeXFZ73KKcxJys82oCqNjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgOeRpit;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E6B606A33E
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 15:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E6B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgOeRpit
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c0ea47f5b8so993670e87.3
        for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 07:11:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795965091; cv=none;
        d=google.com; s=arc-20260327;
        b=dbTDzS4kELoYvfEDNVybmjPcBz/jRYj6/PNGKFsDCN9SvZUACHRGVA2lsMx8f2ajU0
         fzHlXg3jIrvGfHRzjCrJjrh1kl5YSZkqg3N1udwN1QXdyPWLPzR21OD1x1DzZqZ+IedX
         oBa2XhRXPk1K6yu4zWL5ME7IYsP3DMimIQlZVLA+P0NmdQkYmUeMjOYA5VzH7T2uhwFe
         /8SJ2w3FhVHnjLw5fdVi/RgPd1+PRr3grZP9eCtttIia22e1q+pDAQ9PJTR9FBzU43+6
         J6NhpZOpze6UpHod6BfKr0q/eLGv33STkLINOtZgb58bi5yPoqBwD1Ej6z3wl9HDT/OG
         N9kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WLlUloO9MYXENslLC20i197rzh5fTZmUtEH9AMH3wS4=;
        fh=6gGz0TVZ+dQ7k7hfNhCicpqkWNjOdjYoLpP4UCcMxEM=;
        b=MzQvhp9WE/q3qrxh1UOsmAhTRYKd8ZC0j9+vqGq4tZrWcqlETNSJ3GxA7GuqId9JF7
         JnRCqo5rU6ORK3iKBZjA4OZWbh1sdjetUxWdbAyrWJMGBRoDJ4Y5CxkDwjDHl59B9f7e
         SOb9prA0QMIl30PSmWwGGzf38xy6IGlGXWrbJsF7VIdNtRAraQot2uLJNNWTlZPBVMRa
         4PzSOERnnOE7PC1KwcXfxRXItqhaLgZbuKSnzyH0+/O19vn6wQ2IF4mC3rTMCexvOHcE
         pfEzx6Ms+pNgMqgbOUOtReS2/T8F2J9VTDIbAMfeeCapTPRI4pRHuMRUsuOfL9YP6p/z
         UjzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795965091; x=1796569891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WLlUloO9MYXENslLC20i197rzh5fTZmUtEH9AMH3wS4=;
        b=KgOeRpitlDqBKMKpL5v1+5nFbKQEO8Sl8umeVZciTCbuV3Ry5SeSalHOp1CKtqR2pJ
         EwjhwA4giQweo/hV8sTclGL6FP/7f8PwXjNEuVZQqeWDLDhtY3sF1sLsDFvvsR7JTiQY
         nbn8GASHkY4YwG4Z0/uC7UUlhJl/yICXs8tQDsCoMijbE7UC55+riPNZUMj64oKJnsE2
         uGS0IUluXRgSVPo2a9glc3/ae4+IPHwRoZ9grwmClavA3fsHG+Jb1Vce//54GEMkcKru
         FdwUu+HC/0ERHPESkcSN9pnRjU55XYPE3RetsizbKvGrr4APq8NutYLhQvYMIyKG8916
         YOWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795965091; x=1796569891;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLlUloO9MYXENslLC20i197rzh5fTZmUtEH9AMH3wS4=;
        b=osG3F1fKVq/2otyAOAgd/MXbpdvo//XTgWUHrXUE53aavMPyO/95KxGQAx2OOVKBqB
         wkVE+6FfCLn786ocbyheYkDYUsHsyVrfESwJokQYTMdDvtMZXeXtXLOV42qRPCKq6KOg
         lqZ0gQZF/sI/jEWgRQhSxs5NMIjcRv62XRGZ8ORFjSGntSBB8hDwQ+bB7R+YublsIicI
         Tm0mP17l9XGPO/6w3arzll6FwbErVm8gsvm5Es4HYlOBQCEmR9fkyVG0QQ5GUNq3BzHH
         uXyYeBo+NoLRAOG/QCV7k1g6hK0TnzhZCQ9ndWVn2Wtc/YXJFhvAg+0wB8F0VL3sEpyP
         2aYg==
X-Forwarded-Encrypted: i=1; AL+hErHAC5zC1+HKX/uRVbLEkVbxKO7lS9MX7qKqserFOJbju44TyxZ6seWFZZ9HuCC2+PRksjchZkipBpOakjKisQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/U52PKZ7XUCqa29j40E/kp8kYWE7Jp8ZB2eEDRHuN0or2c7kpw
	DFYIBKa2mOlIXnRfcz+T/Zqmpv/Ke113igSfW8MsUBroVBdVpejZVf5Qd9Lh+guP/oXMx6KdmCB
	kKZO4P9Bf+BXx3RT7Hb0wYG7oQsHN8mE=
X-Gm-Gg: AZFdTZepgzHYiQ3SAYrkkV3AT3s1u6CfSZ9NmzbxCCP+uMtmmx8PwXtPUACAV3vOehe
	E6M/iK4tCQ49fzbWBwRihLTg3q1vEC6VpO1RmXIRkb64LhkAQKTpLdGfWDWo3BrcGFH8piKhTvK
	x227HIYLM/DZPy3z7qqrjYulRFiQXtu93JfpOFo/mSFlzRuJHe1WT/swXe2KFu5S1kZOEodv/YH
	qVC7F735U529mesd+jdBCWYPfoeQpUdDczo0QwvGqSacHgSKAlYUmJSBurRGS52kii6ZszEfXcw
	Pv0JtHf9Oyi6rqfdhV/Zbx0Rb0QBIb/fdoYm2169RoUEPkztEV9pvGZYXLb0lHkKnX35/QRFHnL
	pVgPJBG8nsejUfoUT3PtdzrV9EBvA0t1yOlMD+J/Hr9FopkByXo/i4rDPDJlGajZ5rix/+J4tQn
	0GSibV3icvU3WgS9EgnrVnBam7+9PDC+DB0aTvb1OjVrNEu2e9bvCKxlO4/PhJ2VaEdfPG6RKeM
	KQSaXWL+LpT+37qfiO1ePWkoUN0SZ/lF1hxycV41gp0j9F9Al/4GGd/q1rUjlJlKJd4gQ3nEg==
X-Received: by 2002:a05:6512:304a:b0:5c1:57b9:90d3 with SMTP id
 2adb3069b0e04-5c1bc6d29ffmr10137362e87.1.1795965091312; Sun, 29 Nov 2026
 07:11:31 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117233901.2212899-1-cmllamas@google.com>
In-Reply-To: <20261117233901.2212899-1-cmllamas@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sun, 29 Nov 2026 16:11:18 +0100
X-Gm-Features: Aa3M54oV263Ppwb9hrUGJpz3fB5L4T4tffDAETs3bKBVm9wh1ZEtcDNCS5D4ghc
Message-ID: <CANiq72mrxLgz=7uARZOW6VApf3tKcYohkC=ZyWkVhG1caG0AGw@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add rust-for-linux list to binder
To: Carlos Llamas <cmllamas@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <christian@brauner.io>
Cc: Miguel Ojeda <ojeda@kernel.org>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 12:39=E2=80=AFAM Carlos Llamas <cmllamas@google.com=
> wrote:
>
> Now that the legacy C binder driver has been dropped in commit
> fd2bc059ed46 ("binder: rm -f binder.c"), drivers/android/ consists
> of only the rust binder so add rust-for-linux@vger.kernel.org to the
> ANDROID DRIVERS entry.
>
> Signed-off-by: Carlos Llamas <cmllamas@google.com>

Sounds good, thanks!

This is under the Binder's entry, but it was addressed to me and you
are both maintainers there, so it should be OK -- I will pick it up
unless Greg does.

Cheers,
Miguel
