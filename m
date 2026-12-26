Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309172;
	b=ya4nARZJWUsLIpOjoezBLrp1qrFNlo7r6Gx2cMxeRGDAZR4Ow8bmcRu9PFEJ2yOyIJX4
	 428Zrt8YFSTx8DKSj8z5WxvYdHf5tWb/XmCwh+sR+/pDqqKnIizMEBdEuI3WK0fkxNFvs
	 dK8Pz2q0fGUz0PoLkBDZJEJleyOnzupebst0WW8pXidkr8RA073ksoDMvvJZLB7tzdn2t
	 2diodF5IL2kjXxYfjIeO6QiDqO4wktHJCJaMGvo4gByBGteHngYlkM3CdZ83WSevAEV4M
	 s9r6CRwC1F71bb8qQO8A3L2YtgT8j+KKXqdgzD7jUJCCYMTF0FyxrTZs4Dx2l0JVYOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1EmuZaK27bH+KSTz4NTv5EV9MDSbcwFv4LdklnrjXr0=;
	b=ZJIhUCsP+T49d1dKFVXfCmeDusr96zXtrxVLxZiMguDw6Bb9LhsLmxFZkMdluk8KgDR+
	 U1+g+kSgHl4P9tq5gKC8lZxFxKU16gSz+Sipd8AMVnYPuPkeDsChpxnGKLENDYJ3PV2kG
	 vZINyKZJAavo3ZcfAFSkhts2fh+tEPvDUn+BYjfuS86D2cyl9niN73bW87vQ4R4F5tJa8
	 pqwUjc8FKPDlnu5S6i+8hrh8uXjD3I4N3D8nr/0fxrFkgBrW6vGCnGWVnAvLEiYBKEI7o
	 xfHJ6J+4MitpKreqmnkWp61UYIWtesMxV+C0SrcGvFyPeIUnecvB2EyXZ2QjeJ+lvrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmWHBTFg;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C6A7606A31F
	for <rust-for-linux@vger.kernel.org>; Sat, 26 Dec 2026 18:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C6A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmWHBTFg
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c9138f7edso530471685a.1
        for <rust-for-linux@vger.kernel.org>; Sat, 26 Dec 2026 10:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309170; x=1798913970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1EmuZaK27bH+KSTz4NTv5EV9MDSbcwFv4LdklnrjXr0=;
        b=BmWHBTFgAtCS8bICBLPHswbn7jBNpM92BlwNEmEFnxb3EJ3GnwTyj5segqvlsdz2Mm
         i0HprKbePHk0VO0YQV1SQk3JBz8IOdvERWgfy+vF/KOBHD+YRx2Jr4jT79Gxe7Y1n2cz
         yl/l7/M76OqugIl9kzq5VYnIWZ+RQ62HHj0NfXvJwle62v1Du3y3Evb0nt8prqjhnvk5
         PfTaVPP8XJNpZ8mcT8CUER29TamwnTIaD6JEj9UeuCERLn+6S8/7cmchkkQCf07k5n+2
         6SxTR3lLRLC01aAqtfjmlDHpCjHoKE9iPS0SuCaDdPPaXWcVbf6YKzIqB2cxIiPH58yA
         HPWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309170; x=1798913970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1EmuZaK27bH+KSTz4NTv5EV9MDSbcwFv4LdklnrjXr0=;
        b=dLopI24jC8kN3BfC5b+eyDNBSNVeqbZjRgjyAsV9OZnFX8thbt9DwZsNJdAsZqSU8M
         0H/XKK6SJZWoxZ6ZqdQkanUqx6n26h0Tl4DmVGva2I7yAZvIdockB/RYV15YX3UKZqg9
         GtAXt4hTH4RyGV8/+HqQgkfwkUL0pPyLqGN3BmGkF6kFfH/ou81BrGJqPmgmusBcaeHk
         vf6GHHL+fvN/snKd4LrJ9JWtNvxW2GirB6wEYV0FKuIzh9AFTEbIfYtyQvmk25wzKLfn
         q0dv7G+R4jqF1MpowcUkvzOTUmrqtrz8NwENH4wJiBVO0hXGKpPxzegEMrWWorklf9hK
         aXHA==
X-Forwarded-Encrypted: i=1; AL+hErHoI8RC+mkQJPAd8nmb4+SG+SPG7QSxNwgN9xZkhHYCCxckxfFWStjrZPMsvxM72H0Cjn64kGCP1m/OhowV+w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqThWu9glVztWK20LHdezQ7Oa9DL2ONzVtDx4DWH1s/RSlnFfv
	uajo4G3HgrCHoFukJMdVobyn5v+d9E0f2nZeTdM+CGShZjF4sHPS0r2t
X-Gm-Gg: AZFdTZdQbZnJEBurrEulRgQcG9r1pciCy8nJNK97c79tjyNlVTh5g6myisM+vOeYKOX
	0TgwBfoG89XdOGfqvX2woEjXbQMnpqGY6+g1xAVFtHGYxLBUFkXGcfAEgqG2vFT9PGHIawkDZIX
	hXMIPEuVqF2YD11iNi7f1qjn+9tb3pyxCr96g7A8JmNE2HQURH66uWrO5eoJa/KprcYUq6f7wmE
	hMuA5nlhY96bmgvBjC7lhqJ+Mk5XkmIOulnrMMItfN3oXmyFdknRa5HH9MAn455ejm1vcYujeS6
	Rw3x8G/4/dUD5BWJQuDfYrg1D+WAYfn5syegK4bSyyc4nN6WluqqnkEa1AzN1p5N0ITw4oOQPCV
	Ux5CEjxLhKNacyBLUV6K/GACImdQKOKCenPnko4i3EePk4MBykK32/+AjyKD60xxMFwqO8F4E6N
	VC0Q+uxFnbM8ZJ2lmlY7umBUvcPxXxCL/TeUvV6Q7NkeWkhf4g9cxuN9Q80sjsFKK93oSI5ZWVn
	umK4ht55akRkXLACxrHPz2Q8PHm9eB3YUAvj325q3DnkC2MvUUPXq4qww3ALMJnfdOaDwYXxXV9
	4G2RGOyz3dhC4dJnBGAtLlXAZb28REh6HeEI4AhReLwDV4iBB6wbEtSoVBJoAAs6u77RDEceR9b
	VWcI5wRKdelwuy5id
X-Received: by 2002:a05:620a:a705:b0:949:73f3:843 with SMTP id af79cd13be357-9562c4db86cmr2075585285a.74.1798309170491;
        Sat, 26 Dec 2026 10:19:30 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm1611406485a.37.2026.12.26.10.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:19:30 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: kerem300yt@gmail.com
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	aliceryhl@google.com,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	da.gomez@kernel.org,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	gary@garyguo.net,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	lossin@kernel.org,
	ojeda@kernel.org,
	rust-for-linux@vger.kernel.org,
	tamird@kernel.org,
	tmgross@umich.edu,
	urezki@gmail.com,
	vbabka@kernel.org,
	willy@infradead.org,
	work@onurozkan.dev
Subject: Re: [PATCH 1/2] rust: alloc: preserve FOREIGN_ALIGN for boxed ZSTs
Date: Sat, 26 Dec 2026 13:18:30 -0500
Message-ID: <20261226181830.1238659-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226143943.1806-1-kerem300yt@gmail.com>
References: <20261226143943.1806-1-kerem300yt@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Kerem,

Thanks for working on this!

Just a heads-up that Nicolas has already submitted a patch addressing
this issue [1]. It might be worth coordinating the two approaches.

[1] https://lore.kernel.org/r/6b26d062.fc9e4c51.348578.f035@mx.google.com

Georgios
