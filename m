Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058651;
	b=Umx4XvO64p1Y6IKOr+FHcdQcp8B3Mspms8rBJzb8xceaQ9+fyNa8nO9KEpoyNQT2OcTu
	 qB/RQcABmgxGLAT+SS7My3MeeWXW0WUgp/o2Yues5isFTS9eKjQLAkAOHvyjNsKIBeGm6
	 hSKl1wiGMwEKH6BWkl1ImKBCzlKTH0eI2zDPl2sh8uCVRwzjZ+uWtENVRgT3Td7Tm3OUP
	 dxG7290GxxB/OXJKUN3Clv9/fjWzPfdSzS1CFcZfbi36dwu98xSZTCtbY2dK65fk6dLNs
	 MMGTW3tOkw6tz0aBSe3H8XjCtUSHzYHs2iWwjfU2Y3a8ffeiRukXc6ZWDwVmIp30k8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ib9Cz76xpwXsSJtDuf7+zFaCbQty4vaj54h9RIpez4A=;
	b=iVO/7lxtRq45tjiIoI1UHyh9crQrsWbz0q9GfxIX4mXOQWmBv2XnGcZQCGrvvJ/6vam4
	 WoFQZCha9Gb4RFGyzAoBOql1NR4Rmkwqa7tI/nHrcfjbCx6cOTofsyZYXC2ouBTgkaHsO
	 WF/gBIIy986grKj4QPyjoDZQjTSEnpET2YBYzQzy9L7ptSWlx3vEaJtbSOq9q90YJ56ee
	 zXRhChNhX7gNv2kuK3Ecc69+iUxrjAdRPelaZMdaRCTrDBMFiXM0NISKBLMvZopcJr/aU
	 DKS7LrW2ZugpQKZAMugBjOUUL9SnbCLFrJbnfsfhTK6BvCBRyfnVyQ9hyjUGZ7MGnSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uks7g9Fa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FC4606A320
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 17:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FC4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uks7g9Fa
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c33b89ddd8so272767e87.3
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 09:10:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058650; cv=none;
        d=google.com; s=arc-20260327;
        b=E+1yOLkCGzoLcyWsoeID/HYl+yyJRIzW463tWoWIAxC4r2DVTjleWq020NX+Z10GFL
         39ruRb1CUHq8FyFryzMOIOqQA2gH7083LbXAWP/6mpV4xTuBkLHWww6HVOA78VFdPBE6
         Bct6tEcLLR8bTSaKgM7Xbggdww3iNTMlDu2e4xjSndgBTklNNxF0nvxi7n0KJ9TgJu16
         qsbgLlD2FQ81bgRPyexaAUewFfH69fO3Somgleq7wrUAg8Lhy8ujTSGup9cLMwsL3qe5
         QvUdvKKEOjSUGUxkmsPPJyIVstst4u+iNccXDlrMwC5saD6pcQzLpvarumu7wuhEbbUk
         BkFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ib9Cz76xpwXsSJtDuf7+zFaCbQty4vaj54h9RIpez4A=;
        fh=sdigvpa+4U1NJ1cI057Qxr0TzPJMgdyn7bnWDQ1psXM=;
        b=iYGDg2Q/Skkam5q1QZXZ0eFo/hKIHqLb+8u3W58/c+B2b3Eqve87M2tev/OOI42OXJ
         QsAX8KYfruAizxO/cd78wMTPAhflFFewNxCURsEQ5IJpNYSygSaEoAUTw6hiJ5Vi9203
         fNURg/bqqiH/0PBHRs6/stJHSIGKuGSl6XvBFg/cZ8KSM5x/zABKTKw1Z0oOvO6mntwY
         rwKzR7hLkuCKZxl06MoEWbnmWp9N1KBsnaQR4w5z+++EMwb3OsEzmEElyOtqoMKWrOxX
         jdw1/aNKoEnElnFee7gP75ITaGkPukj9tWNpUqrzlbcP9sBcWf0niWONUCCNrkGWydyV
         58gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058650; x=1796663450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ib9Cz76xpwXsSJtDuf7+zFaCbQty4vaj54h9RIpez4A=;
        b=Uks7g9FaT6OSrb5PAr5iFTFJZk0M8VGJHxamTC4cTunhJYDfKwgayayXL76HKdguXA
         pK4q+JEuxfsejdPsm2AkSH3/hxh/8F+kMdeIBOVIq4rXAFsyWfqOjfTTQUYvp3aVWE46
         VJWpisa1HzQVaGk+plrOYnFCZierdNNbrC1x8pHF8WgUE72c2c7TDMt/snECFUcmaPvI
         jig5n2dH25Wy1NTCbJ/C/e0Ic9KSIKgZuAfAgmpJfDC/xoBI6tlfNfdq2j9uxTsLdT5o
         Je9/61mGeysZKMLzuZlpwX9ZVfEe30wbIqgEP++FfqhGzdS+J+yPS8T7AfZzztRNreCz
         hl1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058650; x=1796663450;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ib9Cz76xpwXsSJtDuf7+zFaCbQty4vaj54h9RIpez4A=;
        b=TZypwHFtpAub+ig91umuAXnPS9Kn1XvM3ImOGcCfMuY5phUqx/RSFS54s0i7C87DXH
         Y2j7WcUdCjP802QwbO+eA0jLI2Dp/0fSsJltFlJfbxUJAWrbo5mr/E1hNAU6H0nCHhAH
         nQLCbnfPpYE4vHVX8M4/eDHEXUPVXhxOFn/P3a4N3t92cyNS2ATS4Y+tLw7xv3PTtgvN
         9Kpua+kjHrJ8sdO9yvbTbITNtKBt3A6Llcbz6Xfg0xm2lRaGifN7W80XanvO9Pn2lVEb
         3w0Qui7ZNh2iQjEOmmdmfvfVEzICU8lapZCKH5Bd59bYJHHFSwHuF2PsK/mk5m2E7ioz
         kQ0w==
X-Forwarded-Encrypted: i=1; AL+hErF+ZEy/ODHYTebjZ/zhNTW4GXqsw0cEc2hQiYbAD5ik5CrDEFn0ruFNPXBwC/SLKw9hZbgvFi6eXuqimzs8CA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ivHyC+rTUDZw6fqQv4/twkR0f8eRGvAxjzV8k+0pkY3zd8LXA
	H11gYYPQZ9EQfSEI6ogi13wTH6CLMnFfb8rnCQ1RTqj7H6SNA2VzlXnKtFpFU4WzYV9ZCZa0GX3
	Vz42H94DZ26XqUrrpz05z24797eOoLAs=
X-Gm-Gg: AZFdTZd0c0lW/EuAiBZVetQrxyYM3nt96Rb0Qakghf1RDglzIHdBQmgeoJcLNsGaWli
	/sUVGmfut/TUPLCSRjQTsN7rTIBdh+ytEHFMjtwivO33rP5Zs9uvab9k3X5+tUhuv+7hLsCEpdT
	4vSEIkO/1fmPUwFwv3pKagSFW90Vv3Xyb/U5ANZipsAI19MUaf0WOJapaFRYBcP1WwO1I4tlxNC
	lIcXUnByAux72jxB1Wy6V7E1928qfdz9y/CEKmyASMX80eT5yrkqHLhq0M9Kcu3dy13LWZk0zrS
	SM5AS5Wu4H4R6vUwfZX0EgQtomGH5MqRYDpKe4nyNKcn9ftwzRmk7oBPwRvG4sTx6QEg8Q75G0d
	ACbLJRfuEtgbt5uOa1lY9WS3YfPL9gXOrTeLYiidzWRiZGzgli4tnqGDjHgIIOy4/oQTzU7kkO+
	qi3PdEBbCf3OmETVC+KNJO4UVkJaG4Hrqa1jnBw4vaDi7ANELR4LKjTUjhVkRb9ZR2u73NcFckA
	xkLLfF08Eo7UoPnFKtE7tkN4kqf2mG2YAujlu2QnPLYefzFCombbY0IUXB7nxXAWoB/mEiB
X-Received: by 2002:a05:6512:1394:b0:5c0:da9:407b with SMTP id
 2adb3069b0e04-5c1bc8722ffmr12456636e87.5.1796058649673; Mon, 30 Nov 2026
 09:10:49 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112121512.1670347-1-gprocida@google.com> <20261112121512.1670347-4-gprocida@google.com>
In-Reply-To: <20261112121512.1670347-4-gprocida@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 30 Nov 2026 18:10:37 +0100
X-Gm-Features: Aa3M54qHQq6HyEPFTV8b7jLcKEuDy0VL9UzOUOX7s_j8Fk3JEjleig9gLy6mn8s
Message-ID: <CANiq72m3X0j+tu8rX7fDhcPYHA+9e3jyvHeyj801Hf5m43KeUA@mail.gmail.com>
Subject: Re: [PATCH v5 3/4] gpu: nova-core: convert nova_core_exports.c to assembly
To: Giuliano Procida <gprocida@google.com>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, rust-for-linux@vger.kernel.org, 
	Alice Ryhl <aliceryhl@google.com>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-modules@vger.kernel.org, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 12, 2026 at 1:15=E2=80=AFPM Giuliano Procida <gprocida@google.c=
om> wrote:
>
> Convert `nova_core_exports.c` to `nova_core_exports.S`, emit
> `EXPORT_SYMBOL_GPL(sym)` directly in `exports_nova_core_generated.h`

With GCC, `X86_KERNEL_IBT=3Dn` and `NOVA_CORE` without `DRM_NOVA`, I see:

    drivers/gpu/nova-core/nova_core_exports.o: error: objtool: no .symtab

The export list is empty in that case, GNU as does not write a symbol
table for an empty file, and objtool rejects such an object since
commit 4ed9d82bf5b2 ("objtool: Speed up SHT_GROUP reindexing") -- any
empty `.S` would.

Cc'ing Josh and Peter: is that intended? `read_symbols()` still has a
comment saying that a missing symbol table is possible for an empty
`.o`.

Cheers,
Miguel
