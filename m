Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294868;
	b=2UINv46sfNTHAcNfYVRiKr1SJmXcYLT5jAwL5vZUSBJDAYnZX8CuU9J7w6CQXNnsYz8Q
	 r4+VMHrkuzDrjd43wqGjzkOf+ndwj3hrl6MCkOYAMjjGH5H5ELObUZ9oqcFVIGvEcFwAx
	 ivynEBGl1ScwZ+CmZ0cg0mUo0LFvX+CSjpfhZIHiRnoNOhpqx6SPj2O1qn/gwxwyWEp1I
	 Ck4koVy82rOnMpV00RGuawVyFQ8hY3Bn1uL9K31EQCF7vgU/ID/wgX++SR+26+Ha6l0VL
	 qAVtZyaM6uUaaTNMk9dpsFVKKmWId/soem3Ay8ydDRqXvYF9+BxB3Y6fjHMdfgxchAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RJ2SDGnOD1FNa5DXdDSIVE4iSceGLeSclly/ICVhWbY=;
	b=RUAySuka+N0Ei/DNJarPOUOHrIbYaH2Mdr9ogJmM3FdXEWLAXqKhd+hMQ3PHFdpk6VLf
	 ROF+90Wj4kzzCXqQW8cKiMTWMUxzFCgG3wpCsJewURvyhVPElzrFx1y9cjS0CZNM30EVa
	 e0Ydvn8WrOdc2MFbtFzxqnVbXmjiTjrlWIppmfhIzgyzm0CypOayvAQM+8LDccyrZfITc
	 MmPyYqi5lYQqz/FbTli8DGlRA0uDUE50fpwbtA1CzbZNBpaXvAGfHHylLJuAY7n7a4n0a
	 H+MAPVIfNJJlFUGxlVG1vT3P7GxyuuRE/pEINVtDwTwLO8YmBPHJJcUXg1A2hcahq2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=asJ2zTan;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EB6606A322
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 10:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15EB6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=asJ2zTan
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so8754695f8f.1
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 02:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796294866; x=1796899666; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RJ2SDGnOD1FNa5DXdDSIVE4iSceGLeSclly/ICVhWbY=;
        b=asJ2zTans0wnlxy2GCSx8eocqaxmjd2TK3Sl+edfap34RY7W2iFBj2tFcvtR6Cwdcw
         4A/f5vJc84mdmZIfiQd7XHWuU59PxnZn293ktvht3rxRcSQ3GHWv4+3RO/7a1JbWzamM
         n2GGAE5oGBiUhU4djSwE/dbAz5DqwX4Ui4pqO/ZeGdE3FkkhS38c6x/VmUx+PbKbnnGN
         u8eLbm5Nv5k22hpOIqe74PHZKzBICQQLFxDrO5cHuV74SLQdbBxi1bTXWixvzYvnVMwC
         kbaGtOoZLM7Bny4wO6L5UHpQu9Ix+jj69tVOddAruYiOxyq3Uk/G6Jn/kK8MsPhPVeB1
         tCEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294866; x=1796899666;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJ2SDGnOD1FNa5DXdDSIVE4iSceGLeSclly/ICVhWbY=;
        b=tU+aulUZZ4mFf/TWyAUOepXS784+7+QCEBrWiZAKOF1M5tg76P3RaVeGwErGs7raym
         YsUAOhLfx6JWZyrkcExwF6M2bJao64Etjb+IR+i1hXHfkYLYk/J2ogIb1Uc2neFRl4U/
         5Z1Asknh1EcTOJLts4QmyPQLjzWWSoDAfGEDk2TsYMxisg9lh54DG+FgBhRmKp7LAktd
         YXuQXkwWkHf3Y6J1in/phKvHhonCjgwuvTxs/kFFWxQglUyk50QfNA5mKcKHafgg057N
         A3NzpyhDKxn/xlTQvFCxUgWFRbaD6q7KACI2aTHam/wq8pjIAm6zxICQV6kzyZN5/UAz
         rgpA==
X-Forwarded-Encrypted: i=1; AL+hErEXDlLF8YXBKGj2ZyZzq+9TPTQA9o6IDTD3Z8u9WaHkTsRBgVfIb7pTUlniL79Dg2Woy9sAeR0o5EPomPjTbQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9e7zrxdlzyLUjiP43izMgcRZJyZddIx1h8onui3vLXv5kHsTdq
	XG+fqohVQqNbTWpIxfsx52Z15YnXfgPPDkYcuW1xPS+8g/YqeZOarm/H4UfHwl9JM93tqZVK++s
	yqEykXk+7TsymqX8l0g==
X-Received: from wmim7.prod.google.com ([2002:a7b:cb87:0:b0:4a1:cf4b:72c2])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b0e:b0:4a1:efba:511 with SMTP id 5b1f17b1804b1-4bb8882508emr895885155e9.35.1796294866102;
 Thu, 03 Dec 2026 02:47:46 -0800 (PST)
Date: Thu,  3 Dec 2026 10:47:44 +0000
In-Reply-To: <20261130231950.955224-4-dakr@kernel.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130231950.955224-1-dakr@kernel.org> <20261130231950.955224-4-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203104744.2360120-1-aliceryhl@google.com>
Subject: Re: [PATCH v2 3/3] drm/tyr: use ScopeGuard for firmware loading cleanup
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>, daniel.almeida@collabora.com, airlied@gmail.com, 
	simona@ffwll.ch, lossin@kernel.org, gary@garyguo.net, ojeda@kernel.org, 
	boqun@kernel.org, bjorn3_gh@protonmail.com, a.hindborg@kernel.org, 
	tmgross@umich.edu, tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 01, 2026 at 12:19:37AM +0100, Danilo Krummrich wrote:
> Use ScopeGuard to call vm.kill() when firmware section loading fails.
> Dismiss it on success, replacing the nested closure and explicit error
> check.
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
