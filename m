Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796081068;
	b=VohBMPocypxBmbVMugGfFIvnKASR4dN9UKCX5hPY60OtoguGjRVMPKshB2N7pSO8ilrx
	 CbEqbeqyZnTh7WkfTfMKcjDqC4VCwtQI26QwF4V0/kweB1PhiRtmVI0C3+ze3UpHNGNsD
	 a6giz/4WHrZmBB3W41Gna5ubYThDDMDlsI1eo46vO+QGmQuZtZ9Puynap6svyStBotvS3
	 dymLD51lvjr6E3dBLgq64P9CqlogcynjJWV4iJ6NQOuzgITxJOhHqe8DWOM6HAI2Fe23r
	 4BTeqojNK2h7IIyiM7kYROSGpkUfBEGEKnNFhLNSzrMqrd76LKXFAr4AaVnDXB/eE6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081068;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-ZohoMailClient;
	bh=UaV/w1/xxHkz1q2Hyvs55pjBqR3TkUpYcSbik5HQabc=;
	b=Bwk+6434+NvNZTWOlbW7FfAEymYj1XFJzkEC5YlTs1p9fEDd0HQBLi/JY22jCyo2ZGHE
	 s851tlVNsiRfkAKM6xw+ukKNCKHsbQHcPixIDdmsphQVIs8upp1GwtRuADrsAm7M7gG+B
	 yegaV2B6DBTzNzyEnW23zBOm/EPRtx0j4kxNXHYo1ltE8NLiimL60u0vLop3uZdMAL7OT
	 672qeROuRvmYfPAvYvQSOKQ8E9KJQPqoF2a1+1L6kt+7+sD1rtz7IfBdM7z64f6rQ5kiL
	 uxT9SoXdt3eq4ZicfJbjdeiEFeLf2rFsthXhXl9FWddEJeBetxgoqU9CbPGKo4+YWcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b="VvZWFAN/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FA9606A31A;
	Mon, 30 Nov 2026 23:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1FA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=VvZWFAN/
ARC-Seal: i=1; a=rsa-sha256; t=1796081038; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=WM+MGjmFj8SfnOzBqd1s54F1Ospok7VO0FqUQclGBCBkcnI2UlWZPhsxFT0no52Y27QKg2t54jyaq34otZB3CCt8atNdrA92q5yGaAsWeDyjwgWsFvDAdvs+pt1sLj2zZuiNfH3nY578uwIhbwFspilrFQMOo8dLK5XWNivtKus=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796081038; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=UaV/w1/xxHkz1q2Hyvs55pjBqR3TkUpYcSbik5HQabc=; 
	b=YFl8+SH0rUruU5EQnTOo+bPmZOtnR/hUeMfzXE02RFpzyztogOyrX7KOOJUtlqp8lhioUq3HlK6YHSP7zSuVQBcRFomacr0MDUzqf2V6ChNKPbg3oIvbWI8iLZRmjtelzWpauZTVgn2fRE3UD45kbDt0W/WVCV10f6Hv2NQthwY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
	dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256; b=VvZWFAN/awvUazaK7nl5AmBuhmgV/T+0zI96wnTgECYHxhlUii0405oHNGnSalu6SnyDwilKqIsGE+DGIQAhv0t8nAYtOxQ+7WnL8CpQzZHpoAkFt4/8asF5YHhvBWgyv+SqIgpI4OQ5xrZmoKQMDo+7b0+eA2kPOAL7SaZta0M=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=UaV/w1/xxHkz1q2Hyvs55pjBqR3TkUpYcSbik5HQabc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796081036515937.069073806157;
	Mon, 30 Nov 2026 15:23:56 -0800 (PST)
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
Subject: Re: [PATCH 0/4] drm/tyr: use pin-init self-referential support
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <DN8XEIW6QENV.2NPH2JKJNS4KY@kernel.org>
Date: Mon, 30 Nov 2026 20:23:31 -0300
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
Message-Id: <05936DC8-AEA1-4DF5-ACF3-82CA0E7785C2@collabora.com>
References: <20261118233727.3147222-1-dakr@kernel.org>
 <084F476A-BD3F-4FAA-B47C-E875B542AA1B@collabora.com>
 <DN2ZFO94BZMF.2XTCCKEUDLZSB@kernel.org>
 <BF029262-22D0-41EB-884B-8C64C6BAEBB8@collabora.com>
 <DN8XEIW6QENV.2NPH2JKJNS4KY@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External

Hi Danilo,

> On 30 Nov 2026, at 20:15, Danilo Krummrich <dakr@kernel.org> wrote:
>=20
> On Wed Nov 25, 2026 at 12:03 AM CET, Daniel Almeida wrote:
>> You're saying this is possible under the code you're proposing? =
Because at
>> first glance this looks like a shortening of 'iomem to 'a (from
>> DriverFile<'a>), which I assume the compiler would reject due to =
invariance?
>=20
> Yes. A user VM can borrow &'a Mmu<'iomem>. The lifetime 'a bounds the =
borrow,
> while the invariant 'iomem stays unchanged. That's why Vm has separate =
borrow
> and resource lifetime parameters. The invariant parameter can e.g. be =
hidden
> existentially in the file-private data (or an abstraction for a =
collection of
> data associated with handles created by ioctls), as it is in Firmware.


Ok, no complaints from my side :)

Thanks a lot for the patches! I=E2=80=99ll have a look this week

=E2=80=94 Daniel=
