Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915967;
	b=48SwUf1vHKZ1XHVt+MEtF/HT1FU4BkpJU+48GuY6o5QjYbSPEZUMdf5ZhLUcA0spPI7E
	 2x/TuMEKcBEMlpYzYs8kef+HGEfeSj01FaRvS4gaPVh2VjV9dCYxyxRqlNxfS9chdqx5/
	 fSUS5YL4MOEu88AOKNnzZliLffX0/5iouPs1BrluuSp8tRhROww4SdKWkeduVQv32N58G
	 0yQYH2GhkiZDmbPPLMUAz8ERT2onemjJZivHfr6lW8+EojWGVTx+FZrEiJk/Di8jXBjM/
	 WF9dfismi2rFf+Lk9VVa3To4vibp9wKQaf7nGtzB1JRkLNrcX4HtkiyyY/5FrYR2Kaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=IY46P71qRGvTH8Ud7YMYa6FM6oIXX7bDQT0YWHgiAWE=;
	b=BU9/J5qv0wrAcHhNao/PmWRsWaMn24Edx6WFptKe+xkq+Qzz9mxm5kEbyRM0c+fWz1TY
	 +IHiShJ65DTo++ZVXOYwSpDZph9Hm5yKuQFctbWxZcY6MikcrYrKUaPi5XlAN5kJnAzMi
	 JfCixUet6OJHPnKNEqn8qz2mxsNfVkwRhzlqkL6GuHSzOLqW4T5336sXdsxDJKB71NRcl
	 //YcLsE6sXcO9UFUowqLC4/AJlvvGFR8SNNxrnz3aiM3d4pk7yxF6REfwmWOfwyw81+8C
	 WAMAre2F3Ri6d3we3JvSIbCt/C+J3bqjpR+wB14JzEHzvAayGpb2zLY6jtJqlIYmPqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+kv8I8h;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4B7606A324
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 01:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF4B7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+kv8I8h
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso4282255a12.1
        for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 17:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795915966; x=1796520766; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IY46P71qRGvTH8Ud7YMYa6FM6oIXX7bDQT0YWHgiAWE=;
        b=C+kv8I8he3NevUPqtwS0bG2/yq1afKOAVfKuuUt5+JkM95iUhXpqE1K/YwFxhCUAYk
         4u/5X+z4JCzsXNI7kmza+9DA2XRloupzCp/fLf+MvBQIbtS02ObfQxsIWH+BeGS9L50S
         4zlP1pVrk//ga/91/29od7jI91XCV4xI5BF6Byxuyt2sZnqhswt9dv/j08BRSMIVQnCW
         SqlWIags/xjEgDnVfl5jn6n5FeGUCQh+kmPXkpkskIWUyzh/90+VdsH+WWI1R2pjNRha
         WBNVhVaVVUA+xJHia8fp0I9nRnOjuAh3zQtW51ln9rrXaspZmIVakyXQMUg5PLRu2JZO
         kIjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795915966; x=1796520766;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IY46P71qRGvTH8Ud7YMYa6FM6oIXX7bDQT0YWHgiAWE=;
        b=Xfowne8Rffj0JOBkKGs4z6Ss6aqLd9RsHoKkL/MEPP+oYrJ7UdIn3jkCjLdZkLefUj
         JvJTxZEohDv191qJq6RrSlqcvMm1SHkTp9aXtp8+fAJTE8Kqj2BVI8zZzmAycQU+DJ0s
         LEj0FANdJMLJWCjnicdOxhU9xakmXpDsC2481gmWqCCrLOiDy/smEJXvIQIbO9Yscxpc
         Z2Ux8dTv2mT2REPEHEpLeE5ol4zNoqcbqpLq6qq7fLz6X8iMFf7MtiG8FDz8mfuXIgD2
         o3CjpDHUka8HGoRNynxL8G25FSSAryqYlRNJHwridFYZXyHzh77U4GHVdwlSBvQtQlpr
         oRRQ==
X-Forwarded-Encrypted: i=1; AL+hErE1sZtJRDZOsLDy9OgrTyQASmyJuebBCDPxRPAMVqc0NVNL3TfQ/njw3KBIqNfX5NbYkG9mQQO5O34+syWTWg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9qzo6mWYZjdGt9Cv9nuMfgGaog0SJYdgOfOlUI0mf9eOA1TyKd
	Sbqg40QoJlVJdVJu1fd4p9GAukwS8p+HXOTi7YzPcQS/5Fw5SFuptCCg
X-Gm-Gg: AZFdTZeyzUI1jaWdNQ8/LIzVgwnY7NNoEBO+qEtchvhn/uMIZM6/Y6Wm0TFvw+cAe93
	OsRmtfpSpZWwASM995x9+xfSCveVAhgiM7a/fxD3y03zgEce6PGdSSbTccj+dWkFNFU1tDZ8rMy
	6xNTa895sBGX5n+km2Z45n/6U6Xup3RonyUKVr2mZqIfPAH4Ku7kThLePdqeygDDxmrsxKJVu7G
	31fD8W8c+8nWCaJ6Vs2fd2XVCJRBFyIx+pcSuGFftnQQG5DvS9UaA32VYpmVo0v9Fwva0FjXZfO
	k2SjGgPLlZ77yX1hS8GRM5KGB/8oiSYTqVcUlNkR3DMnaX1+gFUTRt2iVZlBpOPo21lEwc9o6KO
	YDmBbwXoXS5cQLHAG0+8fMncEKf4Qnmt4xm2+wec6oXBCC0VBXhD0UWo2gdGWbdIBD0ItjoNvzL
	KCOIyQ333fs8oNrbDtYArYMJeokaYjoaUv8E8IukHt1ojWV9gfTWw5FEsetCfXySbX+0rDDzFcG
	FTy0JPi2/vfwhTUEeTnqJ59HS1GqrXy+mtG1vxEPcUIc2dnyS0AxwGTi9KkDbgDLbloA99pL2cN
	E3RtZsfBeKznib6ySLmM0lf+mlNUlAV6u1ZocM7RvdNtQ5hj4DL2pQDx4/w4WnsbLiLiOzs=
X-Received: by 2002:a17:90a:e70c:b0:3a0:d7f2:5a58 with SMTP id 98e67ed59e1d1-3b41c7bc5a5mr20924138a91.3.1795915966234;
        Sat, 28 Nov 2026 17:32:46 -0800 (PST)
Received: from localhost (61-245-143-184.3df58f.per.nbn.aussiebb.net. [61.245.143.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b48b41928esm35953555a91.9.2026.11.28.17.32.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 17:32:45 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 29 Nov 2026 09:32:38 +0800
Message-Id: <DN7B2PKZDT3G.1I3G9XA75R5O0@gmail.com>
From: "Nick Dowsett" <nick42d@gmail.com>
To: "Armin Wolf" <W_Armin@gmx.de>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>
Cc: <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <platform-driver-x86@vger.kernel.org>
Subject: Re: [PATCH v2 3/4] rust: wmi: add Driver trait, Adapter and
 implement RegistrationOps
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261127-rust-wmi-v2-0-5bfafabd6a6e@gmail.com>
 <20261127-rust-wmi-v2-3-5bfafabd6a6e@gmail.com>
 <e622b541-49fd-48ce-87dd-62cb94f8f068@gmx.de>
In-Reply-To: <e622b541-49fd-48ce-87dd-62cb94f8f068@gmx.de>

Hi Armin,

Thanks for taking a look.=20

>> +// SAFETY: It's always valid to unregister a registered `wmi_driver`.
>> +unsafe impl<T: Driver> driver::RegistrationOps for Adapter<T> {
>> +    unsafe fn register(
>> +        reg: &Opaque<Self::DriverType>,
>> +        name: &'static CStr,
>> +        module: &'static ThisModule,
>> +    ) -> Result {
>> +        // SAFETY:
>> +        // - It's safe to set the fields of `wmi_driver` on initializat=
ion.
>> +        // - All set fields meet the invariants of `wmi_driver`.
>> +        unsafe {
>> +            // SAFETY: `name` is valid for the static lifetime.
>> +            (*reg.get()).driver.name =3D name.as_char_ptr();
>
> Hi,
>
> can drivers set driver.probe_type =3D PROBE_PREFER_ASYNCHRONOUS? If no th=
en please
> set it here is possible.
>
> Thanks,
> Armin Wolf

At the moment I didn't wrap `probe_type` from `driver.h` so drivers are
not able to set this themselves. If I can confirm it's OK to use
`PROBE_PREFER_ASYNCHRONOUS` for the reference Clevo driver are you OK if
this is hardcoded here for now? If a future consumer of the binding has
this requirement they could add a new associated const to `wmi::Driver`
defaulting to 'prefer asynchronous' in line with the recommendation from
the wmi subsystem docs.=20

Cheers Nick
