Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796805118;
	b=yuSyNGldsXngthpTjTL+gs1+x5KyFOWVhZZAKVQm9Lffz3zxQ6UdW/FLwiggngg9EV/J
	 bC0zMv1gS2ypHrgMUJq5PA+l9qJkguZSIwYd8su01Pi42CbeFgp/BOp9aRKLWDkAPKB1Q
	 TQ0JPtHN80OxjYGZ7dh0FTt4HhF+ijlKhxhN397CXOisaDHOWz/FiWii1DM8EHJowvTdv
	 s5bnbTXs3WlT5VTpK7VP7DIaafCtEHk28sGJ21pf6Ht0U7p0bHxUUPECaEV6D9lHwBI6k
	 5KjmV2HhY91zLLEPNYlKecEmX2xAIG7ub0GJ8fLlO05oQLPP/ua7WSJS7HKPYPWXyKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4sBh7t5+CT7IQQ3BPs0qBQ8tvNUAC3eNccvQSfZH/T8=;
	b=yr0gmme5GGEet9ICenCfvSuj8qZ7ygzC+wiFmK+7JE+sgjm7fSg6noc55TWzBjVX8nu5
	 nbqv8Ln7tgncU3LFJXnjsM4uF5YuHNiAg8yPmqYFaOPEvPl4rgwVUV1OjO9gynfCqrJOw
	 RMUSyewf6S7Nm5jDmSfyRdqpIZcqTLbDX+kIUZnIPwfuyN+hksb6pYXMgBg4xgCPGtS1k
	 yyhg3r8d/j/8BeV/eqRwHtSNA9zp31GmYZWSqqYn5KNryyuhuOh2nH6EhtG4IvCSRKjSa
	 z3rAuJ37fNqyhj7qqcxsj6lyCfveciMYCgkc3KbpS4SluuULRsKc57falY8ITsV9XOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5xYbdEC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EE4606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 08:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9EE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5xYbdEC
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94a7cf5badbso78878485a.1
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 00:31:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796805116; cv=none;
        d=google.com; s=arc-20260327;
        b=CgaX8vht3A4K85XB0A+GvmBYSW9ZuBsevUrZ/zVS0jipBgRpXgi42/swDiboK07SzC
         vc/XDFvZZJq1NS4UnjDo2ucaEZVq62P3Hfx2m1vA/ykI6Z2ho3MU0mTIjzwtAKddXxlW
         pn7jcFjIOl93Xb15VQxw/xYgW9Cq4uUOl0h8cvJBnbi+6/NEiRFmYX6pbEGAj5UbGgzW
         +MNQyNEF0hG6cavCsqGxfRrLKAPljH/EP7sOWtqhGcFxCWY9IkT2uv5fXse2n/D2wJ+D
         A0OnDVGz19IySa1K3sy2IhUqFKHucbMrrK3s+73oqXyyaPFgwC/E/tkfX4ikdLOKyJmt
         PoUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4sBh7t5+CT7IQQ3BPs0qBQ8tvNUAC3eNccvQSfZH/T8=;
        fh=BePfoi3DofApJeYMcrB6X7vC6e7lrrP95tiA2y908cM=;
        b=N/JaeapfEDlkjqnXo17RNV/Qds7hdEMCMr7P89ocTEJxx2VCjh5K+GP7jHyLcHaa+2
         C4j1Z6Ia8IWFUMPkSJbXSIA32RP9xOUxf9Kjb8oRkRfE3bTQoojIbWJvb6B0F8zN+78Z
         MT/PyxoTBk+Oxy3fai/vRvLugeAX4y/f5iX+6uaW7W1ikVe2QiHSuyw9swzVlh95F202
         Ga1/WmRIa/pZlId1wUNNeZOv1jXsMDv6MD9h3c9f++Hjli1NH49Mo1/dRcSJt9WPoVMV
         jLFt86Q3pCwvIgwO4KTHvggMSPh2A9ZqKj8MD4Knc+Hr9ndvrN4EaKPSIt9T3i87LX8O
         ksgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805116; x=1797409916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4sBh7t5+CT7IQQ3BPs0qBQ8tvNUAC3eNccvQSfZH/T8=;
        b=v5xYbdECVCmxVmwO2pLgOCaubN6J5QsWVQ53lF6P9iA7AqneZdOBcPWq9fCgoH/N07
         1/pwlpUlMS6vb14EAfQWXW7sfDBQ0t8cplaViRTQYPx1WtoZDdzAz2G9XgMXSQj/6uxJ
         nRyDI71y8JmY4C8PxMcSZto9r7udpnvkcs92t84d9IyUd0b0YTFVmvhjy9lvaTAErG4L
         mcjq3N8tvoFIAnQH0+ssPtHOjaTalqMr1lC2Jgq8JzcUeUVN5pY9bJg15pnToO64kYTy
         bbJmbUW38zEpV+D8wnN+HGPQRzq5XPgO4Rj8EFPCxlBVk82IQzL7PYSZcpjSvmHdrMFu
         chsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805116; x=1797409916;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4sBh7t5+CT7IQQ3BPs0qBQ8tvNUAC3eNccvQSfZH/T8=;
        b=hdoLBebnAgKZpv0dfxsJNayU2xdiUN4xalq8wtHZzVtMT/6v7Qy+had9oEVoZNvt8U
         EvRfPLB+4gieUgHtNHJ3d4E1QwncNAb5yEx77GO/qh/lsQKPmfa7BelV92/XazNtp/g1
         i+6NDdnOcxalngUjmkkJOyvABs68CiWVK31zQgeyzjCCiivKgiotQ+8NsNmitLkzYziM
         MGLMiCbXXrvBt3Ld5t0TryUylir3agDK1DAIa/0htbhPJBQ7OJn9EIaK0Bh0MANm8F/O
         VniwftCswq9ifLKX/KoMZEM7cB3mvTtBB7OYj1jf5CPHJoLCYMvMu1GCqNykxutcYj3g
         2Kcw==
X-Forwarded-Encrypted: i=1; AL+hErH7gMtUzNpRmXmggvjl4Ct8UxK2WeHmlVByYq/d9RSratiyO5KszzKHn5TADNW9dFH7vYShyhiDP3ls50I3Rw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/INWcj5t+hC+xtw89eUXADYzyioO0E9UR0z9luazQruJceprEp
	BccRXU9sNwq19hNqf3NM/rpNMTHdPLXI5smchM8PEUUH0Ro4EIAp87MKRRmxajrqqgJg70wvVu+
	mEu+cyq333clB7AQElKzAIPt7NhvxWzY=
X-Gm-Gg: AZFdTZdI4Zgmk+Exh3ehnNXE805Vn4Gox2Q18qNhJgoDcc1+Jv2Dc12dGiN4bTSmem0
	vEQyjPZ+xKwchZiHGeHWtR2QbmXFqKO0xX/9eLH39WDRj7SzUmCsml1tD7X4Mpd9P7jBFcTve86
	8jbQFsFeh/sTIxbul59T4eJIfHMfjWj3NlCoWJmblGwcR2blElPNqJ1/rIu5TXgqRlii+hPdtUx
	6Xn0l8RKtxr0Xz5sOoXm6f5ucS03BnOU3e7Y4BHp4rqdyAkbyLZnLdy4A3osLp9wmOjDcTzsL11
	JKK66pmECKswB2N0fTg3xVy9SXMaghvIZPLmBVV8FUjiH3CjNDuHzigWnl5BovjmK9ekPaEjnaV
	jGLIdE1m9zv/hxqKLN+ODoy6OAiC4eqf+vyML
X-Received: by 2002:a05:620a:808c:b0:93e:c173:f690 with SMTP id
 af79cd13be357-94ac2e7f8camr321003385a.36.1796805116444; Wed, 09 Dec 2026
 00:31:56 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208221032.3473486-1-tomo@flapping.org>
In-Reply-To: <20261208221032.3473486-1-tomo@flapping.org>
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
Date: Wed, 9 Dec 2026 10:31:45 +0200
X-Gm-Features: Aa3M54rlMgP68hTAZHwvHo9CLfIVm9OQZrUDQxu2wHag_h0onqM3yo7LDmdCZxE
Message-ID: <CA+YDrKAOsyEZQrM2b7H7pvDz7pZuZGOh3jSQOh0m_s3jURBq+Q@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] rust: bug: support WARN_ON_ONCE()
To: FUJITA Tomonori <tomo@flapping.org>
Cc: aliceryhl@google.com, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fujita,

I've tested v4 on x86_64: both test_warn_on and test_warn_on_once
KUnit tests pass, and the patched kernel boots cleanly in QEMU.

Tested-by: Ivan Tverdokhleb mbkchelofficialdev@gmail.com

Best regards,
Ivan

=D1=81=D1=80, 9 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 00:10, FUJI=
TA Tomonori <tomo@flapping.org>:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> This series adds warn_on_once!, the Rust version of C WARN_ON_ONCE().
> Alice asked for it for the TODO in VmaRef::zap_vma_range() [1].
>
> Patch 1 makes warn_flags! take a once flag. Patch 2 adds warn_on_once!
> and a KUnit test.
>
> Ran the KUnit test on x86_64, UML and ARM.
>
> [1] https://lore.kernel.org/r/20261130141543.3699023-1-aliceryhl@google.c=
om
>
> v4:
> - Rename warn_inner! to warn_on_inner! (Gary)
> v3: https://lore.kernel.org/all/20261204231941.2321126-1-tomo@flapping.or=
g/
> - Use braces for the do_once_lite! call (Gary)
> - Do not list the architectures that use the bug table in the commit
>   message of patch 1 (Alice)
> - Add a comment in test_warn_on_once() about why the once behavior is
>   not tested (Alice)
> v2: https://lore.kernel.org/all/20261202010150.1202355-1-tomo@flapping.or=
g/
> - Select the once path at macro expansion time instead of a runtime branc=
h
>   (Gary)
> - Explain why a WARN_ON_ONCE() C helper does not work (Gary)
> v1: https://lore.kernel.org/all/20261130230914.739923-1-tomo@flapping.org=
/
>
> FUJITA Tomonori (2):
>   rust: bug: make warn_flags! take a once flag
>   rust: bug: add warn_on_once!
>
>  rust/kernel/bug.rs | 99 ++++++++++++++++++++++++++++++++++++----------
>  1 file changed, 79 insertions(+), 20 deletions(-)
>
>
> base-commit: fae204399adf2deb4d8a2cf9975aa6dea8fc75c2
> --
> 2.43.0
>
