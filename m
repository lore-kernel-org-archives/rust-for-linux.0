Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797256198;
	b=VjVTi2mGsrLwC2TiE/9BUhXvOA0vQW4u62OxheGzCpnvlJmPXWOnF+TeJZXrMjf38AhM
	 WvJ5CQSiLnUPN2eWvr6geLaL98YCqK3vaB/Z1Bf2pjT8tWxwUPw8ANIA9vNU6hThRk2Xt
	 XiVIRD4yIhxGgfBV44yG0iDcGBbk/9dQi78SrsfBHlhyUhQVPaeRn76Afdzth8/22iKoD
	 9uUGsDFWKw6tGLNgueCH3kN97vCFhMWKJDYQG9oJdhutUVGm43VxmEwTwYPS3qsUdezuf
	 Lx/5fRwCuxlbNddEAUKz2UqHvBpqJBZNfgD1euGFu8zIwTPEqrl7fbLdKQzkjDZ2DXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yLF/fXZrkcJwG3CevWWX5rQVhrCEfF4KqrFqESPqQeY=;
	b=5I2UnlDuXG7rmn6wkyo3PRvuNbLrGhwCYEpURikxW32VtIR9wB4V8OWGdhQvxVgXF1XB
	 mpqpQySwWn2H9sUds2Ji3BkRHN8+lnyoepp7/d1qVYd3km54OzLUsrEIJ4xj/t56lBDJT
	 SuZQ0cnJzmjohsK9Ja7M7dGUGUsRIBZijascO61KCBhRBMhMap7hkMoIfnzKP/2EgYleF
	 RlGYmaaTwzoKptGSaqh6pcrO4qkOoZs+k7YB/UmuXyh4KkyioMShCnCRR+Cx8NVpbZLo1
	 YrNamZJmx2FNIUm5tR/NhtEmbanam9XajRlCC8ISA6TRTnZjmqvkvpKpwfUN7FVYhKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzDz2t8+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFCC606A336
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 13:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEFCC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzDz2t8+
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be4716d76fso318028e87.2
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 05:49:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797256196; cv=none;
        d=google.com; s=arc-20260327;
        b=giV5dIvuhaCZKd7aviPXuV6jCXh3QaBSfcOE6qEVZ4KtWU2fa40uElqco/eJCAc+Iz
         cEK3NTaBKDKd+dPq6M8DVMT3Bm5pjRrBDcrUTjlOKJmDaQk1AE0wX/lEn64/x5jioTaY
         dst5GPWfYjB6nDpOuhHSTeqGaHRTxg356Wmm91/NProKODY0J2NiNBeiJbHII1Jji04S
         5fdhDUKs0vcOswl7DnnOtUpklkeJL3DEDOVQQpOeOthk1l7/hEHx7FK11mkFykTJ/hw9
         7Q4sRa+EwyeMLBL/dfaL77XSMpGWf6QHuA+tfjrcGUfFB0PMiKpqBiIlFkFr5mL83Lj+
         C6BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yLF/fXZrkcJwG3CevWWX5rQVhrCEfF4KqrFqESPqQeY=;
        fh=3NqU9V8YBS+nGOXOlVegYq0JmDM+pEehMVGXjEpEMis=;
        b=CXTqFOwu7VCeSH5e0DUGt8ZHOWTgHDskTvxgayw2cL41TCNPkdzIhsxQDgIbPU4Jav
         rIy/ss39xay9dgx4IRkoYVJF+rZ4xesASHdtHbeFW3dDZHeS3TOv6J/js7Yqnpwznk4Z
         giUjDXsQdpboToU48TRrMTF2upS9z87fNyMhvvQtQBUz+YWoj8g3AnUgPVzah1VDCkXH
         ZxINnVz/bzmgiyWQ1fORZheFUZ9ENBoCEePJ5p7wSkOu0SbcRZmSSdAJcjRiDQFM41cI
         Yo1nLhDrA0/K7AeiMf/WqQ4PoJ/+5Tw0QhokiM0YZIJfLxgcPI05Yd+SWJueXYV+odI5
         lSYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797256196; x=1797860996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yLF/fXZrkcJwG3CevWWX5rQVhrCEfF4KqrFqESPqQeY=;
        b=uzDz2t8+6kKjoO6a23H6gFxaJnsUHCnJH689i5l4PqOMHZsk5+Xui1AwLXB3q6SQEl
         cUWgeIRNiiF0TgAWy7efLC2gVPxDloUX/xNWjpYE1m/ulueuKR+1X/jRNC9L4QhmxEVP
         MFTbjOaZfxzEg1yC7ji37E96WU1uhywBbfmjldlhT1wW8h66Gd1DZiyDVMmurlNqFDQK
         fTK/oSzo5gINGw/DrMNLWWnh5u4Ba9wcI6ec1pZurPhsuh6TcBduFVyL/4DcQ6prWfHS
         VTKvqNCvgpH8s2IVTS+k5Mmeuc0kWoz2R17Gug/6p8LfIUfksxEOkn4H1jx3RDaWiSh9
         rLMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256196; x=1797860996;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLF/fXZrkcJwG3CevWWX5rQVhrCEfF4KqrFqESPqQeY=;
        b=MkdMtFiN/lW+aBh4Z8XbJPmgjQRcwvjD5UPPQA7+kzNF0gocy36Jcm4Czq8w4kYXgs
         YQyfjY2frpN4ZJIGJxy9RNhVd6gxj3DsF5iF2pozxnFAUcGZEKOjT0sDoz5EQVRy+Sqf
         EVBykV7DJgCjpjE5tINkBWackE0DBI6al9i0Ex5YV2Aggqt4zRGQ8BkyKnXMyMZKl2R6
         mShs6te6nT06RYz/WfSY9zpmzeyUEUvIvFCBUORVzB206y0RgAa1QsYbXbyT7rneV8nk
         r6ZoADxTYPSXWC3AxFNKbmFdymBHbQK+MaYKrsvhQspvux2/jwVyut5O3HixwCpX3s2T
         WPgA==
X-Forwarded-Encrypted: i=1; AL+hErHfPV3Hec2kmjo96jmra7fRiw0EIw/xJ5q/jQ+jhTEEl+Ze+PLMzBPYfsMvKk49FiW3CXglWV7XGKRHIKjzCg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHUpkX4biWOaljHvbIJtRfRNurWczVkx93cegaJHSWu6EqoXOeo
	SsqBuFa+1I/JkbmhObzMLnwc0kG2nn2DBrDzemt7QWVsUKWFCtyzDf2nhJkweNAgx0O/31fktwL
	9KWstCImPdH+JriJpekVCbuvyMOY/Wbs=
X-Gm-Gg: AZFdTZcPCt0SYlgNbpha1O9tqvsdLZYevyieDPqWBrA/cCQcBVmIUSQGVPutIhhD6PE
	ILWYIVGq4LPtIiHpZDb04pe2rUkJ7SeUeZwPlDzrIgNmRDumhf9gHv1O2f1o4MPx4Lrv9MJPIva
	pQFwaK//e464cOtXqDBcH70VEICQH2vNtjw+InZ7oY/HWX1uv6og0WCyDDSJemadPONQlTWEr8H
	7namFZc9EjA54wDleTvNB0p1qz+EAHVQpDxhZBhInkSKDCsIPjlXwx5JdOSvqsG/3+AC8iBVNFp
	fWqEFVwHqOaEMo5J1cRBIl2WgVtI8h5nXpTZuKyHlTyDCESrU6vfTeVdoagnpjYu1O3xMReX/CO
	W177bYywe9a1BUrvwDVokiCUHq1EU+pZ6wHX+mgOM6WVmUTQf14++CqdR5cn2Uwpkm2LsETLnEO
	HmSDVSLvTIQzOmUg6BhxYU4tgFmoI4PwTbnikGuKtL0ft0l2fRtEqfr+tsATzjHSrS4xrZjPq4B
	BtwlK5vKm01BGpermmRKhxwTW+kKPHf4d7QhaTJ9Y/OloN49RxewX1DjAUgpHmHIi2HI1EFiJVP
	f4C3eM+NphUSEpu9
X-Received: by 2002:a05:6512:2528:b0:5c3:a201:eff4 with SMTP id
 2adb3069b0e04-5c50df0e8cbmr2459775e87.6.1797256195856; Mon, 14 Dec 2026
 05:49:55 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
In-Reply-To: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 14:49:44 +0100
X-Gm-Features: Aa3M54r_vDwXuyjj1ueDzF47e2OLNUrqSi02dhvSCVMzqNa1FGpVYEoHqouSH64
Message-ID: <CANiq72nY67-QtPn-L9d=BLaVYvg+dS6fyV0btCjiad3LznukzQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/2] rust: impl_flags: add convenience functions
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 1:09=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> Add a few convenience functions that make it easier to work with the
> `impl_flags` module and C APIs.
>
> These conversion functions are useful when assigning flags to C structs i=
n
> Rust abstractions:
>
>   let mut lim: bindings::queue_limits =3D pin_init::zeroed();
>
>   if self.rotational {
>       lim.features =3D Feature::Rotational.into();
>   }
>
>   if self.write_cache {
>       lim.features |=3D Feature::WriteCache;
>   }
>
> Or when providing flags from C to Rust:
>
>   impl<T: Operations> RequestInner<T> {
>       pub fn flags(&self) -> Flags {
>           // SAFETY: By C API contract and type invariant, `cmd_flags` is=
 valid for read.
>           let flags =3D unsafe { (*self.0.get()).cmd_flags & !((1 << bind=
ings::REQ_OP_BITS) - 1) };
>           Flags::try_from(flags).expect("Request should have valid flags"=
)
>       }
>   }
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>

Applied to `rust-next` -- thanks everyone!

    [ Used `?` instead of `unwrap()` in the example. - Miguel ]

By the way, while reviewing this, an LLM pointed out that `all_bits()`
(and thus other methods too) didn't behave as one may expect with
`cfg`s in variants. My first impression would be to expect the macro
to behave as if the line was manually removed from the `enum`.

Cheers,
Miguel
