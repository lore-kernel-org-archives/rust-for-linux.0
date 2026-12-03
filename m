Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301448;
	b=UqvSZJo8pdv6KVxyT9e0nQc9YL6SabLa40zuo8taNyynrQG2gp/NjNh/7sVLt85eNzxk
	 0sWlJwz95kSTUJlL3YB/+Dtp+obzv+0kUWQSzipcs7ef7eZgSqDA+GmMSIZm22/kw92F7
	 XzIBZrRBd+r78l09a2z5jk/3M/bkQhXCICXEwTfSBv47Dfsl9GFMP636DXMU5nWg9t22o
	 ye8gOyO6ivzeeWfZZd5HcKcaMODlYw39YfXAQByME80xlqiy/KNkoujhRqXWMrnEOagQD
	 Ak0qqsCyFYQNDnvZYKX+Z8ltjO/K6yLMiDPfimijdvER5Q3HAyvQmYE1YCzarDqdjsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301448;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-ZohoMailClient;
	bh=jFrGfylmw/Thzq4eOUyDDES0K/0yQq85IzcTb0z6yyM=;
	b=ve4Rn2/PmEycfmysltPUbZIEh9ukHMLsq7SyaUW76Bam0YWopaQLq7eUHBCs6lcOTdU9
	 Eba5oS2IKIC2A47YyM3PEdiMYTs966Q+tww+q1aiUaMLZqGjgS8n/7bJFZb+O0ipm3S6T
	 dp5Dg36Ae7APUXC9R7pogNmop3/ODFcSepRcsntRCF94tNKYs/nTlzj0V2EoXhPARDVk6
	 G9a+qf8I9OE0m4pRKiwghRm5IYPf+0YtuCkXQcE2VIxhoQjdPD2qJB3KmJUUL+e+gglTD
	 wtUg77jL1B8vr57jf277/IPqzGMI8hURnm2jSzESW46kgRekTdxHc6evfKib5oGbujQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=DymlSez4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABD2606A322;
	Thu,  3 Dec 2026 12:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DABD2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=DymlSez4
ARC-Seal: i=1; a=rsa-sha256; t=1796301420; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=MhtuDyxa/M+LZlKXWjkaeJGjhEVTnn/hv1Ie1bu+4k34yJ8ZTXQQ8oPDNkaOTUrWo7KZ+Bwq7rsIhsJkl/5v98gXvBg/Kio/bj6bzXKVdPwfMmqVV/REiA1aODq/iN/yEvYoHbXpVfMTt+N2mYLRgJ2+//RqsBBuf3UW0xF4JaY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796301420; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=jFrGfylmw/Thzq4eOUyDDES0K/0yQq85IzcTb0z6yyM=; 
	b=Ku6+SDj1kRa22ilGmRo0Hz7TqgJV4lz2IRVkYK30chHZDMROE+hOt7BqY4TVd7AlM3273TJfqIJ000pSZVgTB/fgsJa5VGvHVxPni6FAzn1RI326ZC0JO14REMyYwHiL/KA9AmHINx/PKScG2ykewPQHZ3jpUyCospevkXWzfzw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
	dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256; b=DymlSez4OrVsYxEfo1Rd9sUw8jS9TdKEi7Sv8lvGDj9MZep336REPWP85olJ2KCrD3xlabzGCbS3Dqgq3HcYgrQyevmPx+vrYv1rf4k/UVS8BNF4M/rwueKzJapip6hRpoTJ8EmgRdpSFjf7JTEe+rGWIIUUD5dV7RIr0eC7n2A=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=jFrGfylmw/Thzq4eOUyDDES0K/0yQq85IzcTb0z6yyM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179630141902414.026398955337072;
	Thu, 3 Dec 2026 04:36:59 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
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
Date: Thu, 3 Dec 2026 09:36:41 -0300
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
Message-Id: <41CFECBF-0115-42BB-9544-887D4263BFC7@collabora.com>
References: <20261130231950.955224-1-dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External

Hi folks,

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

I am actively trying to rebase our downstream work on this.

Please wait for a tested-by tag, it may or may not reveal something =
relevant.

=E2=80=94 Daniel=
