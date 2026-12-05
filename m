Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796477838;
	b=pC2KdgK3sUSIagR1kKxIvwDDHy77shgacSjmqdEg1nJJYZybXj50jrBI43/jry/qDWyj
	 9+/RDXrn53FPQCQ8+xg5wT81OScskLg1/W17+feWPRi5hvg3YosIX4ZbV02MgKYYi3mIY
	 Kbi1/8PjHGJvAKz3u9Wp48alxWdYyuZ7y64wlspxaWTd/HkXiELv2dPhbBIGPgZjN0gSk
	 j43YRTrbvdvkmyQGMIuUEBqG+zwNh4JNHBOYHawgilJHlwpZEPfi+iWcrLD1g4/c1vDDC
	 e8LLJS7dO/1b1XVA9D6nbMuneZK4sRGSx1wR1rxl9ublS5BIlbxBIZR5jU1wCRGw+LA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477838;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-ZohoMailClient;
	bh=/juCD88uYeZjA9uHikXxovG3ss6XvhvG/zgcEJsIoEU=;
	b=5Mwu6aLIMF0ESnvVrd/IAKb92OafZFz9e2BpOhDv1pGxX7VbmQBGWZik71rAMI2FHj8b
	 u5qsziQkyN56b3Fj0DOY/lY/97Ks2RLy33SHJWxdK3A07p5913GLNM1L1bebdA2OEMV1P
	 DXRC8NEqx37I0h9P+IVOlylxHIH/6ybvv6ZN1mD/UkxChNqWtQBkrhRCuw7L4RfuOtzqu
	 M3jRpEw7OiwNdZHPEEePLH0QXZn9SJtZk/0OscJ25cCmCqtwpf/OmGJsuOHpggEgrJcLd
	 3HQs2srTrDOy3lKjSF73uoGa1pim3cLnzYn2NFqBgKHL+J8NpOQyAujdSA02nM4Z+VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Sqaxy0aV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31B3606A322;
	Sat,  5 Dec 2026 13:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A31B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Sqaxy0aV
ARC-Seal: i=1; a=rsa-sha256; t=1796477797; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=UEakCmUTYkPOhtRzvWOgBT2SIqiQNrNYru+H6pefKEOE++OYzyzQl2ktq5YNZV3kv6a506Yo9D1wOOWowur2Qh/OLlm5XM7j7pPi1gSmfYJgJ9+T38H+jmvo72a37b1QydeqwAHxc3R0bZ2wcIl/ENX5CZKF/fy1vCvbWEb5ovo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796477797; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=/juCD88uYeZjA9uHikXxovG3ss6XvhvG/zgcEJsIoEU=; 
	b=eaeQwgyB1JRYUOF5xzAukdJAuWyyPZk1qLmmA2KcW8SF4Zw6HMSC6uydHhFLyZFLueodZpMOY1M7bIYJPPJoF6HLNRI2IfCuKI4tf4EGMms91iiu/w4ULLt7rBbCKg857nxhT46+3r74rZbSi+xcAcXFyVAZObTFgtgR1Bsejrg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
	dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Sqaxy0aVDDCB6vlOqb0hpHJ0J4HVTbb8II1VGNoKo6tn7w/zdC+3FndGvIUq6NytyjRfcKTEIka8b8BxbHi3Tu3cseCptnTshQRW7qUgbTpwXOWjaq+goKUPbVB28fCoBf5clf8od7a7/IrgqxufI/OCS8nVrtlwA37ZF51bSvw=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=/juCD88uYeZjA9uHikXxovG3ss6XvhvG/zgcEJsIoEU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796477794387661.3615025590476;
	Sat, 5 Dec 2026 05:36:34 -0800 (PST)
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
Subject: Re: [PATCH v3 3/5] rust: drm: gem: shmem: Implement
 prime_import_sg_table callback
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <20261205133515.GA551683@robin.jannau.net>
Date: Sat, 5 Dec 2026 10:36:12 -0300
Cc: Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Sami Tolvanen <samitolvanen@google.com>,
 Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org,
 nova-gpu@lists.linux.dev,
 stable+noautosel@kernel.org,
 Deborah Brouwer <deborah.brouwer@collabora.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <793B21E1-F015-4E61-99DF-EA1005F7B5E6@collabora.com>
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-3-8ca393e83e20@jannau.net>
 <0FBD4F41-517B-4108-AC90-9D89F960AA5F@collabora.com>
 <20261205133515.GA551683@robin.jannau.net>
To: Janne Grunau <j@jannau.net>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External

>>>=20
>>>    /// The type used to manage memory for this driver.
>>> -    type Object: AllocImpl;
>>> +    type Object: AllocImpl<Driver =3D Self>;
>>=20
>> I think this should be its own, preceding patch, IMHO.
>>=20
>> This change is needed regardless. The problem only became apparent =
now with
>> imported buffers, but it is otherwise a pre-existing issue.
>=20
> I don't disagree but I forgot to split this off before I sent v4 out.
> I don't think it justifies a respin. We're very close to -rc6 and I'd
> like to see this in the pull request for v7.5.
>=20
> Janne

No concerns from my side

Cheers,
=E2=80=94 Daniel=
