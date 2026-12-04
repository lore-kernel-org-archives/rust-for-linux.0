Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796416542;
	b=M/+0NGpBeK/0qHMPARy4RSnXArIv94FBbyMKZleUpz5134cmZfqZ2b1D6nbKAJ2EZ9bM
	 twXNoXszYQ+o9/4i4pFlXws2y9IY+aZCDxayMSa6JdjTU05/5Dmx34l9oUkujymGPzrO2
	 Qc40w+Bh1xSRWOpVssS00d2jrm5uiShqwwVK3gE2DENBoQeXhPUrHdGZFAsNVwLFLkM41
	 8IGpsT5jyxcEN/ygDJUL80YVppWmQB/yXoJHeerK/gJdb+ZRFBMH7jkzh+ipbJhhTEs+5
	 6Iev3DxkmwRRf2RPTejPpx7FAKVjVCdSaFw+VzXtZu07tXsKzHkXSKjLuDkO1wxsEgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416542;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-ZohoMailClient;
	bh=ZuSWI+FbN8UQsytynEhM89A6RcSj0i9GRsUHdQgi7R8=;
	b=2WPaTlqMe6UgdAyYHwtyW6D1kbNL4aASU8RDtCh7wYvwqj6sXse5Div9ya5Ez77JIhdO
	 T/OHSxwV+Sytm/xcAPRn3caku2281gaZHlG9Qps/OBKVx+RMFMa9FIaA0tJulLeE4mgEy
	 KZrUg74kfwJkWoHcWBc/Sk6DonaadHCTb/y5W3gRdBjMNHJr9OJhP/LRoBautR3PyN0Qa
	 cBnijhhZPem8i1hUm+1LkGS153disd4SjqHwqc8FGCyP45XOdFHtLZG8LwiiNSGprcdW2
	 meZYEdiT2fbPuUCQKcQbynWzMiP4/Y9RSVXz+bqTm5QLkuno0QrTtBjVJpYSruD1zqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=dBrOOmuZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F6C606A687;
	Fri,  4 Dec 2026 20:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F6C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=dBrOOmuZ
ARC-Seal: i=1; a=rsa-sha256; t=1796416518; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=mhQjxgssoYB3Zc8tHM5duyBBPaNii28jjjvM3lXxM/G111mCSeZvzTATqNThGaX/YI/q5YwftJM1PZ8HB57XJKOQk5Yk1qTbd0eSNPQZ/nMe/2+XLok6pn9OefFiwf//ONLaEiFh1K9YZ0b8GYsvhCaFt6hadQh4Ws/8UGGfTXc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796416518; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ZuSWI+FbN8UQsytynEhM89A6RcSj0i9GRsUHdQgi7R8=; 
	b=YKYu3jt0VXGxC1V5+Bki59PuLsyoBdyvMo1TCALMECpKbvjY/INyl1Gs8O80FrzmsjifD16yqbwu2mmWWp8EToOayT6HzhOHaeKtSHeHV8jnkkdA5NhuRLK4nI2Lu+BunCSTh0wH/Zek8Mah0jgcAjudzQ4cDzbejNRTf6Sp1VE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
	dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256; b=dBrOOmuZa/nNjB/Rol4a+xGEtxArOjpq/yTInTyom47NhFk9ph+hA2s3s7nY0Duu0BKolstkWE4+nQUFoZF+8x48UTEIrmf8YUmMqdLHCf7K7UT8QAOwJkx8NsbXEVR9X9a85o+Z0X0AYkkXLx8kA/AAyBHeZ/dJaggjSXRBmzw=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=ZuSWI+FbN8UQsytynEhM89A6RcSj0i9GRsUHdQgi7R8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796416516523197.20335998746998;
	Fri, 4 Dec 2026 12:35:16 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 0/3] drm/tyr: use pin-init self-referential support
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <20261130231950.955224-1-dakr@kernel.org>
Date: Fri, 4 Dec 2026 17:34:59 -0300
Cc: aliceryhl@google.com,
 airlied@gmail.com,
 simona@ffwll.ch,
 lossin@kernel.org,
 gary@garyguo.net,
 ojeda@kernel.org,
 boqun@kernel.org,
 bjorn3_gh@protonmail.com,
 a.hindborg@kernel.org,
 tmgross@umich.edu,
 tamird@kernel.org,
 acourbot@nvidia.com,
 work@onurozkan.dev,
 dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <4A20ABD0-3C29-4EB2-BD92-030914C3A07D@collabora.com>
References: <20261130231950.955224-1-dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External



> On 30 Nov 2026, at 20:19, Danilo Krummrich <dakr@kernel.org> wrote:
>=20
> This series uses pin-init's self-referential support to replace Arcs =
for
> resources whose lifetimes are bounded by their owners.
>=20
> It also cleans up lifetime names and simplifies firmware loading =
cleanup with
> ScopeGuard.
>=20
> Changes in v2:
> - Use generic names for covariant lifetime parameters and resource =
names
>  for invariant ones.
> - Include VmAsData, GpuVmData, the VM operation types and =
PtUpdateContext
>  in the lifetime cleanup.
> - Drop the pin-init lint suppression patch and temporarily allow
>  clippy::multiple_bound_locations in Tyr instead.
>=20
> Danilo Krummrich (3):
>  drm/tyr: clarify resource lifetime names
>  drm/tyr: use pin-init self-referential support
>  drm/tyr: use ScopeGuard for firmware loading cleanup
>=20
> drivers/gpu/drm/tyr/driver.rs            |  38 +++--
> drivers/gpu/drm/tyr/fw.rs                | 151 +++++++++----------
> drivers/gpu/drm/tyr/gem.rs               |  15 +-
> drivers/gpu/drm/tyr/mmu.rs               |  56 ++++----
> drivers/gpu/drm/tyr/mmu/address_space.rs |  54 +++----
> drivers/gpu/drm/tyr/tyr.rs               |   5 +
> drivers/gpu/drm/tyr/vm.rs                | 175 +++++++++++------------
> 7 files changed, 247 insertions(+), 247 deletions(-)
>=20
>=20
> base-commit: abfb640b2374e26de8ff81d488c39d8254db538e
> --=20
> 2.56.1
>=20

For the whole series,

Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Tested-by: Daniel Almeida <daniel.almeida@collabora.com>


