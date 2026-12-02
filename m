Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219062;
	b=iYYWENBFXsLxhWSmclr32VQaNqS6kYMYKFB8NaZKZlUZ7lwL0mDYKIqa9KcEt3rP/oFx
	 7/YbnzsRXHu0kd3P5cEq/ZicAv5tag+GW4QMxFGj0sP8HhsRoE2sq48LQxRHvIn/WL7Wb
	 V0NdTjXLGbhwYCVWozj7ALRW94jLKMJ4UyQfGihpRj7VODXl9WQwRwbgL8VBtj5wCl1tN
	 SUPFOQ2lIdNkLVhsHLT7UmFn8Vpm07qhM3RaLA4+bNHEEOAD7aTORjT5bMcG41V/2pIvF
	 qEqD9JFujQ0G8nwOJOY0k80WdGucsRp9gxTG24oaBimldUmkXtco5KEjgYlig5vTd4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
	b=gnoH4jhIiLXFk+bWXOccwPP/BW1hYzH8evM2ctw9EnHXtG3MBzk5pzcpBnxMgy2FQkax
	 D4/CDHxAykLyEsGzltsRKOdlK/JmDHFS9caIEiLRj4xkcSPh80IUOeOOYecs+xFAmjGmU
	 Lb2A8q0JcLQ5z35uWHuXE0sve1+MBBesukBz4GqPAs1LYe2NSfOm2F4U1ZGo+I4RfSfLi
	 rUnF/u/ZLSctjOQG1b7HVROwxvXA8gtDfrPrJHz6u/rbgE3X5ly5i8dKbKli5NS9ex1F0
	 vOWg31DMJ5/uIxLLWq7vepxTwvuY7U1Seo1TlTiwhfHMlR6crlFQ5CQ288EYcLBpsDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=seC+HROm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36E5606A323
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 13:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A36E5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=seC+HROm
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9496473b511so1541268485a.0
        for <rust-for-linux@vger.kernel.org>; Wed, 02 Dec 2026 05:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219060; cv=none;
        d=google.com; s=arc-20260327;
        b=UeT7HkUC8mPPEu5PmK/R3IbFoIb6Ivpj8hLKdJQlexXs51wiAzmX8y9pjTVmoBy3bS
         3+ZS1/LsOxcrA47awtiH4jBVPjl5RmVNhl1KyypeEfF8GScSsn9yd84RZt+RBJ2bKZk2
         wD7MOhuWY9S2W5PjW4qehYg/sQWTLrwyXJpxNOJ4PzD8JYNmCZpNJoIc2V0qpXOsWF/F
         K4ui82sD5gpq9a1b7ouXz2QD0UjXbTqjxXZgYOjiDrwnDJ4ZvQYA++kgrVdC4phqBiF7
         t9xXixKLPwMmgDcotGNo9/Cb1ABfNnuOT7bpvMj0IWjDxpiWlIl37/W1Qsj8+ChJ/jFL
         Ik2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        fh=plM4qN5QajBJOckt+9ly2rsyB5z5w0TDFrwM2f6RatU=;
        b=XwaIJXlG3E1AicboEnEXRrqkachlexEVBzeFcrG3SLCimMJ7y+w4rasCMzLCHVGK3s
         NPO8ce2AiysNy5jUBG72WQZagSgmxM9+yWXMX1N8FxTCczTcLaIhdrvgiwWbCUYWBiAh
         A7VC9cp8OXZgJEfFeBIMyLQsgVK05crWNnvNQvbnUQyIw4/ROsQAVb2+hUsdXOFXCD9/
         FUR4ElAdjg+vHlrUfYXN/zfuBFXXaj2oY5HHbrZh2qfGDa4VCkXfTr/PC9QWNQ27IJ+2
         ZyTJ+LlVsMmHO6sWCS6QXn2qzE4SnqzMraaN2UZogWUewKa64NsPAvLURzNEDThGcj/1
         GF1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796219060; x=1796823860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=seC+HROm0IX7hzVZlPRwzR3Q3b2K2TCU4/BYKt2uvEUxo6qSziV2PFn8WHUsAWyO66
         mRM1CNy382mAtKivDGMaIKsYUeg/8h2tmD2E1TYccIEwyEnqwXrbo7ILce/JUyh7ZqSQ
         30lURA6xJyhHtpRk5Ze8YausoQyP70uIxA4ng1mRxNHe8HVdFmFLqN1TC8SGKaopH1Av
         h5B/HZSIxA4s8yTIK9rQam3UfBUTjezEOJEunE+b5rUs5uxNovo6INp6J6J1S4Pwj5XY
         ZJrU4Ph5JHRaiB5usxQCsNIgN2HW9Ulw72cuItSc7Uz4dlWNd5My9hMQKx2GkbTGEnUJ
         0EKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219060; x=1796823860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=fw85f0/Xyo4fdA7vkiDjaKjAAUeUyFc8IJqXovPVEuTtm7Y3jbNS9QVnMlvETAwub8
         DfqGbVWxZZoSuDFMhzJhdYxjHlrU9jeK38tqTptZ+0JMIYaCEeyzOPsMwIYRXyaCIggy
         ljECcOjvMLA0TIHka2IpsfTIMsSafGGOW0lqHrWqUbCXHEFwJyP/wHk832Bmn6vvyfQa
         3UsBOz8ikRUU7aU/tdz/U0SEYPX2c3unyPhZWqI7yq5XK2QlXgd582Xelob8Y4kWOCwf
         rW0uCbmpEOielVVcY5EoyRBi6OEMPXSch0/vr57bup+Harhc4nbnFBxzxwNHctTEuwqH
         GxJg==
X-Forwarded-Encrypted: i=1; AL+hErHWtvpTo2Mh/Lr+pddLBfLSBtIOj3i3hWfPpN2KU0xivNGsIsuakQ6o4CnUa1kuU7jFhHNPBFyM5TN5PDrZbw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8BVECLK1h7pKk0CVaMmK1J6N61fiviFESdMnF0opi125EG7pmk
	3ThGzYdG0lMp1vCXvwk/oi5dSY+YGXUU6uKJrgnFXzzSlNoTXAroCCt1KKNHaIev8PIhRPFlsTx
	kQGhPdPloo2zIzACslKB745k2Rob1/qaDwNh5hXThaQ==
X-Gm-Gg: AZFdTZcdXwpgoBSMc8VBTluP0ZikaJHkkpcy3hAG0+UEQw3dzZxHXcI1lbRmidNW4cS
	E5bjfBq+SXFCE2OBBOKUxxupaV9qlHI1hGJMzHiby2NEH612vgd4LPKI3LnAqt0lvekU/9ciJy8
	BGbMSTFk3i7xjCrPtu2kgDQQkg9ZkLJeN7OFrEIYgTNM79hA+OdHt62BqVpjGrvQMOZKPQ/04f8
	BPqUOJo1LSs00YUvAM0jkJWoK/2jdtNUBAcjElHAH8mu8mkLWvvWtLUt1PfyvV2pb+AxJUJlN5w
	re1W5jIcBf2hLhMpu7gWZsECxYJStvapcoLrlmFXdk6tJtxbDRFVxkFrujO4Boj1fOoZiC8u03g
	35iksbuty7KRRDCx5xlgYxQ6cw77QbjNIaXcvhcPWU/BugvqDRrMUki5Z8kyTknqGFeYJ9Q==
X-Received: by 2002:a05:620a:1a09:b0:93f:22af:ccdc with SMTP id
 af79cd13be357-949b340223bmr7157805485a.4.1796219060398; Wed, 02 Dec 2026
 05:44:20 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202032044.1705331-1-ericcurtin17@gmail.com> <aw_jWZ_swp33wzh7@gremlin>
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
From: Eric Curtin <eric.curtin@docker.com>
Date: Wed, 2 Dec 2026 13:44:09 +0000
X-Gm-Features: Aa3M54oSStCtf0fr_ZCIJRFm-L9c-4-7fpSwYr_5KTl-ubkqjftmQXy5q7qEtfU
Message-ID: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Russell King <linux@armlinux.org.uk>, Samuel Holland <samuel.holland@sifive.com>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Gary Yang <gary.yang@cixtech.com>, Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:36=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> Obviously NAK to this, and everything you're doing. Stop.
>
> On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> > From: Eric Curtin <eric.curtin@docker.com>
> > The patches here convert RDMA drivers. They apply on top of the core se=
ries
> > [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independen=
t
>
> The 'core series' is you taking somebody's previously submitted work, fee=
ding it
> into an LLM and putting your name on it.

Could we avoid telling fibs please? The previous work is attributed
for, one of the
places is literally one line under where you left this comment? The
previous work, is
also 2 years old. At some point it should be ok for someone to pick up
and continue
working on a feature. We can safely assume I think, the intent for the
original work
was to iterate on it and get it into a mergeable state.

I'm hoping to first iterate on the original patchset from yesterday,
pausing this one.

>
> > of each other. Patches authored by Ryan Roberts come from his v1 [2],
> > updated for v7.4-rc5. The full tree is at:
> >   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
> >
> > Testing: allmodconfig with the option enabled builds cleanly on arm64
> > with all of these applied, and the defconfig kernel boots to userspace
> > with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> > this series is not otherwise exercised on hardware.
> >
> > Tool use: these conversions were prepared with an LLM coding assistant
> > (opencode with Claude Sonnet), driven by build errors and followed by a=
n
>
> Sonnet... *shakes head*.
>
> > automated review pass. I have not hand-audited every patch, so please
> > review with that in mind and tell me where you would prefer a different
> > approach for your subsystem.
>
> "Please donate your actual human time to stuff I got an LLM to do and do =
not
> understand."
>
> >
> >  .clang-format                                 |    807 +
>
> <... 12 MiB of text ...>
>
> Sigh.
>
> Please stop with this, you clearly haven't a clue what you're doing and w=
e're
> not interested in your faulty AI slop, thanks.
>
> --
> Cheers, Lorenzo
