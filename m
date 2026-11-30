Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061757;
	b=esGG3NWl43eEB1LbGj3fcc3ibLgu6yIk3RjUcl9fgwCIEAgMCmU8Ki5TnpbpuXujzZAP
	 +/gcSgaW0ldA7v5TADHrIg8qi26Y/e37o7bdKYxW2IqjIrVHLG4l1GSh5BSxagNITc0om
	 NtNxhGdmKdA/8BqkACP0FIXVFOxMqFOog1t9YHKXIJHXKgIgdoDOTmnJewWdPO0ZTb4G5
	 pVoA1TnCSYjXf27KeRvm4dZGXE0rxx8+0hTpJszjNY8WX3s9/eS/RlnPkpsODEpJnTDao
	 OmbWE6q3PBe4DxcXU7bzRxlu4ZMRdOFefyk6MwnDs6Iyl7KnGlHRqBVQdR4PFKUSq0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NHy7c1x4HGBK0+2hu6BFybeQM5ITO46codzEXAAUMIA=;
	b=ORoFKbUAwCwPt4AGBXVd3KAVy19BE+F4k8t3vjQsbMeFnVIY98zrNmdYEx9TQubzGnv9
	 BqsRbXRFcWoYmcEy8VJtDsRvdGN86fXCKx3McP2sdRubHOXK11UGcfABKlR42p5j7aCli
	 qAyta1f9UPq27wLczguf08cMyDBNggNM8l+2GOa49xvXa8taZNnsSn41c7i5Uz9gNp6rR
	 +j7jlXKR56TAQoJTQZYzIXb5prNQnK7OijjG+5JtH3azHyWGP33/laYZIg2TPIXUOHxoC
	 x1f5Zdy1k7PvFzhAJUIzndDU2YudQXVKET4ISAvnBOX7UE7ExRLg61auGHwduQXPgeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=HL3NSwch;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E96606A31C
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 18:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E96606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=HL3NSwch
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso4394393a91.0
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 10:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061757; cv=none;
        d=google.com; s=arc-20260327;
        b=MFyUFOsWx/D1TEWeq4WTzwh1J5rUXYVGZykcwR2hlJeUa0olhdWQq/25vFnpKkTXGh
         +VX/DrTDPHB1L/hyHuOxCWin5jzUwLTae19L0nlACrtrSvMOpKAG7BM4a1W+Za06AFr1
         GNFYSrnhYPc8p/n8c58GR4ai52A7c8sMr0pYFAmSwJTz/ioQJi7cdW9oJqTtdByzqLkh
         s+wyLI3m00Uf+xfSRwC6otjyjbAnB3L5OaTWUDd8AKZiS+sE1McF10jIND5p4vWEnjs2
         OtMXiz/RSlM4LMznm3J8fCMxaUi4x8NMjFPqt8fD5ynVBeYb0vTi1UG88NiBm4+1gkW1
         D22g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NHy7c1x4HGBK0+2hu6BFybeQM5ITO46codzEXAAUMIA=;
        fh=SHYAfMPG6STIZs4kcqHmMdPohagl3fA1M0bLnSwZWNg=;
        b=SZTKM+3sVMNIsA74q7W0ROyhAUHJ8D6DgvcT9zNwbsP3KTA7Z2ChSdvSTCHlpD0YiL
         eLgPVTGb8HgmEWDSpf2skYXwTIL/4i2rFltAEw1GtTZ0UynwNJ9WLV1Abqgi8ioGLm8J
         0WPSX8u9LeBzwlHxaee5792eYysDlE1f9dBStInJEpQLjeeJNYfuswwimsZ59HICWZkw
         mEz++CO3d4+qxht/FNW/P4PBaQmT3xk/l5E9yNNqlTAIAMpzh2u15FKQ2XAHazJq5T2t
         DUmkgJz2Wm8IG6mFL8d7NhzveMWbdE+cJDuunziu7XKH54EfL5jcDD4+U430lmyzyhCe
         j/kw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796061757; x=1796666557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NHy7c1x4HGBK0+2hu6BFybeQM5ITO46codzEXAAUMIA=;
        b=HL3NSwchQAvtZkoKUvgduV4rNHBys0/tLy7+rEbBu0kbraIPZmkilvNY9UaV76R8TT
         /MxmLEjNSUMyzgHfORYaRrxCwdkhNatWX36zmSqFjfZyHEPRUJH37Fuq7h6smfsvnbGD
         UHpKbgx+EsG1f8ouxWOq6wNKsf8qjyUOl3YBgf+DV3tB6KcK5MpVZGTo+MHQCsSeCeuc
         +J1FmEGe/kfOhFukLL1vSpyXhkWV3DpSVE2HYLsdzS80N1cznYehBEf+pofCg197Pub8
         QyGwhy66s+4Z4/Il8ZYTrMZohV4bIt3xqSdSmnW+GV0WTTitOctdvnYK3JcF+Gj/TgRq
         sQfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061757; x=1796666557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NHy7c1x4HGBK0+2hu6BFybeQM5ITO46codzEXAAUMIA=;
        b=Qc++K79toSIWNmMClsaqSr/JsDr9/rMNEbM3UULJcw/WZMY7WygWpCxmjmQCzQWiQF
         GTvn6sxdaPzUpDYCIHrlsxNitANf0DJ8TKAZIaa1LMTIpfpXR69ftlCYO3HuMiPItgfC
         xcr+AxX4U2mnwSc/fubAywjfZ0xfPqeVM5VUf+NM7z8f4DMNE13H7+RwuWj9JnYr06qP
         KjPFG77e3PWHUlqGGUVlCl5lcYzwnAH0bv8XYbAnhymyHoflTWi78UpOur8U0E6DeAox
         zHbp/lC7GloG2+YkHT9M1ihF/a+l8srpEgBcwLqTZjjBDy/iRgTRwGZLjf03LEvOgiHf
         ujqA==
X-Forwarded-Encrypted: i=1; AL+hErElp1+WKSLQfiDuE7yK2FtPD/z1SaJNw0lIaPOl7vUi0pXkYLv16KI8/0e/VNUoMaIomuol3+dBWifFceK5BA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9GYCuBAMP8OXws4eZjE/t94TiroG5BCbTVOWS/5a6Ysb33N+Fk
	UCid3bUDnqN2zbvC86sZflEQffk0sQ6FmYBfHCK7A9gWtj0lgbrrRFkgb08vFqTatMnunWLWuNy
	bfNnsiR8mtTXXP1gb5X/NPkmVvlNybk70y2YagaFxag==
X-Gm-Gg: AZFdTZeop1wMqw2d3+gtEsTAfyEWB0+9aIhdczy6WDnxYpCL7hDPlkmGKHjIvQ6X8eH
	VSPIfy4fTWHaWDQOIhw8auPsKL23U3Gtg0jotTmwrY4gOpPdjm1gnVIHNpo6NFzIEouD9Y/325p
	ALNixVPbXLLiKYOg6F/emqb1mU7iun7eappK+TrQDCB/+yo3/WBKUO9I/3jMvWalnLAm0e8Qy38
	V9Sh5M8tmZ5pvTKef8ja1ql2DuSOpWIdLnyzhGAri7Y1Q5fStN2ciueGC7G4nXpJwjUo0sWXpxA
	XaPhxj+gXvjQYax2k/WwU2MszmKMdI7QkRw3ctDW6mqJMFCG5QV338vE9pLiRa98VtW0G75GVK/
	NvQ/PhUTtTyMXPdGN9b/iUrih7j8riEKAqGS6hVDO6eFxGq95SNbWFDthWt4B5SUi2YVDaQ==
X-Received: by 2002:a17:90b:164a:b0:3b5:a3:442f with SMTP id
 98e67ed59e1d1-3b500a34654mr18190140a91.41.1796061756538; Mon, 30 Nov 2026
 10:02:36 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128032029.9516-1-pgovind2@uci.edu> <DN6YYRN9LCNA.2B6TA03Z7L33G@garyguo.net>
In-Reply-To: <DN6YYRN9LCNA.2B6TA03Z7L33G@garyguo.net>
From: Priya Bala Govindasamy <pgovind2@uci.edu>
Date: Mon, 30 Nov 2026 10:02:24 -0800
X-Gm-Features: Aa3M54oGJnud1hOCjUov4rhF3GUDK2_D5Ohvv_mUCmOSN7_o8pAC9MFlxeGnvjE
Message-ID: <CAPPBnEa7jG9jMJaF1irnQmBQY1LOs3y3ZARAtnKm_AZzUOjceg@mail.gmail.com>
Subject: Re: [PATCH v2] rust: pwm: reject over-aligned driver data in `Chip::new()`
To: Gary Guo <gary@garyguo.net>
Cc: m.wilczynski@samsung.com, ojeda@kernel.org, ukleinek@kernel.org, 
	boqun@kernel.org, bjorn3_gh@protonmail.com, lossin@kernel.org, 
	a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, 
	dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, 
	acourbot@nvidia.com, work@onurozkan.dev, elle@weathered-steel.dev, 
	linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, ardalan@uci.edu, 
	zhiyunq@cs.ucr.edu, dzueck@uci.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 8:03=E2=80=AFAM Gary Guo <gary@garyguo.net> wrote:
> align_of is in the kernel prelude.

Thanks for pointing that out. I'll fix that in v3.

Best regards,
Priya
