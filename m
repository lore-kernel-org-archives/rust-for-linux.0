Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797904620;
	b=mn/meALRRez1oeR8DydpaNn5XlqNF7LIcl1xgNsgm5DZCFbD0g6bmxUyaXOGGNskF8Zx
	 0rTj8coOd5Cn0gJCxeytyrCLX2ATxVoi1IjV0RoWM74ZlAKxCHyynIphA01T9TKdqzLz9
	 csAqbjjFybliEMUs5K0kBn7XsVjoC1qB0v8NvZp7MRPFWNzCHNrAzsH129gJq48gmuz4k
	 S0YrUVv6FibdJ4xZVTWqwSNaep0kHQXkKPskwSJWA7N3eC57K9Pbgu0tVMYxDQK/8FMAk
	 prt67QX6eSXem61/gGQWOns8FsOr3EBbn5jwpQkJ7D5j69lGGSTbh/VE20U5Of7ZiNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=TExJg9KX1Y9xajlEsa6s7iSfNYNR729u2G220swyovY=;
	b=hj4nO7edvd6j+0ZsBN3TE60Ad//0N8DDVjidRCRlJFq9RPJiXLfSJ2YcP2ZVc6zMYGJX
	 si8Ms+zTMsiuptlTeaDqhb1J79+qPicQbCGR5PpFefm/mdVZevKVu0RLeTNpNhG1iQtfJ
	 ISsG2k5DWmmgJTIEEZaoS5Je1EcUCIXNVzWrwMoKGHvuuly3H3/1tBdEvzyjydCM21ipD
	 fS2UC8/jsKz3sOKD1GS/f+eQnt461sCVlaS8B0htyr1n3vkOI7kSktXgrPblcxuv7Bvwq
	 XIJea10X7HVJAXHZQcOCWemc77FVyJ1VPoxkwRKEzj/i+okCcHVBW2UOOcvUL3bp32g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lMUO/k27";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5713C606A33E
	for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 01:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5713C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMUO/k27
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so2963061fa.3
        for <rust-for-linux@vger.kernel.org>; Mon, 21 Dec 2026 17:57:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797904618; cv=none;
        d=google.com; s=arc-20260327;
        b=Lo2uidOp8Bi9wnfPHeeC/5HlZgvlEuAwB3D3ZPSAWSizwN+bGmJoi19K7Ojh45TfP/
         9qzRbgSGyJD/lIdM7kX2AqDMuccn8BYfbH+W/djlXdGcfVn4izOgJxizAs7H/rBq+GFG
         f0NO597y/Z6LW4wTWYklun1TLvpflX4Z2EgkMdJH9W/Hb5A2SPDIxg+WpG9aIgp4K0ed
         uEAqjYnBsvR+7xclccyhCzliTl1ofghZZsDO9XgJ1jYfNcXZXGU/Ce6hm0mBNRmgUJFQ
         wrNci6fFdU6x3HbNn535xL+VIJX61R+Re1p8c+T6z8EPhZx8sTLIJAbutVfM73BjDt/7
         e2PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TExJg9KX1Y9xajlEsa6s7iSfNYNR729u2G220swyovY=;
        fh=9yXZN5mAX1TI9EMyfJaGsYhZvKbsqahvlDt4hmFBblY=;
        b=XUE17BSyXI1ZxxOnBnfaFvzmNpFonJil59rEQ+khwnozZmSHCKftakd8Ym3mKu2w0W
         0ChNXc0xOI8L9Xv2+/+F3ktTj484ao/ZLrCZ9IJbb8SSXLKWlSk0qvFf4Vukv2F/2Nei
         sN8N2cIhuF9YRQLQ/pzre/BPpGMvjrAsZCpoBYy0aG/Pb9NISq5ISTIAeuSggFUS3ktE
         H3UgNG+9fY0GuAv/OQxeu5T+LHQZUUB1C2ijZ4uTf9vnzTDw7dIN0pzz2xiYhBMprc7d
         aN/AuSH0dcDHuIl3NLAZcLyDCVorO4lbUhy9nXQiodRMWeyim0kQovLzrFvcby/WY2/z
         fTpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904618; x=1798509418; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TExJg9KX1Y9xajlEsa6s7iSfNYNR729u2G220swyovY=;
        b=lMUO/k277H64/FleblYqpNtBDBphnFiDl4yx0cizs7qRDmCtcXuoClNKOiMT03qXlj
         mSV4xCdtUnamyC4+HnhsIyszfHNioD9Lx/oLBA/VNsBTK6saVYT398/llzbxf6R+5Z+6
         xNds6TZxJi9eKZIOEYnHZWpfqo5BhwVT7NzAg8d9aTj/7Ycqt7C8cUG1Cd0E9Ia6JSRE
         EeDip1zIo02POhm9OnoMlgziK8B/Dgl4nz5dEdtjr1xJnNjzdSoyx9qKLZtYd4a90gYW
         7XQ1aToRU4DmCFl0hozmjk75wRVxN5okjHlC+eiANyiNNFLUAQwwA2y96ZSBIFDA4IhA
         UgPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904618; x=1798509418;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TExJg9KX1Y9xajlEsa6s7iSfNYNR729u2G220swyovY=;
        b=sZ7b0Uy2jnPPOr1fqTFzx+Eu6UUMkiwOAysAb8Y7ksbuYd90PhA8A4oLLj2TT8zN3g
         8p+NHoeXjwYNRi8aajzOcglRxX2osHnvyp5ljBMW4hGdDfpx9PVK2gbUedmzDbLEdmE1
         ZVXJhwUP3bXqd3ssdXO/8BxuXPLGNzjNs80+LBLhD1acXo+dx0IoIB966eKjOHWHDNQS
         A2v4eSakwaifuwY/te3V39Yan33sNnavKjX8zSr0VSN8Su2plFOLzDHDArM3GGMnOUJu
         KD4bVEYqKcfwl0KrXCcYKlVpBaGSyxxmC2aTjwgN3DiwVBU8r7LbpM8g8bqR/6XrxU7W
         N8dg==
X-Forwarded-Encrypted: i=1; AL+hErEYB33dNdLUwUNDkDXF3DSB/If/oZYW+uHhyCmlrkTO0ylh3VY1Vb5+FcuyW/3nDwnmAWEMY/E3r6N1SZLnvA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHVsuDz5hvxd39OSd5U2wZHqpj6puzgYpKKf4CWROEooylkGcad
	R0DAXqMI8xC+E+okAv1OVJMQwhUHsMGTS+dcE/Yzb6rtqzOO99VSrvDF21azT8KlIrQs7coj7c1
	yWm3yBPx1iT1FKOhvinstGTKcHI/KUV8=
X-Gm-Gg: AZFdTZfRo1v8ZpC/tnc6sIvsj+vEI9xjL//mcU1GsUz5UvXs/38QxZ48MmIAuvOqGT6
	dNlsyUUZj/ZZm+Gix7FGIn1kAdmLRZEK1pOgpN3a+Eb1jggc56lMNqjlsIWsSexAclJXz15ifUv
	pAFe2UAq/U3MGJgX5cbNrhTOBYNPz5c6mC5Nn6znAPCVfgJbYP55af92/96gc5irWM+/705k/uk
	j8TiJe9MaMdk6RoKOu2vDi5JsjrfVhj0p2Gwd/6B2TPWhcxEEw8AB6Wf4jven24E3DHiFheSWZh
	3N8BXgqAxikmN/tGG1Qdyi0f3Qh1fGgyReQ2saxQo3EAIzrnGPi1X0cVzfS6DPjv3NFilxxgJRi
	MoR1SHyHCquZ/YK5NhbG2erea1DdbFXVlNQwoGmeVIaNXbR7TMDxxsH2w84LwsNsKyb8f6z4QEy
	z4iUF9HsIBbBX4n9qg2kJ08zX/6s8oCVmuoSA2
X-Received: by 2002:a05:651c:1613:b0:3c0:dd7f:8a0c with SMTP id
 38308e7fff4ca-3c254e04dcdmr1388491fa.10.1797904618150; Mon, 21 Dec 2026
 17:56:58 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Mon, 21 Dec 2026 20:56:47 -0500
X-Gm-Features: Aa3M54oYGvFjuQ3lpcBs6l63NuHtoV1Qwgc7H4q2eMLRPoBKKWT02pY6fT8PMkM
Message-ID: <CAESH5oc_rVt6LBOiY1-C-06B2=h54zVCX7KP1-mSeWGD=a91QQ@mail.gmail.com>
Subject: [BUG] rust: opp: duplicate OPP insertion can cause a use-after-free
To: nm@ti.com, Stephen Boyd <sboyd@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, vireshk@kernel.org
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

The Rust OPP abstraction assumes that a successful call to
dev_pm_opp_add_dynamic() creates a new OPP.

However, dev_pm_opp_add_dynamic() also returns success for an
identical, already available OPP without acquiring an additional
reference to it.

Consequently, Data::add_opp() can create multiple owning tokens
for the same OPP. Dropping these tokens can prematurely free
the OPP while an ARef<OPP> still exists.

On 7.1.0-rc4 (287afdc7671a), I reproduced a KASAN slab-use-after-free
through safe Rust using the following sequence on a PCI device
with no existing OPP table:

    let freq = Hertz(1_000_000);
    let volt = MicroVolt(1_000_000);

    let first = Data::new(freq, volt, 0, false).add_opp(dev)?;
    let second = Data::new(freq, volt, 0, false).add_opp(dev)?;

    let table = Table::from_dev(dev)?;
    let opp = table.opp_from_freq(
        freq, Some(true), None, SearchType::Exact
    )?;

    drop(first);
    drop(second);

    pr_info!("Frequency: {:?}\n", opp.freq(None));

KASAN reports:
    BUG: KASAN: slab-use-after-free in dev_pm_opp_get_freq_indexed
    Read of size 8

Dropping the remaining ARef<OPP> also triggers a reference count
underflow warning.

I wanted to report this finding, although I have not yet identified
an appropriate fix.

Best,
Georgios
