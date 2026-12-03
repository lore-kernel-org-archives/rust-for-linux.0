Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796308377;
	b=X+THm027njAdoLNqaaXPvYjLh4Lg1ANFsIeMyncHOS8nJy1aI5NkWFRQ4sNzllJBBoDN
	 KJNNK8UE1Pd74uuqpFtQfGkactKlp+xBLCD6LBcqxvumEw9QIZ5jVwoG+AFUO89LAwprU
	 gopDkG+iub9Ogic4pdm5NtwUMuiTqWV2BE9IwYqoVcdMUmiMbgf3debR9Cz6pw1mH7vHI
	 bEx8rDn215RZK1M6pKYak1TaQLSB0zv+QL18Zi3xbdhHZV2NQ4CzWJY22Q8YAcXYke6Hb
	 87XxTq1UiF4v5gUtsGVXLEZPnDSx15+hZykr9QZDyr8M+D2DOOoc5zSuGADYUAXm5Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
	b=mkO5Ku6ff1eF+IbvJ8B8foEqWQpfMpdt0sY/vZ1f5wVmG9lOM137qIM/KVPUmgctGFcu
	 Zgwue7+RZeFo4HdMV4KJgqQMdzP7EhZwiB4O/KP4etHR5Z1DTnxnyL4qfEbcjZzPbRnHx
	 nJg8EyTx4zcYIS/ArekLA2MUadU11BW/jvrfjpKM18p2Wd6aW0w8vXu8jQoVIpkCEQraE
	 GFUkiJepa4IWA2+MZUK7jOm+uVlxSiTTX0Sm8+l4mvEW69ab27iYZRa43br2Guk2gJavt
	 CnFQqJj/qSuyxCGYh/pn0KrnPYPf4SD8g8dhYDpIwlthJ7mqyZL3kDoqzGvp4acmgkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cp307wkO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10ADE606A32C
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 14:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10ADE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cp307wkO
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c36b5109e5so198514e87.1
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 06:32:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796308375; cv=none;
        d=google.com; s=arc-20260327;
        b=hYZCs8JJeKolJqqmZc46G6wJZ9mKff1o9VGpBbc5lH6l7H0I+3hDj+lgp/uWA1pEYQ
         loddiHsrTA/6STgPT/xXx07iHNZ4fMp5T2YWsAQOMP2h7FIFt7ln2uZd8xDfPyLAwscS
         1qt0EaFhZsN9zPM8XKyTgGLFAMYPDoovAmMpsT8MHMaitWCTB5XuWH34fLXPEvQpXBZo
         r1OIm/gKUVr1dKr90fJ+7YfpzzQDjT4+dzO0ZWLXTTgOnsIsES/so+iK8mjO6K6zorlB
         Edf+c7B0wOzenUtU1glR1Vb+dE3E6cZ4Tv5bv2prX2VWb/2BfgDL945o2v4sDCyoi9h9
         TqPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
        fh=THH8yhp1GrjMc8Oiy4QHkCHR8HToQ9rvyEiEN1OtMSQ=;
        b=RM7Z9R/deBXtLNnEQXKVr7OwkMTHwjofmoD7hTIgn6t8FltuC+RGUvOFGsCpuWLS4u
         h03VlKf77PJwKygC1s1QIbJ72mlZzyRn6wOBZcLw8vDn6VxCs0Tx9+sOFVMK2eUOiqqc
         1YC2LPgSclyNnQmax5COFMVmYtdh8DQ3h0hbH6Oz6y38dBT41V1BE2Yzk1d684Mtdnbc
         CimVJfkm4lR8SlqJ3htmmlFpl6gnkuAH1OFGykUvqkYKSI8HOWU9w7t4VIZMq14GsRLb
         Kl/ksggHYJ5O7LtmrzYX5bds98xpzh5DUkMC0Z7fQITrWI3CLY3YtKoNpIp2L3coCkFE
         fsIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796308375; x=1796913175; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
        b=cp307wkOrWgOqdkBwpKJcbELSesNa28RyoIBcFgweAURa23MnbJlXE9cY1IPa2RYyC
         6jGJT7r+rLVqUTJ8881Rm1ufgaHP0qICz4px/OpYYZ3ytVweX8JNlJHQGe7PaM7u0w/j
         Fp24lPuqMqMS45ekOgsWhDVqPmntYI1vkviyn5uL8d2VQFzrVzaxhSvSq4P1UxCDIMaY
         ceyODUXVJXYfYc1K49siLYd/A0AkwOyAZ+O7EMeZz/uRVGAVH0kW/d52/A74b9UpgJb4
         5Pq6dq84cuTNYuV2LLx4uo3jHMVpZ8L92wZMnDCfrX2oBPg8X4Zcsin7orHN+GqPHx+d
         Eu9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308375; x=1796913175;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
        b=hJXDMNqcr85ekpvh6Ohny4THLbqEjXV6ZQHad5wZNv8W4eeEeF3DvBVCLSSEKBduRw
         WWZm0D7alzrBwDlwAaQkZmwmlo6nTrhCyy8vJ+2S+n5JrUgreIiuDFy7sOP4zuk6lIQe
         PGM8T54WPbhCvCFVhjSyUYKHJf3PgxCjORkSZ39N0k2lj5UhOC99KkIJZuo6ZWqyEPPC
         JzjTR7mWmAB8NwSU7ka+ZoI1iZC8jJ78Fe31pnbXqzjXXa5IWF7iy8KEIcPlMfgopKqk
         Q6fGmt+IPEfxOiE0tX29uSGQL1qcp5qnTo2/RSUXCpSu5hPdiOJzlEkVL8YJ3OmGKcUe
         CmAQ==
X-Forwarded-Encrypted: i=1; AL+hErHqJ2NTAlAzWWCMorcteRv0i/k3NRP0SaUXksF/In2KxX1BX+wiOGYRRsci9+T0X5Delh0Y66pbirjR3OLlNA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZAcIKM38DCyIg2i63KcQCIz5XjDBkbnTc6SIKf6aDdwSuqIBY
	fBo0M04gTr0DRV1UiK1NdupEaIDlix5QFcTtzx2Xe0wdlgbRws+h+sgnWFKsCO8uGyqNik1mMoo
	Eqv0ZHvRq4YQ2TqgZUzQ6cbg/K4AzXfc=
X-Gm-Gg: AZFdTZfxJ288JBEMDWoIzzDDxKsxJT/c/dBJXMb/KfjSerhOxZ/UM22hYynH1qt8lBv
	6j1v1jWZEYdKQC+IxcrZMVmkjZEgnDdM4lyIp8OLRpXT9gzQrCm/t1BYAz0u5Esd7ysQoNstftB
	6/4IFRm49V7k1I1fnlNheyX1TGe046AYoeSmceHky0hj2+rqK0GlQfqhw8ACqLJueA7d7TZyhkL
	9xeZGWIG3VEqtal+8uJ/RlC949dZ5nupc3xyOKP7arjm1PyGybdCxVCnxdl7pRlXBq9zUZOsAdv
	zAmDFvzVtpyZv0qsJp2SPJfy4+VEXWm/r44gf5q15jruzMSHErIotxEAiEZLTVH7/Q75jdzkVD1
	qI2ytwWVdOEYAqGye/ptbPko87AoOMQ7klLf3VC3TQ5e69mikodZiPcM5OXkbXW5DVrqJX//353
	CElsHrLm64+aoZBA+AcmiGy9CcQLiSNxt+OGhPHm51FiQzgc+K6myj3eFeQfDz0bcFwnWNijMYO
	DH2u8Cor1JKShrpHPW7DbIieCLOkc97+kQkK9lw+OltAcKYgpfMmWT8EKctw5JeQjem6gr0
X-Received: by 2002:a05:6512:3e0e:b0:5c1:5703:46ed with SMTP id
 2adb3069b0e04-5c37b2cdca0mr680891e87.6.1796308373971; Thu, 03 Dec 2026
 06:32:53 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-3-b1463ec6dae2@nvidia.com> <axF2hLqWs-uJhuDb@houat>
In-Reply-To: <axF2hLqWs-uJhuDb@houat>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 15:32:42 +0100
X-Gm-Features: Aa3M54pL8v8CjYEAmB5Y5xDEnUD4pbJZ35eYZfHQpIC6gdrtTb_jxcsN4thwm-M
Message-ID: <CANiq72kOPv-e7JBEg1=LSBzNu6vseofsbeRnLtsojCE5uws92g@mail.gmail.com>
Subject: Re: [PATCH 03/15] gpu: nova-core: gsp: populate VF information in GSP_INIT
To: Maxime Ripard <mripard@kernel.org>
Cc: Alexandre Courbot <acourbot@nvidia.com>, Danilo Krummrich <dakr@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, John Hubbard <jhubbard@nvidia.com>, 
	Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
	Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, Alok Kumar <alkumar@nvidia.com>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	rust-for-linux@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:03=E2=80=AFPM Maxime Ripard <mripard@kernel.org> w=
rote:
>
> It looks like you have a spurious comment here?

It is a workaround to get `rustfmt` to do what we want, which avoids
merge conflicts; please see:

  https://docs.kernel.org/rust/coding-guidelines.html#imports

(We are trying to get that feature stabilized in `rustfmt`; we may get
it for the next Debian Stable; otherwise, the next one)

I hope that helps!

Cheers,
Miguel
