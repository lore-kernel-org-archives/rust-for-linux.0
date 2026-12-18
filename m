Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797580915;
	b=Mpelt86INGMUJYrO9oHvwdOFjIGUZAEbHrCnN/P+6T6i/i+8jzXNoo+NmZi4zhwr23zO
	 3xxHZAIX+nKv96V70Fdh/Tk5KE7viy9iQ2sO8YKoZ0ddc2BMaoSUtOHWVJWrL68bqFUjS
	 4kVoxGcneYIIKo2q+spYP8AAJkyLiyBSIJ6feegFA7wO3s7LIWUhwyjLpHr5eTnNLZ8oe
	 s+fICiEKQOCv6HuLBNxd3dvdB1jsAQ/CRFgR7Z3RoQEqSBaLyDRsoovjU9j/VkZCwmaBg
	 bjuySLa8yXZYsu1kXkBOkOdlCtYqS5N4VVcGRF2Hk5Ym82aqLRRvGBJqKTYSUj8xTrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/1JGio/PYB14Sx6UIUtnwiPuML0JA6SdXHJuClMFe7s=;
	b=PuM0yyw7bNyMJCVfZV+Ev7A+HkmRRV3CY8qjK+Yh3jAHSyPgxiA1EXdR9nTXc322smnB
	 gHUjYj8k8FKYsj/bE00ewCEmGnCY8ENXMcbc/PnZkrcAMmQ3QJP1c1cOFtTBG3ohMUtuW
	 m1OP2ZR7JaaEeuDhqIQuMREk6efisOEn7faDv0gPuq+wWyTf2BmUqBgXiCYQpWpM8kqtZ
	 ao8cQBj5GBvUiUeebd7UJoty2EHs+AoBQ/TVV453M+YpnbfgdwPh3SOBrK8HjKlJA/VAH
	 tBACNSXxWesUl5+1gJcCxRUPKziDax+UGH1B2L0tgNuJz45G9kTZH2JNb6tOBUqgWHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSFiDDGs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB002606A32F
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 08:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB002606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSFiDDGs
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so9488145e9.1
        for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 00:01:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797580913; cv=none;
        d=google.com; s=arc-20260327;
        b=EcyfVAQXxXjddUjfRN44wYVFaK1XvUis1bNusj/LOgBUHRTS35hru+7C/Axp/spz5H
         UBPSZjZBBD1BVE+4toRC1IcIgBWFpQ+ixYAfQlRp9PxWlyKnZrzAdHVqvhYCH855CNO1
         D7akm3+mw5vS/1Ps61lYve1ORsiDpm3FmiCkOBSOuHa0fi7vV+aogIw0ZP+Zime+d0Cs
         VPNIwcayoCoO00rZUyR0r+VGtQlyefPnFqTC6FrMUQx1jEid+Un1adX2Wnb5oxu8JXSq
         rtswOw4Hh/+kvGECMQ6xeeyhCfRKYsXNde16TdWXSgxMvAbG9xjhWPgYn3FgyWgmDi46
         qcAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/1JGio/PYB14Sx6UIUtnwiPuML0JA6SdXHJuClMFe7s=;
        fh=2oFpvzPqX0pTMzPHDsWO1/q8+y6PHvtPthxBxAk36zM=;
        b=bnahD66YGRXypTSwJGHRKd9cAzEcL00DHfu3JvqnmR9y0S3JbL509FEw3uxgOsVueA
         ZXT6WSLnnWsyUYd0BAH0fS9Bxh3kwq+LPueTwfb7hfF/GRwyxj4rhu8bWEzJC0jtNoKF
         ynnwEkD6VfeSVulz8Q8qeohOtkPb9DFSQ09ogw+daJ8IDqwtaf9MX4qQEBfymDNm82ZG
         x2ytMCh/3ljX56hru+wTMwyfQxqYnc0VsZFU4U0HRFpFI+wr7OxtmBdcgJod0KNnvhKR
         alXB3AxivABCpaXCc7N39Ni2q1gjNQIJSR4I0s+HvomLq+V85MxbZ6UJy94lCmh8EBi/
         4cGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580913; x=1798185713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/1JGio/PYB14Sx6UIUtnwiPuML0JA6SdXHJuClMFe7s=;
        b=HSFiDDGsFIHOC97JEKBuh8eRn9Gwf8H4AJu+yvko+Rx3H3yDiQkauXK4fGAJjWArtI
         Cwjy+QZ5WX+Tf1DUmPwawMqbvnSQdzKYDdcbCRS3EqWTqdiYbXv6YqqQjGIioGKm99Y0
         E6OC/XyAE4AQ0w+gvreQu3lrnkKOWCW+p6K8akW82wI8MwdDTdvbczwat6zU5Mai3ly9
         244xjv5kxo6AmWcvGnv8c+qOv7uv4QE789MjdWm1UQY1ZhaRI/+j72Yl071aSsJRWSrp
         2lA4e5Av2zb65ywYDUxyorH7m1CZmVAw0ebST8k/IAvWq8c9TLiYMLHpJx9J8emq3fNJ
         IxjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580913; x=1798185713;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/1JGio/PYB14Sx6UIUtnwiPuML0JA6SdXHJuClMFe7s=;
        b=ZIrVJFY4S3Q7E2mFTd0MFEdFZtnVIBXnah0i45ibIEKu+sw28XNwcHoairpcDk49zX
         gDCJx83XkdJpNCaV57UpV2y8X+K/scIEiDPoBJvfwyqCud3IgrUY0Qb5Br3d/djDDp1E
         0IQ0yuNBj9oKcZqjs2NTQMhagUVoYuUAGKJT0f6uczw7y/6f+SHs603C9RbJ9ETKYsKS
         SCaHNAQ6ZqCO2E0y5wwjej48xl8PFIaFFR1KVGPkpaFLdoP5qQepH+iTwnE5D8uQa6kJ
         6FTqts/iMzywMQ6yaBXsLBxph0UYXIm9baEBmuEY0uw0oAvNIeyFg9bNArhMOzuOwZyX
         jvww==
X-Forwarded-Encrypted: i=1; AL+hErFBuwN2h6SAQu2ZsUv0v5h8/9Ret84sUMfv5eurNOrnvJSbw7W8hYQcyKAae3OInfCl1v7XWl5qc/UgEswVVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGU7TbZfT8Hoda4hgJjJzEmfN4o7Ob6HELxKy61hCI5nJSDXydE
	0QCHOrpHNn4Ltr1zC3EU51Vxp5r6OvLM4hBLeO8uRxlA0I0uv9gXCRGL7QP/Q/qm/lSCSXhPnuc
	QuiC7HhYeQxdyRg4gr2oPdAqNNWEfEnA=
X-Gm-Gg: AZFdTZeo9UJbscP9DyDDHHRB9YlEWKJss6dpCzfzgUZRQl5I+dQ+filhtjgd7kTcrWe
	2fW4J1U7QUUoGlo0zdzEk3p2lgTfAc1HwLrxXUSalgeLl/IXmo2LcP4xUzT29FTUamABUVqZ/IP
	0JZLhlvv9Gf2wym0X7zvj3z1rIoK9LIdcdieTUjD7Y3ZtlkTlKsQN0V9xcSjOEYtzAyhTr/iMB9
	A+91VRX/efey8yf5JTbsMu9yyyor+2zRPqaD42QdaHpPidwsGvmuy3ls/paGsIQtMKi15+p9J+R
	zY7imUgaipQECqWMiwCfnCG2mUmLusA2zMIck2JgrTmmmDw6PY/9TcliLtCwS+Ron4LLnuHQb74
	d0Yqq3ChcIwpsEGusubcoW+NkswYIl4UaCpGDhhBD7vtGO7lWHEG3Jrt46ey9hEwA0X2Rc2Pu9A
	1h7RIXThjLaCWPO0oBojl0OMmkCgNyjle9SL6rRpDRTU6eRQl1uwhlbCtcGr4=
X-Received: by 2002:a05:600c:3e83:b0:4bd:95e5:da5b with SMTP id
 5b1f17b1804b1-4bd9e0bf07cmr72376535e9.18.1797580910835; Fri, 18 Dec 2026
 00:01:50 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <ayRpm13gXXt7GPmk@google.com> <2026121856-landed-rubbing-0f34@gregkh>
In-Reply-To: <2026121856-landed-rubbing-0f34@gregkh>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 18 Dec 2026 16:01:39 +0800
X-Gm-Features: Aa3M54rMgYzwQ540zxiGKZmQ1yO5LFBAM8lyUpBWxFwCt-RG7B5eCUBLqW8lu-w
Message-ID: <CAGdLfDck6686sAXzTn=3WDFQx04VdQy=yVB9zEH41cAYafTn6w@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] rust_binder: align userspace ABI identifiers and
 error codes
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Carlos Llamas <cmllamas@google.com>, =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Paul Moore <paul@paul-moore.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	Matt Gilbride <mattgilbride@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 07:49:08AM +0100, Greg KH wrote:
> Clean respin please.

I agree with Carlos that EFAULT is the right error for failed user
copies. I'll drop patch 2 and send the other three as v3 with his
Acked-by.

Thanks,
Shengqiang Zeng

Greg KH <gregkh@linuxfoundation.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8818=E6=
=97=A5=E5=91=A8=E4=BA=94 14:49=E5=86=99=E9=81=93=EF=BC=9A
>
> On Thu, Dec 17, 2026 at 11:00:43PM +0000, Carlos Llamas wrote:
> > On Thu, Dec 17, 2026 at 10:20:12AM +0800, Shengqiang Zeng wrote:
> > > These four commits align userspace-visible identifiers and error code=
s
> > > with the existing Binder interfaces and corresponding C implementatio=
n.
> > >
> > > Patch 1 makes binderfs report the BINDERFS_SUPER_MAGIC UAPI value.
> > > Patch 2 maps copy failures in three ioctls to EINVAL, retaining later
> > > validation errors from set_as_manager().
> >
> > Greg, could you drop Patch 2 and apply the rest? Or is a clean v3 respi=
n
> > without the patch prefered?
>
> Clean respin please.
>
> thanks,
>
> greg k-h
