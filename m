Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796042038;
	b=M0NX9urY7f6tnD9uAm/GrB0gtQDnYEEMhwzItojPFZ4RKpaTNYAn756MLLTT5JMqSI5O
	 H0NzijNQya55GlBAD9KzVymgpr5mr1R3SzvILcS0nc4cn6ZhI00TRh+x1Ev+pXSgLIW2v
	 7D2oxSCXQY/TTicTI0SciDPuUNamVPzIAs3hZDAbmk5Pti3g0m3a7YqV9zgBb07407huz
	 kMrYJMme/l60KjvsMO8JD94J6iq3g4mKvkfBqtALMXc8x8O5b2qoa4bwIfuie/LyUharp
	 VxOW0QNHysxpgeM7ST7tijmXIbtipPV56fXHuU+5e779RUMHOaMdtYCyrpveMTl7+DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
	b=T1w2loFx3t6FoYIZH2e0s1mZn8oYvmJqXGBC/W7o4rN5ozLciO2/QQeyH6qtJPMCXYVZ
	 PlvwsurZsfe+4wB/h5RJkxVTXBQaxVpJlGG2MpCgpjHoAXyodIQ73nppA1Ja9UCjoQsew
	 SVkX5zloJ3XWABLtLckN7AR4Z4i6JcA6CzKfJjW0AnntJso1vWRoMgQt4FUMB0xa+JVG8
	 ejpwmCx64Gtqduq0AYtC8F6MH5JgT3xChwpHzbVhHjtWi/n8Wx4X/wWQY5WBAVN14bO7I
	 catnrhbPc7c10QbBZauocMJQVhxdnSYPPVnwTQB1TF6mrCorSkDN74tcDkE5yHpYmaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FnpcgiM4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3614B606A327
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 12:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3614B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FnpcgiM4
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so98615685e9.2
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 04:33:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796042036; cv=none;
        d=google.com; s=arc-20260327;
        b=ESOsxV11hdLlTN1KzlpQ5RSLNd+DOZF0J1Tn8McwXMxy9XyavzowignvSv7JG7qwkK
         WRWdXrNT594KZBo7lJjd2ajiK5nqyyvZUUVNxsV7XAGMYg21zc7QhUGLrgmXKkR1pjm4
         e26GgiS9iHQgqmCoyHpFmd79eGddu6cpoMJaXG9XMDqMLN1Y0Bv7kPRgiQuaxxgdilgd
         ePGboiNBHaDOMBJrzhvQ1jBKSr0QARMaT0xMlOXhCFNKiO3lrbNApLId0SJIBtZysaG2
         oCA3O0KoSIGrrkD6O3GEHub1v109x85nIUlkfJlmqAlt1tEVC5rygCdxJ1lTh6CAGugw
         FIdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
        fh=JznppzoLlzq65TXsMfoncPYyPfWcNfHhZSzUGkfN5ts=;
        b=rIkb0O2yRDOIMLyo31bBM2ccm5LVLxx1Vye2pnia5m1RMWdPdauCTxATdnNpeeIzbx
         a0HRy1S8SRF6gUex5m6a//UhMxgzl+T7xh8mcHy9GbecUoVAayow5llNBbSa4Hrbs7QF
         q7sKLgZal3YVnqihjuJDp9Pzz6C6/dgLOjY66Cg+Iq7nrvlHtjV2SNy+NzUpwzs+WXNg
         g5bF8aUshbD2Q1P5u7Fa1QnWlLmxlVfcZKQa4FDRxZDB2eeI2qexHl1ARZW0toees/XL
         g20rvahrifLjVCt7S3R77mNMU8wLSPtqIJOfaxtrSfhtG6ftoSux+TY9/x6t7D8X4oZG
         49PQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796042036; x=1796646836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
        b=FnpcgiM4Q2GquGdHC2JuNs88CQG4OSIt56JC69DPdNixo2sfMEYPebwlDnoaYchOuA
         71EyQH3CtOVs3gX7944ZwtSTaYd0/FXCzNKyIkXqmNXFZIPWD/pdqcl0o1f6ZHAsDzJ5
         67JSJt8ipPkUr6u8cGZyZxHDm+++Gn801ZnNBaaN4zjBxmCmf3Ot3zmHytjS3AytJtkJ
         URQP4s70e/D5j0dHG+v3L8iRYkihJho1va7cBoN/FnOJRs7WWI6Kwdxw3R/4d55X9lAj
         NBZQsYAZ1RYdJ/mqc5ZPgkt8XFYdoUcLuQNiUQ3vQJOoydQxah8Ns2Dd9DzxeFNsEStC
         A4YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042036; x=1796646836;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
        b=2PVMWeu09fYS+84ATrmyLaDHBUqZ1wd2O9+F8LzCo3mYFJkW9ObplhXYax+AE8TizB
         t4luQagEwLI5yh8VLeAKtwxH1xvihv5wbXylcQpC/KPs+qViXI+fVWPHD/1eYdx7Oae9
         rLV6xJTJaPoziZWFVcgAQ0DYTMbduQty1kPzub4eOoAFah1s0fX4+sGPGJBjXnjEkZ9f
         2f780EOXrVxE+yNSWU0cDZWMK7wnJNVKk9QdDFO0HhvcZj661kaPuetfj4L+O9Fv7VVR
         5nqV2jeh+WiWb4kKszNpXHtYuFwAXT9x5b82Pvigg2ErKeYyOykgsra98HOpblV0rH5h
         5xbA==
X-Forwarded-Encrypted: i=1; AL+hErECAOKWlCIslBiTjdQoiMLGhQpmgCxVkJD8YBouO45F3PqYRy1C1BGrz9mHKthJuF5ZNGH69bx3U+FyQJs+ww==@vger.kernel.org
X-Gm-Message-State: APuU4Z/VB33Jizn1s5P4qu/JKuaK8oSrmLo1HsJfVcblOwQMiaUdrlEx
	+OwKWgsTjzWKrGGiOzqM2PQtM4G/iamzeInkceDAVnHLVwbKMMT/yyVlFR/tmW0gs/0s9U/HjRT
	Sjv8fc7rA9JN+O09K+61i61kPIc3AoLrLYW7TDkNg
X-Gm-Gg: AZFdTZf+b5dp62XoZ91x8YmJSJ5cMVHOcPJx+eHYWot6rTHJbl7pkbXiZbepKuHFU+M
	BPXKT5oWVHHWFLH9yP7FWwLA7iNOE1XzkM+6yefFRbGglgr5x8A93NRkRqaeOhCUwZwvsuP+4ZQ
	dc8IbsHMfoG0uisI8rIVMDZzEV+tFhE+joo8F670+4SfdSxpsbovqxxA3EtrATb4/FDIZqwwUD9
	9sJmfWSyHXlkQj32K0p6evpLr48CJ1zFzFi1o8HvXXXnl0FzPk4uAdRN9iTpeW9v7g9QETg0fE/
	OzuCKiKlp1DhtTXpR5cC9i8kGd6qyMU8PGvDeqSVyHvjxIBwL2NcBnr/b34tAScBsE4HA8iTZhS
	Q7hFgCmf5rL+4sGFR+r603Wvqqg6rAAXxPsMeQOYYpSVqezvELKEIJwq5/LNTgqOzWKWeElWAl9
	V+EKfcZB8znCkt7Em2cH3bEAQ38iRwaG+Vu6maV7mPDWmA
X-Received: by 2002:a05:600c:a15:b0:4b6:267a:dd6e with SMTP id
 5b1f17b1804b1-4bb88938a62mr676919975e9.28.1796042036067; Mon, 30 Nov 2026
 04:33:56 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
 <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com> <20261130114313.GA41778@robin.jannau.net>
In-Reply-To: <20261130114313.GA41778@robin.jannau.net>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 30 Nov 2026 13:33:43 +0100
X-Gm-Features: Aa3M54p0Izt7lOhV8gqaNu8XvTZkmer9kHRxe9COyxEWLhGaKz46bHkeC1qR9tA
Message-ID: <CAH5fLgjHcJX1iOEYC4_7nnvxe=cMHhas_CpFq7D9RGTrYcqX5A@mail.gmail.com>
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl handlers
To: Janne Grunau <j@jannau.net>
Cc: Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:43=E2=80=AFPM Janne Grunau <j@jannau.net> wrote:
>
> On Mon, Nov 30, 2026 at 10:17:44AM +0000, Alice Ryhl wrote:
> > Currently drm ioctl handlers return a Result<u32> where errors are
> > translated to negative numbers and values are converted to a
> > non-negative i32. The values above i32::MAX are considered erroronous
> > and mapped to -ERANGE.
> >
> > While teaching the Rust for Linux course, we ended up discussing the
> > above after a student found it confusing and asked about this return
> > value. Of course, the students knew that the C side returns a signed
> > integer, so it's not clear what values about i32::MAX would mean.
> >
> > Based on this discussion, I'm suggesting here that we change the return
> > value to Result<i32>. This means that there are two ways of returning a
> > negative value to userspace (either Err(err) or Ok(-x)), and that
> > userspace cannot distinguish whether the driver did one or the other.
>
> I'd argue that userspace is not the main problem but allowing more
> sutle variants of `Ok(EINVAL.to_errno())` in the driver may hide bugs.
> I'm not sure what happens if the the ioctl returns a random negative
> number and not a defined error. If that ends up in userspace's errno it
> is probably confusing as well.
>
> Would be using `Bounded::<u32, 31>` as return value an option? Do we
> even have DRM ioctls that return a different value than `0` on success?
> If not and we don't foresee ever adding them we could simplify the
> return value to a plain Result.

I don't think that's a good idea. Too inconvenient for the common case.

Alice
