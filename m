Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797979194;
	b=tThYdrI5vX0Ecbo9CiarqK1QHc0DqA0nTi9UbijQwezT2nl+ri6JND6WqjLnCUakafNe
	 uZoPU9AyDt4rY1hA+CTMh8J1UckjtBJa45sknZ02zHTMsfU+3/1BvDW9wRqOT/t0TLNaX
	 MEp4ZFCzvOut538dQ2he2htU3s2MRr6TIgiUWQQdTbLocdMU319j65/gLDPrX380miWGq
	 7nSE4647EbmA5vdRZtqGjzIiMjvrYbHOitN4Qpdu2G/ScShQayxaSnvfwdTee5RIlefEi
	 54d3IMg9n1/JveR/wSZ+apzktq8Gs8mlS4pt/J8KsG+/HbjpRiqGEMwQTZvCh246XOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=TWVeaEaOHeJqpIBEu+ZjXiRHUlUkgTt0+qzwGzpTSoA=;
	b=gs2zg4QLeqLJiYWKknBRII6m5NsWzHbZCZhnuWaHycsl2ha6NzAxzEJj4PwaSTVT6yev
	 cFulBy3heJoteQ6yILGxd/Xb7RFgZ6Mem4frgwaiy0FlPzozV2uIhgQHxiLrEQrPL4mIz
	 yzq1h6ZbWatZrQKNAf58JqZAMkd5lEtZXZFdUgWRHHzHYpU19+gsnE8KcYB9vpMKdTE6u
	 yPmKvwUn7GOyLs3IrmlBp7AyDJdpqF3/cTTx4IlA34cDDCbjt16LX/KrtfARfWvIKIWlv
	 4ak+LHv7q7K7RfLcKI78rQW77oNlQrnRVVV+XU3dACz9FnKsIi8FBil+7pzjtR91CMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwsMtCdH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DCE606A334
	for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 22:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2DCE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwsMtCdH
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3c344338b16so6179901fa.0
        for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 14:39:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797979192; cv=none;
        d=google.com; s=arc-20260327;
        b=YSFvrdJ1uCoiWjAWIFJRVSdLNkYOs0ChOttDpcvVeqPDu2Y/RzLOTpbAACASjhsDJh
         IP1LvYeCmKtaN9Rl0ayJ/mvux7oQvwE98DuNESvaxMItIvJz7hEVXV/FVTQu9TEFlLmm
         hE3Rus0NMxfdCtm9GWgaNzhve6/75LcJSDWvCXGDxXTNvgUgJ+rweh88gkVYJrBeD618
         aVoShM/fQiQT87a0fx3cKWw34gE0qwYE/xYxciyyKBYYosQZhKLT4yxmuxf9EFYyfmJK
         Gg4asTdjCssNeCZHJZmOC/GgScnpyj54iopO7cOlFEcyWDgU7PyFKQ+NuFFrzJeMgewu
         gPSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TWVeaEaOHeJqpIBEu+ZjXiRHUlUkgTt0+qzwGzpTSoA=;
        fh=jHKcUwecVUZyWj1E/Xo8mP2FoYo0JtZoYE/eu+Tdu0w=;
        b=oTOzwTEKqBin5Ftl0lnNxAGZdky/s/mBsteNFNwjM++Uv0sSpZq8k0B8OcTDw044+d
         RfIxMzQwNeq1WdPnAO011q1t0JBrUL7p/QfO3r4DRESL9krJTpeiVgFBiIF7Jz9rbyhM
         wGupUUf2wSv4Z1t13E2a6e3fUbDWJgay71xmf4AvdHMqBYqJbS5qnulN8dMVx6E/8zg0
         bpzj2dvOpXZtoUd7I8Vk12jdIwqEs3VIaSRnA+DrXrzmam8c+M2hZA7/6zJYkxBwwQmG
         ZkELUEBTI7IYMahilOBeD6eR+FfeD6kExa0B+X0nRwRNISVXC8baCOdpMin6J6IGyXG8
         Vo4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797979192; x=1798583992; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TWVeaEaOHeJqpIBEu+ZjXiRHUlUkgTt0+qzwGzpTSoA=;
        b=nwsMtCdHzX58hfJgPJb5yHeSGHb5C9cnaEjL/6JdEvWHEucb5pw7vQqQXK10I9JOCR
         t6PDGQPqR+uf6VwRgC8tU4faamyyZ/Tad1GWTKkoauSpHcALZ2181t/LeJ9rEa83n2/7
         DdeL8TKd14ADu+oSUJB/j+hs+Y9Gnn2F6Ed52w05EEcUCZDsgFRuW49FsF85CL1jaZBy
         hF+lamAcCRVVgIghyNUySlcuVYQMrUWyUHZ40eKnzdPg8UV/kjfmFspExvu8sxEA2b95
         J7iKNNBX8/e7S1YSwZKIeDBaCbjbfahlTtIfHK4SWjllPZ9dwZw/ZNdgTPkO1sss3wvO
         Ejnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979192; x=1798583992;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TWVeaEaOHeJqpIBEu+ZjXiRHUlUkgTt0+qzwGzpTSoA=;
        b=jQdT3lSU2UKxbAw2MUtXJf724ryydHrZGIFOsN61MB7K6M3RMOVPG9oLq7tMU1JPVs
         1FH1oauDwqsa/5FWHB5TnFvW5+Op1cNP5CzK4hxQG4YpjEtGAveciBjDX2Ef5xnu+kJS
         rj7igbAatsmxNOYmifY4zT9ZwtEvMEEIEis+IbPQD6MDn8vuWchMw1EHOCzp1pb7nctC
         Lf7P4+6rQUZ/0yVzxVi64WWPdeuF22VBaPBzsATQuvlwXbcWINgspM/k0E0eo/pRCw70
         4bUHoLwij3G+yoLbIkCYlLKq23t9uvjxMCG74YbjiI4HQL21ehnj1u05oZVjv4yEGblv
         xguA==
X-Forwarded-Encrypted: i=1; AL+hErHJ6lAXX67w4WUuxr5Es6FxgQ1qeJogzZmv4/SXDeIIqiRoX5Zys5w/+9anHHUm3o7EJrlvfl/sOahSM60fzg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7m1cjg8zHwywd7GTQ+KaAgdO06PZBR3Gp3ULvnGtsar9ihvKV
	zS3nnhWJG59d1TWjULVYUDYC0R4+ioM03aebGNhObx2I+8g8n+8fuo9g4n1iGE/5g3J7t63P/45
	FKQPi7C2nJVeFlGw1Hl7EHDWsxXSyBfw=
X-Gm-Gg: AZFdTZfdH4CtIu5p0Fy4L5FeKN28hJ+4hAF7CBifC5pIvrh9rGFUMG48JjOHTAgs/c2
	yatBXJMjps1D/gV6dcQMSaXGp4X/+GuNa5HQNJBoq3iBd5oZ2Nsd86r2gdYcPpj2PxdkTg9cdnr
	kxn179xEKIpWk1kANTE0iR78FGMg4uUVTLmSpKrZECX93R2lzEYKvsDjMR/muHNWBPnNTLzwCcm
	2L1qhbLaCpGwUJwj7can0xhjQMGtsixj3CAkk5EuSXZd+oIFmXsSI4rx5IcG6Oo4GdNHFLMzdLS
	tfwbLHX8wFrVxIHa/A8XerlPpoCfiWEuWqjCf/u2b5Scq2/ElSlZYFGyGs2sfF1zd2bI7T9ZVHQ
	tnNA04ryqbQ56tVQ1nA6e4BlGC5wZ0eWZV+LCiRHb15gZXIo6S/4Z71yKLIuYqfDPrqaiw1Ma8R
	tAmHAJaxRkm/l9VYok
X-Received: by 2002:a2e:9a09:0:b0:3ab:40b1:c4a4 with SMTP id
 38308e7fff4ca-3c1eff08f1bmr9599841fa.14.1797979191633; Tue, 22 Dec 2026
 14:39:51 -0800 (PST)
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
Date: Tue, 22 Dec 2026 17:39:40 -0500
X-Gm-Features: Aa3M54onyJPWMhpubpqBGXYqLCni85aZzcPGuTqDco5wG7xvZxX66a7WwZHSUTw
Message-ID: <CAESH5oeS0WSrahYDAOPRg_CQ9Y6mseUODpyPhG_izHPiOfFR1Q@mail.gmail.com>
Subject: [BUG] rust: device: renaming can invalidate Device::name() references
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: ttabi@nvidia.com, driver-core@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

Device::name() assumes that the returned string remains valid for
the lifetime of the device. However, kobject_rename() replaces the
device name and frees the previous allocation.

On 7.1-rc4 (287afdc7671a), I reproduced a KASAN slab-use-after-free
by accessing the reference returned by Device::name() after
renaming a network interface using ip link, while holding a
reference to the device.

The issue remains present on 7.4 (c912c0c963de), where the only
in-tree caller I found is in drivers/gpu/nova-core/gsp.rs.

Would making Device::name() unsafe and adapting the Nova caller
be an appropriate fix? The safety requirement would be that the
device name remains valid and unchanged for the lifetime of the
returned reference. As far as I can tell, Nova operates on a PCI
device whose name does not change while the device is bound.

Best,
Georgios
