Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843037;
	b=KEzShZ3TmHNK5gyJjAM7uSEmorRPi0bb5gONVemkaG0KvfixbTG5tnYQWgSFeGT1CRq1
	 tS6H3ay0yIY/ktWAj58h2OrxP/ENoytpOhnCn9CzBmbNv060S9Nv4nILXN7jiY6QaQAYw
	 h+qEjJYxW5Osp36Ho/4e12jLWrNkl15R33/KkTHusxJOUySYbCQn7oDdxbYcUV6NpcsMJ
	 +G6MuLdRfmbGC70HolXWbdL8ke1ticXZQ9/iN7Lr4AXY/M23sb725bP+0IrXvxKzDiav2
	 iFGI2DAvzHuI0LM+OpOxAl4zkq0fiijEJEDAczlMFJcix8C4tkdfSm/Soh4fp4fpAZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843037;
	h=Received:DKIM-Signature:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer;
	bh=hzRm1hMVV8wJLdk69zMB+DbrVRPhxwyO3faTtIpMrLU=;
	b=T25FFy8bNN6VOlRoy+v3ou9wGKMJGX+5wRVQ6rQSHi7OEgok4RJN21ytPasFp+vVnWPu
	 Y5aRVBTIFfBv4IPiSfkc2ecrzFTLX/nmGmKpRHP1fjlkWWeN5P1OUf6P1zCDKm1EuwYA3
	 HYTAgAmyd5gDRm4+uY7TqRDU1trMirl5xDErmKB+ZFHctBbnrrpTTU2dKKRavo2HLrKTQ
	 YMJc/YM5n+E2iK1ivJM+AAnacZ7R104wzFTZqmYIbolhcvKyaue18i0QxIOg/whdwl8Ol
	 iSQw4Tsvb+DXiKSXo/SRYnnNUHjLl2T//4yOtWxZqMdbSEIc+Pw94jYRW7pidu0Mdew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYZusARu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5B7606A33E;
	Wed,  9 Dec 2026 19:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYZusARu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751481F0092B;
	Wed,  9 Dec 2026 19:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843036;
	bh=hzRm1hMVV8wJLdk69zMB+DbrVRPhxwyO3faTtIpMrLU=;
	h=Subject:From:In-Reply-To:Date:Cc:References:To;
	b=lYZusARuUguLNkZSyBaZ0PvHRHXBkzG/OdtJsa78tESNBC/iR9oPtGgEWpW+vd76a
	 Y7gcsfcyr+NoIDWeaE3R9ip0WMNLgBJ0K31r+tcaqbvkLTKkpiEMEbGBuHCiT9976D
	 erbK3v5PMZCPO+Sm/uKmJ1Y2KssDTuLYRTGHbd5fmRhub6I9DMA7B+sYADeptKhufv
	 tHDIxspWo3cZsnK4yuah/xdw9Bu8Ng5gCWFdsHjxrySSfRzp+AJlq4BboZeY/fsW/A
	 ZZb8lVfa/T8qrkgN9vTQXKhjjMltvDq4Qqe6nlkkl5ZcRMjBUdGQgRBpLgqXbqMgAW
	 1cqMS3I5tXPBw==
Received: from smtpclient.apple (localhost [127.0.0.1])
	by Daniels-MacBook-Air-2.local (Postfix) with ESMTP id 3C19D697EFEF;
	Wed,  9 Dec 2026 16:03:54 -0300 (-03)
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
Subject: Re: [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
From: Daniel Almeida <daniel.almeida@kernel.org>
In-Reply-To: <axmhwE-xiVI4ZrBi@um790>
Date: Wed, 9 Dec 2026 16:03:44 -0300
Cc: Danilo Krummrich <dakr@kernel.org>,
 Alvin Sun <alvin.sun@linux.dev>,
 Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Lyude Paul <lyude@redhat.com>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Johan Hovold <johan@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>,
 Ke Sun <sunke@kylinos.cn>,
 rust-for-linux@vger.kernel.org,
 dri-devel@lists.freedesktop.org,
 driver-core@lists.linux.dev
Content-Transfer-Encoding: quoted-printable
Message-Id: <9ADC30BE-C02C-4D26-9372-E3918E116B3A@kernel.org>
References: <20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev>
 <1103933C-C9A7-48C8-8890-449313716EB5@collabora.com>
 <bdcd1d986e007a67.1796804438@smtp.migadu.com>
 <DNGC4PLQMI18.39JYY9M09JURO@kernel.org> <axmhwE-xiVI4ZrBi@um790>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On 9 Dec 2026, at 15:45, Deborah Brouwer =
<deborah.brouwer@collabora.com> wrote:
>=20
> On Wed, Dec 09, 2026 at 05:16:15PM +0100, Danilo Krummrich wrote:
>> On Wed Dec 9, 2026 at 9:20 AM CET, Alvin Sun wrote:
>>> I rebased the series onto drm-rust-next and it no longer builds. The =
DRM file
>>> private data can't store a Vm anymore: Vm now has a second lifetime, =
the
>>> MMU's resource lifetime ('iomem). It is an existential lifetime only
>>> reachable through with_mmu(), so it can't be named in the pool's =
element
>>> type.
>>>=20
>>> Danilo, you said the pool "can (and should) stay in the drm::File =
private
>>> data". What did you have in mind?
>>=20
>> Yes, I think you are hitting a constraint in the DRM core code.
>> DriverFile::open() should receive Pin<&RegistrationData>, such that =
one can use
>> with_project_ref(); patch in [1].
>>=20
>=20
> Hi Danilo, thanks very much for your help with this.
> By exposing the registration data as pinned, it makes it much easier =
to adapt
> to the new self-referential design for TyrDrmRegistrationData as =
you've
> demonstrated with your branch for Alvin.
>=20
> Alvin, I tested Danilo's changes this morning and it is compiling and =
passing
> igt tests. So hopefully you can incorporate this into v8.
>=20
> Daniel, i'm not opposed to changing the ownership struct for groups =
and VMs,
> but let's not make Alvin's ioctl series depend on that ownership =
change.
> Let's do it as a follow up.
>=20

I was under the impression that the ownership change would be the only =
way to
solve this, but apparently I was mistaken.

No concerns from me for a follow up.

-- Daniel

