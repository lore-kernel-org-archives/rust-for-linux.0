Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797268860;
	b=l1sbqVzCagz8GrlRIXLWQVEkfaZcRUfDIBcjhT+C4KRJDIjzbMw27BfDOluOIjewTyMe
	 MuirNsBj7p4zKqrCjyULz7OBDNmOaFI4NNciKElEiyIvrMJD1gYwlMsLuDXZokf8290LM
	 50QbLQ01ocXdTMEobTO9w4wxZPWEJXRPUXIPiNiL97hQbpoT2p/PL9r51iQ9eS5xNVu9Z
	 86NcapwWKSMoAWCRiBL55A3qUV2rC8JIem089YYgE3Rme4pS1WwhFRIcNbh659xQ/1ZUA
	 5noJPBX3eYECfeo0mIlQJxxdYFGpQ/IGkQS5gFigvkdVNkcYnX3p6ikJroGgAkf48uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rfq7Zq35pC+HYkCm9bna8TquUuu/7LTD6T71iZ6wS54=;
	b=kPBy5sF7ip73mb3BfX2lj7Dbd8EbneJpsFbh1kLrPCV1lIfOW3RZrdenWl/meYAkLL+H
	 5nDHgEKwekGdQS7wTbmM9kDmO0kZMYbFcb4yytToxgLikbapyyUJOW1HAAd+2HJ6zFX/v
	 5ipxbB/2jV5a5gw3Droxn05DN8wpeSYvosaMAZUFr0sr7QCw50ULFccY9WAx7qgduU99O
	 PxSQIMjS71sjKCCjye0DpXstKA+ic/u53a7b58opCp5OpJbHRaPxvech3EaXzMfCnyI8P
	 aRUySC0czwHwOntnqIZGaN/dMLZMNzBodFaDBQosqHZZ0nQBwgBQIiGGRFuEqwB/WcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9LJy5xk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0244606A327
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 17:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0244606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9LJy5xk
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b028238edfso3705281fa.1
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 09:20:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797268858; cv=none;
        d=google.com; s=arc-20260327;
        b=ktzj9AqoOlWvixgDIAvfC5NZThF8i7ggejUj+xUPT9Bc4jYdji3QOXzIbYCoUFDvzK
         p7msAL4108dJjpybOMp7Knev7/PkqjVazCF0gYlFWbXPiR4X5n78kymSY0LqmDZXibim
         Xg++guGM5htI8wz0TGt3B1VKPu0wo0xTPrn4lh641rKltZ4VGj4Shxf8fGZ7mx2R4o7S
         UcZFsHwvbCgwOKql6XbfPAIrH6O9Mqyx3irSkYKfzlO6qVWfTksT03Uy7GPXmzaXy1Q9
         pWwyxsBSAbAzNy3l5ckfPCVUl0VvmOBqCDxbdsbIENQMohMda/EhSniZorjc4KFkmTXq
         73vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rfq7Zq35pC+HYkCm9bna8TquUuu/7LTD6T71iZ6wS54=;
        fh=PftmOfuRFjIVAstxwg4m7yvOwVZKH8AOAmNUAAUklZ8=;
        b=PJ+Yes5H2H8qlqknYC0dLsRylb6Uz+Q8VpBad44DRBgxBzyP4fJ42m3nNhRN5zOIJ+
         w9rKDCFcxx2zCwdPol5Qaj3W2iycljjgGy0CbAy46K+8Jy9Lbe2Y80a+tafXOD/CMI/c
         iaorfmWnXMN2iRDvEKI7hp0ZzNsEng7dpSVZEj0nYZBS2MISSCHryQc7MacczzXWIc1v
         n0j1Z03X1gf6JaAjq2HmAFI3hr7WG4pLSGUE70Hrwj91h5YkfC28+4R9jCF1Cv4SI7v5
         7mSrtFX3D7Qy9Yu33WmdyPToIxjM+C/VRTF7kwVXeTYHA/lgFxf53OrJh7Bc2cegw5dv
         KH0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268858; x=1797873658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rfq7Zq35pC+HYkCm9bna8TquUuu/7LTD6T71iZ6wS54=;
        b=x9LJy5xkyDYnxptEaEi6erLdSfQsrYg21b/QGWSAm2pwKat1MSq+ZZizPDk9FrQq0L
         Ukw1rQowSonAn2RS9VAKRim5CClmX/MUAM/2iTP5LoX+QBebBJGB026s8+TosQTv6SgQ
         lGm8K/0UMkxm5mE+VfsD564CNhMo4T4RACko+P9RRuWZkBvD2hwg3FFw6r5LP3ZScJsD
         AKmrqoYEICfapAl6hc6HmIRSmUcVp+WVFTtq7UdUEpoP/7ltFtDQYAO9o/20jtbs+L7J
         gp+9tTBUpccgCLsk6zYKIhqGx1Gs8XO2t62gBAtYX5Pt3MgFsNUMfN0wSZ3gzh8Ag5t1
         Bf0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268858; x=1797873658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rfq7Zq35pC+HYkCm9bna8TquUuu/7LTD6T71iZ6wS54=;
        b=yo/ALTgqFNKZhkqvidLYstSCHTxw7NIbcgsUs9xQjJqpFPoIf3Mtnx8eiuzBI6uZVs
         wVfkr5Vas45g9+l0vQ59/5BwbbSJSwhfLZwSyjsV4wFVl9Ztpgna2B06MkaXSFHZn0B9
         0HbU3RcrB/ILZZYQCI+awr+VZcb69cllRnvlth4Ta37/1uWrK48KZpCtp9uzC55bQ0BA
         Jk7+OahKsFaFgxrsPn10JgJuUGd14B9DUQdVQIomQyUry6og5Nr0hRl3/RyTJ65W7wNQ
         xrPxnF6yrSuMGHbj+aT3IEqapeprMZIb03hNnn2ma+aSLov1Wtl/rJX++yYHDY7Q0zYi
         QABQ==
X-Forwarded-Encrypted: i=1; AL+hErGf/7jSAcqmXcO8R8Fidu+6oMX7fjw6gA+2BFHkYA2omYMtBRfOitNUdqVHJkvfOQiQFQnjzLO4NvV4mDLQeQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEnoAx3onfd3lELZIKqidWxRmMnNSjNNkwaDTBgdZ4TM+6NS2d
	Vi/jf3V36PeTDpemX1dbhmhlJ9YjyGaRTz8Uqs/CuwQ5aCaadtzerHGHnwWg3qZIt3b2ropF/nK
	0VWFSVugHGMditVRGNbUKGe++WW+bLP8=
X-Gm-Gg: AZFdTZdTggR8D6cRirQJ+7OwEfKk6G4phr6Ol8xvvuX5x/puk79qINLQGfAJEHjE+sX
	yicmhmI2ooMgXxH7KbJRv06OppdoB9+FnoQC5W8g1Ap3BZ7+EQC1uf9s89ZTqrpa95Xq5Too1Un
	75k7pSRwlD7uiSzbhmRuZwIzgQ8fKhs0TO/fL0Q9aJiSGh9P0NiIDJaPzlEfI6kgMhS5scnk52U
	VR14VeFLs5VU1Wt2mkceSdfLw03APboHQXXcxMRDaPWaWHGRgZfu42wpEuJxdm/nXh7FZbdQSBb
	iOuAhJJi/50qCNaz8UK6A5XQsQ8D3B3OPiR31bC2/A40qePcEGuDd5vefNkgghyjEJ6XpqfgsMg
	wIQ4UdF6alTbFdlXu//zyycyzhjjaZpHkeH3Ok+8NmfG+T1xtvWTykXpdyKWnsweucozoFspg9u
	ZxsB3HH1QA3ezBKMuRG5MIBzRHoDWxFfGP9yOIpJ3Kh7gdW915R1oHZQXaQODM6izYraTwqRcoh
	l7hnyyk1gB8IGq4+OBA043+DP8ywN894hhXMXEz6F276S8vW6JlGpISiPtkx0VHKUFvd88=
X-Received: by 2002:ac2:4f04:0:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c512781b4bmr2261577e87.4.1797268857534; Mon, 14 Dec 2026
 09:20:57 -0800 (PST)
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
 <CANiq72m3X0j+tu8rX7fDhcPYHA+9e3jyvHeyj801Hf5m43KeUA@mail.gmail.com> <axCZ2ANJN5rUWkHN@jpoimboe>
In-Reply-To: <axCZ2ANJN5rUWkHN@jpoimboe>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 18:20:45 +0100
X-Gm-Features: Aa3M54qpBeE3k-i3rAqLTUqpnl4F4Ibzp_PtnWfobKtCVRx8PcDJ3ojHDY3KtZs
Message-ID: <CANiq72k-yUcO+0Ga1Gyr8o5XF4WbgiTR2ag7aiBNUSrF9thAGA@mail.gmail.com>
Subject: Re: [PATCH v5 3/4] gpu: nova-core: convert nova_core_exports.c to assembly
To: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: Giuliano Procida <gprocida@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Miguel Ojeda <ojeda@kernel.org>, rust-for-linux@vger.kernel.org, 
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

On Wed, Dec 2, 2026 at 11:43=E2=80=AFPM Josh Poimboeuf <jpoimboe@kernel.org=
> wrote:
>
> Definitely a bug, presumably the below fixes it?  Feel free to take this
> patch if it's exposed by one of yours, otherwise let me know.

Yes, that is the same change my LLM suggested, which does fix it for
me, thanks! I think it would be nice to carry it with Giuliano's
series, yeah.

Having said that, it also pointed out that `elf_create_rela_section()`
also uses `.symtab` unconditionally:

    rsec->sh.sh_link =3D find_section_by_name(elf, ".symtab")->idx;

e.g. `objtool klp checksum` on that empty object crashes for me.

Cheers,
Miguel
