Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055329;
	b=w0Z5b0UPsFwdqIW9vXI2xn587FaPu3LkAuwea0nAPYedYY6nbsVpw1B+TV6ZWsW/Goup
	 vSbkFMtpbladUcXmO7i1PIlQZXegy9XLl84wOuqf7W/XnAWAuC/PfPxkYUJ6hQndtC1BR
	 pesWB5yKVCJZExjnC62RE9pRyuLsss3Sr9/SGWeejcbcFoX0KkMUwmzqcjhU84g2NK09v
	 vY3FcHZ9y0hYJBLIGbVo309znuwybo3W8Qbumig4n1fRqAkw0hBz0FCluNjKV7TBpw/Go
	 Sn3tUNfB7ofzsVTC5pEIvL8hRO94KsjnfQBifid/IwPWS99bDTtcImCs3p7VsvEZm8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TIRw81rkC8y/EhDC0t0Emfo9Ia4qlcAKi7vy6MKgvOQ=;
	b=iczZEKdgmhPWBxvwixrF6CZoErwRdk4uvRHIMKrXjRRBlpHWNabmL8Q+JmzORJgO6ypW
	 JDwCge1dcEu+ikUXw1PF5vtYwONOWXxDuaPl4NGbrLCR45tN/OK4yqtoipuqC0DBxt5Gv
	 eTjClBeJJVeQ2RUVZW1fewrPLX37RjNQ31BcE/vkz0oROY/WRNg2WY5suqXa8acABjUhT
	 o1sTke5nzPGjGnC8/8RKFb9WUSJQnj2l24VlurFLDnqGht4lZhdLEOm0R7YNvXE62n4GI
	 w4W6Y1n+im18CBtp80phAnQtdpUrFP4C8iQtSVH2ztExLxZqnbvQEJJlZwfcgHDtB+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xyK1nY/e";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DD7606A334
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 16:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54DD7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xyK1nY/e
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be4716d76fso1071094e87.2
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 08:15:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055327; cv=none;
        d=google.com; s=arc-20260327;
        b=S/J55OWB5+HomlztwBqmHABuis1v9/HoVQ5NMulrlYXS07mO1oRNceraWU7ekaRe4y
         62HcwsHpdZEjBLWQyDMImmYjDf5Ysz+4vcn1RVJFTQTuPzc5OuAsPxH3i83PKfEDHChS
         H9ocJxc5IUvnc8bCZ0EZ0rfkoFlafxoj26dee4pUo/gePjynvSgVt/4/mZI4qr/k0Klh
         b7CQ49yl8MX2DS3Km2tGl0oYM1d7QbHLkVblfA7Tx/jwtMfrN0JpZnlrIThSDMErPvuQ
         qRkbskNC4Dax34n0rqWIJ8h28EU95qj7S2s3VfEfvoARvT7GHKVDIIbMoYvZiG/iGb/1
         ECJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TIRw81rkC8y/EhDC0t0Emfo9Ia4qlcAKi7vy6MKgvOQ=;
        fh=L0AFUgcQkewxaGNOVaqxxueDkkcdW8EiqzcouXgFCzg=;
        b=HUE4Kgz8sVy8eGMr8KSI33mMplPBoK1X43bdml4HvhzcqxhC+uT0/w6/agCK3AR+YI
         J2Yw5G7Plgh7T+vceHbFwCSqZxgIwv7HBTSZTGZiv1HicJgnUbV54LeIPgd0O11YU2Oo
         RDuMEHCFs+Alvi2miGaZgJSUhUgQeTw0pESAQfghe/lTFx3Sx3lX45t25m2niaL+bxGM
         NsXYVdUxGvf9UIZNrlr108ZqHeMwNY6aP0AyJZHcraOmwfjIUy0lPRor0ltT1JXybvs7
         1/5Ecx1Dsd77aAe9ofm4XelS79yRqD0BgS0lMUmM2yRRk/jinKWqPkYukN0vocbKyKHK
         vNxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796055327; x=1796660127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TIRw81rkC8y/EhDC0t0Emfo9Ia4qlcAKi7vy6MKgvOQ=;
        b=xyK1nY/eMnmYyrddpSLUAXeJ/OBUvDXV+X6zkcKWSie/MK2oY4mTY9XVB4CKcE0N89
         /TEAvuj0fhzh+o/AJen77biWs+G7QdYxLjJ45emqqZP3qYlchraq5/MGa6LGg5AJkTBU
         +dTBLAq3+sTh5V6T6ncga0+JE6O+oDksu7uuHKco/dRNdJ0SjR/aBuysl1ob1CASM+mI
         L0lvftE1Xf4T1HFlYma17BBfrYssS3ac4ZtxKOx/361rdTOjk0OV4nOkQVtu1h77os7S
         a5iPMwWphoegP9JkRR4UcT5VR1Z7C1yZbnVLBxlxWlQuqAWWY+X1rykg18/ftD/TpY2v
         J2GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055327; x=1796660127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TIRw81rkC8y/EhDC0t0Emfo9Ia4qlcAKi7vy6MKgvOQ=;
        b=BgVNHMJ8wQq0EThJHD9ygWPI94eoJXYHUEfcVqRhb3x53SMG9ut2ChdCixZLJtHL6U
         rpnhKEmJZbPbLxAnXW0C/2s2fuej1UnadAHEjD/XBRt1N8VclxvQGCuqx7bSDErmmpLP
         agEw4qulv4gH+UAWyci/T+cbFAzifZz2SzkbcmKiDLrb4EjwXlqx4OvRleR3IX3vL7L9
         qZVb3Fd/CWJMmUS6/EvCUwr5cOV8jBdRr4ISHLaELYG/JbwAJqntzvg8/cE5ILvhlJSn
         3vl9a+d8MLnD6qvznr3zyjgqWC2d/SGBqEqsBc/3COFszxDFoWZy4lHygQjz4aH8Z0Ia
         NlDg==
X-Forwarded-Encrypted: i=1; AL+hErGOnQ08mHCspag+BZKGb/2g9CeZg7n2UXeURfdK/q1pQ+IvEHfUF1u5qPmIId+RerC1zH/L+cCXWSpmAwA7NQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8GD0F41Gz1Jeecz3ufLskwBQ8tkioMx3rg/CzRvhI9NP/cIP5L
	A2Y+Rc20q2HV8tsniSPNa1WZpAn1I43/6m+eCTerqaNSl4fRAZSq/RRMYv8T9LFG3SfQzIiC4fa
	MBHB5Ituv19CXNUyTRZepD/2XKpN/jPU=
X-Gm-Gg: AZFdTZdHi1t6VMfIn9BokWXz+hQhIjdCU1NVqbMer9eP0jjfOntMPF4ACh5xDVls/SS
	fF5IZzcI7pZ2qBdgcs07CGhfyCAVeKvkupsZS/4UJpYEzybStOMXJHLjyf5b++jGHXxlf7tI4kF
	cIk2hd3ivgqg+iVelLhEy8kWW8WEZ8HjMBSlVRJ4NrNcX+6IkR+G3tGPeqhWiTCwLUWqh5VZBr2
	sC+coVcD28XUBAzAy6q2fO/EwmkLx4cWOHn2hxx7U5XckdwKAwCq3DFSwIsfRVMrcWb0RXSbo1x
	c7uGIuIR2in4zqyAjDgC5VzNU1m9BuxtgkupOHCp5sH6qOW4Nvv4FC6uzToSBk6Q8/6fBobAaHL
	Lsh2UgePGvg1f+M8UcvWSxtwlQTkDl7GoYuHqjVQW7mTuJEA053Ojf1CzlXK5vuUIjr7F3uMbjc
	acHy6OulKd/pjPoxe1qL7FjHKRwzXupKQajCEPgEP4M0wXnR4p1cf9uCgta1xxSg/crZaZI0MUr
	QykaZYZTR1D9czgTSr98rrGOqn5UNl602wOPw6GV+DciBRj2MTMFx9Vo+SR2JugF6Wpm1q3
X-Received: by 2002:a05:6512:23a4:b0:5bf:df58:d669 with SMTP id
 2adb3069b0e04-5c1bc69bf2cmr12518237e87.1.1796055327239; Mon, 30 Nov 2026
 08:15:27 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-dev-prelude-v1-1-c93babe3c9d6@garyguo.net> <20261130110948.3390932-1-aliceryhl@google.com>
In-Reply-To: <20261130110948.3390932-1-aliceryhl@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 30 Nov 2026 17:15:15 +0100
X-Gm-Features: Aa3M54oGJ2mtZMKBLNXYJUWjGhEWBVlhgZ7Ef1bbPMCsnF6XbL_9jKKDxnQJVOs
Message-ID: <CANiq72=3i-YoUzKcrEwESVjKsso-++HOsyh6=UMD_Ed9wVHNng@mail.gmail.com>
Subject: Re: [PATCH] rust: prelude: remove `size_of` and friends
To: Alice Ryhl <aliceryhl@google.com>
Cc: Gary Guo <gary@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, Gary Guo <gary@garyguo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:10=E2=80=AFPM Alice Ryhl <aliceryhl@google.com> =
wrote:
>
>   warning: unused import: `prelude`
>     --> drivers/gpu/nova-core/num.rs:10:5
>      |
>   10 |     prelude::*, //
>      |     ^^^^^^^

This one is only on `drm-rust-next`, right? So we can clean it up on
conflict (or, actually, you could remove it already in that branch).

Cheers,
Miguel
