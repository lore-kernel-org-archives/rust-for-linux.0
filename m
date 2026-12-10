Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903853;
	b=vTRYxp7hf/DhsU+ARD/fhb4FQ0dRXk70dkeVEGcH8io76OKQ0iCfBSqG0/qPNxyqE1/c
	 R+Jp72i79gHG7VHFDaIpb65z5dfB9fglBzjH3hNM4bMp3IMu0nTze70cuhcajEU6Ko8yS
	 UUXPS0IsoF8U1JtBX/wIZPNY6EPfB3ia9Ehk6/vVLZyfZnCp9JWF5KY+8LAm4NvkshUXR
	 EG10DRP2IgtEjNSFxWV8Lt6Cw64XjWWs8c7jPOLxHQibsTbBmbinFxOgdQ3ddT7CjNBnO
	 ngjMSl5tc/+rFL6ulFhzsvvSIjmXgOHZE9XgZKiGxMG96//Ac1ZPsX4sn9XrpritW0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V1vBqZCuEW4vKuxRr890mMaO6JUc7vprhHaOcfHjb8A=;
	b=XKlS7HH/NGp5p14+1ssHDr4Oew9nfre/SqEGefwdvNbGzaEiytoG627oa+kg0TRQj+kv
	 A0SItE2QCkVoMQk+zHy/FMhoOJ+Dx3PM2Sst/R96kfWD20KBaqawS+qa5WemX3Ouct552
	 NHzr24fPUCnziLbq4nZflSry36gFhUfA4VR1yYKRyllp/fzbx7B97q8hlrxhYpeiR4dc0
	 lgqe6/DCLee/pt3ceVUP0lm8MSWJvMePCXEA+z+vhgGiq0jsNjeH/myY59yRe56z604gX
	 Ylco6GDCFazv0RWhMwLx8lXZhUZrRugVgvjpWnhfJIP11UonR+N2ayzU0f7V77LkUuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/pxxmzR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A920606A68B
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 11:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A920606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/pxxmzR
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a0387fc6so101467e87.3
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 03:57:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903852; cv=none;
        d=google.com; s=arc-20260327;
        b=X2699zJIGB1ZKdqqDMe1LFR/xEw5WnPWR0st8gNG6AYPxvXMX2ZN7mNDInKlCEyrNa
         hqk6o6hCWFNjJzh1DtFL9TrujFF26vmgqxM4qsDAxhFFyyxI4Se1EJVqY1x4klbtYb/e
         zdZjFMOaxFyJISaafFYlosCn+NHpkEjNy3N96LaB8E2ONawXddlB8SIH7UO632voEMYt
         aNX3FvIBQJyK581rFp2LFauHDqwi2NK9cMS2rGBOcFqeyvAlOkqUAHsgMgwJ4MqsL5ZZ
         FcDi23t5nWaHVoHgl0vBlq+BhEyCmUydv3nO9kGku/iRz7/BUbKVqAdzoL03jFqJqb4m
         OIfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V1vBqZCuEW4vKuxRr890mMaO6JUc7vprhHaOcfHjb8A=;
        fh=UhdQs6Ts+PyLyrol6TCMs4CLuwnTByu/qtyO5Wt9LAw=;
        b=j8UafF83KECKFy0JmNFDlD6xEJd1yQbR39eB5HAj1SgdJqMo6IoAXc2vqdE+6KArJV
         rkD1HW3AfjGqo4ArFTVhyNEOfwh21sAb6FF4P/uwBBKdCP672zsk8Ev8GXuc0zB3QWvm
         PgE4ss9aMaIbHaiUsm8pbbRnQdv87SQyqtlM3ciHm9cFNuqmt4NvA85304C605Y1u32x
         5/CTP96G6UzmV5Y31PypSPr65ou6KOJuMSxl29B+woIDlsFeT6kHbq4ST2dkIfvAjE2q
         H7KOnLA1rpQgCYplK8yQBK9R9qbe63hi//OlZjKVo4yULGKTJMoqbvTRMgy5xfwj2dDY
         pAnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903852; x=1797508652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V1vBqZCuEW4vKuxRr890mMaO6JUc7vprhHaOcfHjb8A=;
        b=y/pxxmzRbDFbnrJ5qQ+YeyfvaXcYXMtS730l8T+rVjExwCP3qOYInYZWErtXsqmwIK
         dN+SEwRCD4KMctl3hb1Guhy68jWeP5uF0EZcuaCpT7BjqtzbKN895TDTSP8+Gzd8h+em
         64RNBHhehCJgqb0TWf49q2AO0Qp758a7qzrRiHxdiUowIW+/xncdsSSn59IaXuUlQ+KD
         CCKtL37AEM1BgxCkS1W8XAA9AOf4WO/bjRMZn2Q0rIzcAmLksr83gv0LZ6Frr6Z2Aqym
         40iYMkFqIRTccWpCtRlVr0NZJxnD1Oe6HoBb865V/QD9BSMMIIG0TJscnnGcn6DchawN
         a9bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903852; x=1797508652;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V1vBqZCuEW4vKuxRr890mMaO6JUc7vprhHaOcfHjb8A=;
        b=zDhV3FmgWHMiCcIA27KPjjklksVjPXL4xKd5mWrQpMEiP8fDk7vBsUmuhJbYeMHUo8
         uX0oNyRRadrrJjCDnrtgHGTZi7ND5VVeItd8JMbgne8LuWbi1WD3JlCmpqgnTrIaozgR
         +toN4l1QrIdAA/fCCfYok+jN9UQE2dOctmQhob1KTB/vS4BAeUdN6qcfw2XV6WKz4k5O
         r7sHErMs+KsC7fkzHt/e8hfAGcOpoXrBPPEIFERoZfRdEtzRB+w53lHnjNgzM7vE6Qyb
         FiuJsKuVTqx1lZCodq3hsRYa2ViBlhJfavw9rs2R0hRyiu0CyNKnmG6MImKVv5vy9Z7e
         ICcQ==
X-Forwarded-Encrypted: i=1; AL+hErHQX2CNUaNzn0BgZLpvzEjK62yN/Hm0Aa6jusWajsAGwO1MjBCz/3Jz71K48V3YfiKY+U6BIqh/h6WMzIleyw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEU3h7aKpqcfW6SGsDiEh/F6i6lAi2VNPtrlqBomD21z5ZTdiSh
	Br5kJ4mpLx43hwBGad8XzzXwx/OLhhwjrmKKUH7r8+1nrSLZmuVdEURlvQZX5j7OkZkbFVTFNxB
	L9Up1PdKIugszLZvOwYczazpwMCDP2Is=
X-Gm-Gg: AZFdTZcR51wimRZgGYkVWaaKxH0/qNO3v4dcSiGvASNKHu2fUlCoSXHI4oK/nf2WZFN
	EjENsN+J7SkV9XMJgdc/f8bl5+aJhkF2yraBYBNINxNeP09tkZ7RcB247corPDyR/lgE3EPqiS1
	7DaW1DkEzjLf46fH14FVvBTvIv1vQcdooPsXSdTOxUBJgfy6hFisEN/Hu0HE8WLxLlB+i4iom8X
	OE+GTCSI7EsUfBdsuocsAUXCYPYejKFJWEUu1YzwyGqrdbxOIN3dsfG/TD9HdFI9sFkhw1xGUTv
	eqk/xSInYicBwDqW7stmXGf7hTFiOCGWMX4b2EMiIdlmkI1PNcdQclISe0dMKcMsvMpr6r5PWws
	MajfAy2glfITZ4IlFuT1rqOEVrV5HDMZPTW4nCEGBorbVhIg9jLvGvBzacJy//XOXZqmaxbU/0n
	amK07EUtZN55H4jWL3gdDIKBPELGV76DVb8NVoe7vEHIB6tE56n8T2LEOQdapxbQWEjls4K/738
	9MHy6MQXQHpcY6nin9x/n4oOAI0Te1UD7PdH3kHJXLcjCKguosw/lVgIERMTZdzqrXng4tf+Q==
X-Received: by 2002:a05:6512:3e20:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c3b4f6112cmr1718554e87.2.1796903851343; Thu, 10 Dec 2026
 03:57:31 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DNCXBAPHTATC.1TJAHOTP9ITJD@kernel.org>
In-Reply-To: <DNCXBAPHTATC.1TJAHOTP9ITJD@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 12:57:19 +0100
X-Gm-Features: Aa3M54pE9-TamB1wzXbkUg64eniesQTg9cFg5JoBrAiSkCDEgDiYoHmDJQv1msU
Message-ID: <CANiq72nabCy8dU_aruAm=yrWwMjTbFm=798k+PAUeW5kvyprNA@mail.gmail.com>
Subject: Re: [GIT PULL] Alloc changes for 7.5-rc1
To: Danilo Krummrich <dakr@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Uladzislau Rezki <urezki@gmail.com>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 5:01=E2=80=AFPM Danilo Krummrich <dakr@kernel.org> w=
rote:
>
> Hi Miguel,
>
> The stable tag alloc-vec-7.5-rc1, containing ArrayVec and
> Vec::{try_}push_init(), has been shared with the DRM tree.
>
> Thanks,
> Danilo
>
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/Rust-for-Linux/linux.git tags/alloc-7.5-rc1
>
> for you to fetch changes up to 0af3f653e1559e651c0fe143791a3e125c7f6a29:
>
>   rust: alloc: add a ring buffer implementation (2026-12-02 20:55:51 +010=
0)

Merged into `rust-next` -- thanks!

Cheers,
Miguel
