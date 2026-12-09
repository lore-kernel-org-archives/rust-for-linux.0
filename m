Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796822769;
	b=qTaX8Bf3+lcdb0TIITPX50IFEth6RZTxZzXjOoy/tBjlzURanpFaUvbvvX6BXUQY/goh
	 vXjqA0unn2BoQvBuVFERyLWXcdkaXCi9nIX1bNMke+lx36wtWwbcbQXl8Jc7RPFdnRsyT
	 FScdhcvffv36qIQr1/TIiFanGo2KocePQ29ArN6g9kiBO32RW9x2OZROmcyHpZFstDLua
	 CE8ssXJR7qKV7BrAeJFi4hYWxvaYqcYg25ODyGUYj4wdSvQ6LSbLh2xGV5V3DMD+ZRerz
	 R2kHDg5OEKSJGRQ4clqUpzTt1rakv93+ilR29rpMWJdvk8/7Ho5lWXKJR+YnU9sExVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=//hRdou+stHdzRg0mx4P61ya4W9rV+TQOux0kYXPcUY=;
	b=DJZ72D9FxA0AvhG/g/mIVgiHF4XSzC7oo8md4wQyGF3Tp+lKRI6wZNIyFjZPEnExxM8c
	 nJhhgS/Cwy2AjxtsbImmKMWTZpo8EoYe3tuKuE2oNIk57sJ345rOwAxUJj/kq0Q8P2VoX
	 gexjq46zBCrOVv1wiSjWElHecszc+AYYxZNVyWmonxgWn5Ji2GIryRJ8lAe+pjGMfHpbg
	 Ng8wdNk+XPal1re2vFJsce9uIuFRkECZtlleYGgoHcYjtaXya0iA6fjSVzB8MjMs+Ade3
	 NZPbbea28SMaKI31EstFhWMnlGliXd3aPWtc6BHLOL2URB3AUdjpSMpnC35lgyRsQ2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cy9YZ/Fl";
	arc=fail smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD41A606A32D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 13:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD41A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cy9YZ/Fl
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39b7b65c3so95019e87.3
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 05:26:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796822767; cv=none;
        d=google.com; s=arc-20260327;
        b=euZ5eveH316TyPNIHCEc7wquDtKAI5S1dOafIUfEEX7WF4iAx9eRpURclM8v06a+wL
         z45JtxY75nJv3eg61QAu1QF3ztAJ934BC5JUkbYiYQNauHl5u33zJiAw7WZpzmmjmqFL
         xMsw8HSdLZCAFxm4jzbC3HrPW72BPbxUc2RPexqGBEFo5gKDhu2Woomj2sqm8XfgYg/i
         epu9FpOxktmfxa6Y3h+5nqlNSHzX4oKj0H84G+qtTGWiBAqVL6Gs0lqEaDDpMCn/2+gY
         UHW12rWQ02fkH3tzJuwQygLMh0T7gxRfcj5MSTIP95XGhWTlEDTtq4agkaUwHbOfB0uX
         Jgiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=//hRdou+stHdzRg0mx4P61ya4W9rV+TQOux0kYXPcUY=;
        fh=pjTMFefU1tisGXzpqOvzlkw2QAOyW1h8hxhs0wUdlas=;
        b=YjmkyZDVxCklUQ4o+vb/Pb+Iu6V5+n7VLeabFEdZLeqdpJ3//eAhT+q8ITVvayFv2a
         WI2MRksqI34Kxgo3FWhGAF1xW3Ze+m0k7QatUWgkZXAgbAfVr2wGISqu04AuuLimiEWB
         KhTkrL9YotDlc6hKbwbsm+NgnPcZhm41DBDWkplxdVPSJU8iLQfnE05VIGWhfjxc85Xt
         +RH5Q6oQgkvYU9keEx/wTY3dVhZENxbrWYoiHfyrb8RMMyhr05fyorDdJtLVtq6krCoW
         EfsdfoNDq9P39RueIkYIcUpzZskjnQwucTRseyEFd4aeKTT5/8RUdPomAZvdvCa3PM0I
         k8fw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796822767; x=1797427567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=//hRdou+stHdzRg0mx4P61ya4W9rV+TQOux0kYXPcUY=;
        b=cy9YZ/Fl19wVqOZHph3Dy9qJI6gMylc3v9wvdeaTh6OK17PThfCdgvGkuQcCPlTcps
         5CSklXW7CYtQJv71mojF6Byd4GXLGFd4YJVZCqs01KHJlgt+kqGATSHhjliNA8fsWYNW
         86vr79NFeQBRQ6y1RLsqbNb6KBWLeUeK/2/eNPFq/oZUZ5YjincsK4QAS7sKXGLhBDGp
         Ux7Dz/NAx9oF83wQFCkZuBMbki5NXpw3RUEdm1sKExO7Oek6oj0EixUqjnwuMNV5fe2i
         CodhB5Mq/HunDkevRw7QB75W20eB9rjHq5UYLqrQopogL4hSeIkBGjQQOlSLBo5XVtpn
         yLAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822767; x=1797427567;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=//hRdou+stHdzRg0mx4P61ya4W9rV+TQOux0kYXPcUY=;
        b=kpD5I0arJbIYu3j4jj+u3O2HxfjIJcPtscpgrF5q8Ubfi+p8DZ414UJKjA6bDFWtM0
         up3g6SHGglpOwvKBGsSZyqjJ0xEG8hQ1ysIpyqMmQVpotviCyOR22QY+mTnad06CxzPd
         C6Lx8vWXCw7ZN5npWgfPTlPuXlsEHhMDMAjjr2zt8W3pLLMwcAPT6ZCKnVAHiCwxH1gL
         NyR1Ec/RlOM4OCBXX3l+jxsIWgBMQMdGB+G0y9/sBi5Amb7qcB3ODROd+xMbI1mPq8hU
         Y0BWU1MkFmH/syC2h3HKQS6BJqEnD0aBUGS7v6umhjKAvToDR03xZghU0E64W9cN9lED
         V/zA==
X-Forwarded-Encrypted: i=1; AL+hErEgGsGvDBHzWdJiiD9PPMXwDqh5GH1ppiXV0tA9cSIu7wmrTimjKSLPtDiaPtCIt1o66WgnKLbNHa1rY6bEvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHv/e5dWifImy2K7omSxAOY4XLEmYh+dVPqHLlOKnirk1xItrhi
	O4CB1krcL42pS10GIlGbsWJ20Ala8+aW8uk5XTKPgkXzfZdvQaeukmqG00GNXSWcXK9V0dDlxjW
	ZWds2OiSwR5HxkM68mQs8CBwlrzQBOYE=
X-Gm-Gg: AZFdTZd1QHtTQRwPf2CrOjl6GkOHwuD4kNTRt9+ykEkhdjm1UDq4Mwe3Qf2ToEOKufI
	CB7f9wg6YnATHA2Zq6ci3XgsUQ57BcM7rIFHqYFWzqTrnGTJ5H1FxmfK5vHmasF9Lby5tL7CxIb
	cX0TrohJj9Z6u9rjlnudiKKrrVbSAUdwYc+To18UqCuHrG6xaBjUtcLj8JnNIMhINOMMKjKgmWY
	iNj41zyngtXmPqaNsZIr9M3676BVHtM/0b5cOLUOwkHJ9JVrGT1mTUlqgKZODF6gfix0JbN+DGz
	g5PvFqfWQ5uazJqisGnIIdLXaseDvR6eXFxnwK1aAa0bDlQ8EW8QV2LDAEoC9z+DcWza4c3uMWO
	JRm7Dyk4zASOUS/P3J4WZiTbBpHdIYJJEKeSvSgUfCjmOtXSC2tkkmCmVG7y9Zj3rUv4YOEEGyI
	T9rYg+/8XAjx5xaf8LTBHoKQm7g3UQvg+7fpAejBIQlESeQR6IpWq349QAeOe2Qt/tf+15iRoyp
	GB0XEUKA7SnSfvXoYsDfZ5hgqdBfrPrWwduwRxAgM2TKxBCDQvrUVHKIPEqzByys6YBmVt9
X-Received: by 2002:a05:6512:15a8:b0:5c3:a067:567e with SMTP id
 2adb3069b0e04-5c3b8592a65mr476230e87.5.1796822766864; Wed, 09 Dec 2026
 05:26:06 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net> <20261203-cv-v3-2-bf8bfa2593cf@garyguo.net>
 <CANiq72kLjbotSDAnhKvp1a9jLnBoQVbPd49hjwbciHFikj_04Q@mail.gmail.com>
In-Reply-To: <CANiq72kLjbotSDAnhKvp1a9jLnBoQVbPd49hjwbciHFikj_04Q@mail.gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 9 Dec 2026 14:25:54 +0100
X-Gm-Features: Aa3M54qo62-PU3xcNLhbC4QKlx-JHu3gjpbIxUw9k3ItzxdHLIBVXFyChBp3TDU
Message-ID: <CANiq72==1qVCFWhjBuNUp6jG5U2Z=M8ekL2XR5trO7h50hF0JA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] rust: const_eval: add `#[const_only]` attribute
To: Gary Guo <gary@garyguo.net>, Greg KH <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: Eliot Courtney <ecourtney@nvidia.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:21=E2=80=AFPM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> On Thu, Dec 3, 2026 at 7:25=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
> >
> > diff --git a/rust/kernel/device_id.rs b/rust/kernel/device_id.rs
> > index f0b9cb84e58e..126be49d9ecb 100644
> > --- a/rust/kernel/device_id.rs
> > +++ b/rust/kernel/device_id.rs
> > @@ -10,6 +10,8 @@
> >      mem::MaybeUninit, //
> >  };
> >
> > +use crate::const_eval::const_only;
> > +
> >  /// Marker trait to indicate a Rust device ID type represents a corres=
ponding C device ID type.
> >  ///
> >  /// This is meant to be implemented by buses/subsystems so that they c=
an use [`IdTable`] to
> > @@ -108,6 +110,7 @@ impl<T: RawDeviceId + RawDeviceIdIndex, U: 'static,=
 const N: usize> IdArray<T, U
> >      /// Creates a new instance of the array.
> >      ///
> >      /// The contents are derived from the given identifiers and contex=
t information.
> > +    #[const_only]
> >      pub const fn new(ids: [(T, &'static U); N]) -> Self {
> >          let mut raw_ids =3D [const { MaybeUninit::<T::RawType>::uninit=
() }; N];
> >
> > @@ -144,6 +147,7 @@ impl<T: RawDeviceId, const N: usize> IdArray<T, (),=
 N> {
> >      ///
> >      /// The contents are derived from the given identifiers and contex=
t information.
> >      /// If the device implements [`RawDeviceIdIndex`], consider using =
[`IdArray::new`] instead.
> > +    #[const_only]
> >      pub const fn new_without_index(ids: [T; N]) -> Self {
> >          // SAFETY: `T` is layout-wise compatible with `T::RawType`, so=
 is the array of them.
> >          let raw_ids: [MaybeUninit<T::RawType>; N] =3D unsafe { crate::=
mem::transmute(ids) };
>
> Greg/Rafael/Danilo/Johan: could you please give a quick Acked-by for
> the diff chunk above? It is straightforward: it restricts the
> functions to not be called at runtime, i.e. they are only expected to
> be called from a const context.
>
> Or we could move the example to a separate patch, which may be clearer an=
yway.
>
> Thanks!

I didn't realize they were not Cc'd from the patch -- done now.

Cheers,
Miguel
