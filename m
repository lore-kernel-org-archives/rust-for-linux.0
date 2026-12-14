Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274597;
	b=gQKamblYlJNkXwoEPg5XVfLWIxE7rYy4Qs0ASPSBjdejO7OAREA4Oc8u2IGOjEEVx1gE
	 wDKdOo4m0fiyaDTucRrhfXr+8Q2omin9f6rZawopr31l7Ei17JpuePxmW9kbFmgU/mu4J
	 hNNyTXLShnsHILl7AYL2OMsmejLZzRQHHRa5URIJ9dIRD4e+W2mhlhY2oyDTNRYlZpNeV
	 c2r9AWags7OoJsRLsxde//M+GmYm0uUVneJnk3JSyAa4BTSsPTQj0NOVX6QPEIKx/Y9+4
	 WeIxHpVX5LHvYAF9KhT4dO6pemZK7MK3C4AOwNRvBtJGCdrqcqSWtg0QpJL1gp9z9Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZzZuAR2lfJL+B6v9EC4oZtbxMIe8MW+Jg6kT5Nw/waw=;
	b=IYB/7wBCXI1W206blb5OsclHsuGJ7eaMFEeybc2BQ5KW13ul1xyt+PHc8VF+V7zKwXpG
	 qrHLGvKVHs2hhzyiyGeL30dzai/sqryz9cDW4VufycOZXLjI0VmvSrr+Rk/LQORJxgjo6
	 xErN/9c5Kos9WjkdXtQ+yRl/ZF8Vvd2mgvpqVfaHJAbCpl2aPtK5iaDK94U5vp/+UV6tx
	 F07mcB2rT3Pd3zmIy7lADf5TiystcnkpfFmgyn2hTBGJll1b76Aa8MbM/BqYZMjbZ8P4X
	 zDeUCgihR5+CQxn/pnxf4gJkvWhqoD6efNFtS8erz8bGrtlJd3qKFtPODynDhAcW8ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDJT2iEB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42E6606A321
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 18:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42E6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDJT2iEB
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39b3be1feso286845e87.0
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 10:56:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274595; cv=none;
        d=google.com; s=arc-20260327;
        b=piP/JrD8n0sO95X+GCBL3zTOx1Jjyh4OagWEkC0L3l8R2qu+GM+jz8WAU6iR7Horhf
         4K1aUsxnZT0PCCDICNUXke9TukEIc4Dg1N7HqEfvtgVULTSulqKc6EbUiKl2EpPTGtLK
         5Ra4+BkTTamLviOe1qs4kLpu69kTgicNGDi0rie+QKb8ULhXbKzJ29ZGJTOKKJdvOqV/
         navWneycET7waNuUdk1A/+GhE3xbvp8ZOrysSDKmVvr9s6dUGB5djJXTNQeAWpE1NF8R
         1ufKlMalCSbp85ItLq4/N0zOTBsDiDJgJGp16c4YycytdCjHWANauvUJi4N/Wbi2qD9R
         j+cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZzZuAR2lfJL+B6v9EC4oZtbxMIe8MW+Jg6kT5Nw/waw=;
        fh=5nhDXAd0Gu/alRnEIV2foXjBgckvC3JF9fT5ucopSLQ=;
        b=izV7AcXKQg9B9YSNaV9f5ksIMj0RYQNf9LQn0bEL0IYbdVPln8cx6ZjqXgDvCopxsE
         K+TWg77mAUhWjXuknDI9FIS02qH8/JOoWcRkC8I6qS9vqu2xxwkqTTCCxwCLiau8sU8G
         N7zGI+ZS9h1DmkKbTwR5HyFh7dwYNEYz42WmYVmPGTRzTnM8L3y/bLRsb0XXosb4VGIy
         LgrHvGXLQITyL6Gd5fxXYTumM65SkGUHbFCz1OEl20FOmxa2KNl3N/scmS1AMepudApH
         /EJWJq44VX1jIxgLEjUKvzacBjUdaVS/aDC0mqo2L1lMewpuwgXg+/C2GxMtEuho0AIP
         O36g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274595; x=1797879395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZzZuAR2lfJL+B6v9EC4oZtbxMIe8MW+Jg6kT5Nw/waw=;
        b=YDJT2iEBXoQuH/PXyRnV5lUCGQ/lK/xSo7lUSCE2Rww0ghdXbk4yBarzBKNgIM2vFD
         n/ansy4+n881axCIgIE+wcbH2BFb9VlyPlnv1UfTOx9HhtXrhWhhgGC9BDL0WIb3KtN8
         nxFAVW8Ax9CFfwAG9eyLcisBSwGtnVUhoK9LhDY2O/6nigUiRCskz+INQ4RiY4aPThPK
         1whXIiqcYTiWDvBXWcrtmAs1TJfm6EPS7E7/LRJnUmaSRnMby/EW/BN9M/W01l4LCZ4e
         rAw+pm3jDroo/s5SzFmCr5RoxwQeoQSza5NHUpTMcwE+Q/DH5voMt9Bh1XJu6bCYoxYb
         FLcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274595; x=1797879395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZzZuAR2lfJL+B6v9EC4oZtbxMIe8MW+Jg6kT5Nw/waw=;
        b=U37ne/K39MYO/ZU8r6pufarE/wkhqeFl34HigNNHrlwjRGenrsoNKGYDb+cQOqaczs
         CLk2h4pkyRwnN2W0ReOdDQkbjVH2JwehoG+YVBK/y5PjDhTsLmiFg2BQnqEB7TM2TCDA
         vZ0dpP1cAJQNDcwMkYbkqlgTGJL/cjj4iLSpN2NH5nxTglgVd9gKDIutLA3VO5YMBuek
         7pNueuEDIipIhPYf1/KWhk2G0mDCjf+S4/RTClm0FSKQtwv8BfFNRtbP7CLKk+39XJXf
         52XwmVPq4lhwCL4nUnhWnyBLDZlPoGfb99xcOKzNNq4/8j9iR/MYeqIxt415V3O6Z4K6
         LnMA==
X-Gm-Message-State: AB4q+uHESttOZaITQeXKhmQxLZnjT7rDwgfiou2uuiZUv/1V4/nlcjDb
	i50IO/fWwUg+uqVGIewhGC5qcn6AsE5pLYW6bLEBoCmh1tUjHgM5wQbtQG9AGL9qBqoime8iXtH
	/+vyhMPHnFjDhbc4VLDb98fc3TREWMXnG1w==
X-Gm-Gg: AZFdTZdpbBO6kgZ0tynL873fkgdQ/cyNoubHBvt/9WkNsxDnL1iTB5fj574KKR2NKNE
	lDkXrbSl6WwEecf4CwedPLyRdNSL/s9HQRwQnzEqFTJ1OmrM61WpG2Cj20YSh1pppH7+JFQJE0K
	k4A3Hf/UfAC4apFDz7DW1ZkIWC0GAoXRzedWDJKPLddZwAAukUuNxUVOVLGf9zTaqNmhqfDKRTK
	wwpQtm77d46hcao/+fask8NbSkzgvBDFxvci8pwIyLSedFafvGnFSkta9cwaM8ijm+EtGDWqlOm
	0+d2tw5nD0ewJ8TPPiOQEvWAxklAsHCr2vqHb/Ty5VQ0seq7PT+g5d3TRVsQfg/fls4sSpdo4P1
	2DKgPbBaFY/+7XagS/nHS1jw6T8ilY3iaNjGHN15xvtk7exkXiSUTCfPcLcQB1SpMyH5/y9RAB2
	70RNTz0HmQH5SqqYq9k2ODWIa7SMLdyXto/o+u2lhfvy21jCRLrQWCi+xY8GyidN2NaZ1+qbc/x
	Gr8jCFVIgqPielaxp0Z0Zg+56kDdI3MFgDz5JNIbx0EjV9g4i4vOaSyYCGhp6xAD3rrPlQ=
X-Received: by 2002:a05:6512:3e14:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c512836a2fmr2809024e87.6.1797274594709; Mon, 14 Dec 2026
 10:56:34 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123171042.62348-2-ardb@kernel.org> <CANiq72mwRwpeDMNjC4z+n9sUvEznJ15U0-cauTyUm_exjDVeXQ@mail.gmail.com>
In-Reply-To: <CANiq72mwRwpeDMNjC4z+n9sUvEznJ15U0-cauTyUm_exjDVeXQ@mail.gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 19:56:22 +0100
X-Gm-Features: Aa3M54qatWiCVwu-U_yXnVZ1CQqjbomB1lkOtsQO-NjEPy9LJX3V04jTHz8HpsE
Message-ID: <CANiq72nrEy29arR_Nkwccv+ekkrH9kvrqUmY5rJSWV5g9XM3rg@mail.gmail.com>
Subject: Re: [PATCH] rust: Omit visibility pragma when calling bindgen
To: Ard Biesheuvel <ardb@kernel.org>
Cc: rust-for-linux@vger.kernel.org, linux-efi@vger.kernel.org, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 2:26=E2=80=AFPM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> I added both as `Link:`s.

This last bit didn't happen, but it doesn't matter, the links are here
which is linked too from the commit.

Cheers,
Miguel
