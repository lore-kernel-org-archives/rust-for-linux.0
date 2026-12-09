Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830466;
	b=iOrwwWjLw7aQ5Shv8oj6iGHkNV0ugdtuddiREtjQO3E5jWjvft6zKHw6sKhbTMf00PUC
	 coFRHpV3JCnKN9PPF5o8mhEcYRK/+rB2qq36YHHrepOdJFuaFwq56yPY+lAc2w57gzzl2
	 9ZiPYLrgbfYgTbnURPuWSMEWQzY4o4CF74svbPafhVH/SFnboB3AMyzqWX8Ms+Mlz/ndV
	 rpXtfWjaSV7j6RXsWvmy6SAmbLXDZTTj5iCNx/dFAPXVbncG9uTfwUWehngYF59JWq5C4
	 AoMXPANRKeuecSYEngUyLrr6g1G0z3KL9IPZLMiRX5gcA8v4pHdK4jc1qhTThIIVTlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830466;
	h=Received:DKIM-Signature:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer;
	bh=UuYV4yddJtF9cK9Z/HooOdr1z29Ds9r3cYkEDCtDK2M=;
	b=xVk79A8+nqwcs6qH9iDOCiovro+cGIZJOrtWoaUf+Ule+SIlkSLjwLPtoDmlijo2LJ/2
	 QvpIR1V2l4dFTPpObMRxJ6JtI7aleWrA/OR+X7hUs7dygSs1OW7epku5hMC07IJj2BgcQ
	 BvVahlFANCZDRcVqvdke18HROC2Ag0H9rGbbRPMTChvEMtQ0MCcdIuzBWESciuT0+Tqdx
	 sekYzyYFNq+Norc8kKTAFKeUEkvPrkLuTSqXG4SGXZ2cKzZ6mP0BVJURVlupAMuIzDlop
	 00wzGksMunlB0mRk8BaHgG8qOkcSMsa8p8/96wykjLWLOGk2cPk/HHPP3qQJyvmApXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eiznl4bN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3527A606A31D;
	Wed,  9 Dec 2026 15:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eiznl4bN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 894771F0092B;
	Wed,  9 Dec 2026 15:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830465;
	bh=UuYV4yddJtF9cK9Z/HooOdr1z29Ds9r3cYkEDCtDK2M=;
	h=Subject:From:In-Reply-To:Date:Cc:References:To;
	b=Eiznl4bNMFXgl8IywUinckwixakZ6IDobM20Zti0kcwGwenWPCb3qrK6VeeDIIDIA
	 hbik4BaCx39ZBhAgJlthN2mUzotf7QiCFDiVu5lae90J6n/wHRL3i8BV6ziB8DhOzw
	 W3VJcm3ToRBIL1wU3jWu6uf4/KOAmXRS6FZcwtA+dCNUId3PqLydl9bbhH1Pp4TM0g
	 lKsGGkFWuzX1XsnUl0aSHH3+JHGpt4z3wuMXrEl5WGnwzZPe5mGitLvoKsYFo/Uwbr
	 uTi4Zm+687tUQMZ9+pjje5PgohqjjxpeYMOXb5Re//mwM+OFJu56YiJ1777XZW40Y7
	 +NnikHvhirPgg==
Received: from smtpclient.apple (localhost [127.0.0.1])
	by Daniels-MacBook-Air-2.local (Postfix) with ESMTP id C6B006976E95;
	Wed,  9 Dec 2026 12:34:22 -0300 (-03)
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
Subject: Re: [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
From: Daniel Almeida <daniel.almeida@kernel.org>
In-Reply-To: <bdcd1d986e007a67.1796804438@smtp.migadu.com>
Date: Wed, 9 Dec 2026 12:34:16 -0300
Cc: Danilo Krummrich <dakr@kernel.org>,
 Deborah Brouwer <deborah.brouwer@collabora.com>,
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
Message-Id: <BFF57EDD-D5E3-4426-B58E-EC97A9CC2546@kernel.org>
References: <20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev>
 <1103933C-C9A7-48C8-8890-449313716EB5@collabora.com>
 <bdcd1d986e007a67.1796804438@smtp.migadu.com>
To: Alvin Sun <alvin.sun@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi Alvin,

> On 9 Dec 2026, at 05:20, Alvin Sun <alvin.sun@linux.dev> wrote:
>=20
> On Mon, 2026-11-23 at 19:25 -0300, Daniel Almeida wrote:
>> Alvin, can we have your thoughts on this [0]?
>>=20
>> See my reply, which is directly applicable to your patchset [1].
>>=20
>> =E2=80=94 Daniel
>>=20
>> [0] =
https://lore.kernel.org/rust-for-linux/084F476A-BD3F-4FAA-B47C-E875B542AA1=
B@collabora.com/T/#m14abaa8f4cffe0475a8ee9c1387d61c077ff7533
>> [1] =
https://lore.kernel.org/rust-for-linux/084F476A-BD3F-4FAA-B47C-E875B542AA1=
B@collabora.com/
>>=20
>=20
> Hi Daniel,
>=20
> I rebased the series onto drm-rust-next and it no longer builds. The =
DRM file
> private data can't store a Vm anymore: Vm now has a second lifetime, =
the
> MMU's resource lifetime ('iomem). It is an existential lifetime only
> reachable through with_mmu(), so it can't be named in the pool's =
element
> type.
>=20
> Danilo, you said the pool "can (and should) stay in the drm::File =
private
> data". What did you have in mind?
>=20
> Best regards,
> Alvin
>=20
>=20


What we discussed in the last meeting was to have Groups and VMs owned =
by the
registration data, and store indices in the file data. A user could then =
use
the index to retrieve a borrow to the vm from the registration. This =
shape fits
tyr better, since our per-CSG scheduler will later have to borrow groups =
and
this gets complicated if groups are owned by the file. Same reasoning =
for VMs.

I expect only patches 4 and 7 to change. Note that Danilo is also =
working on a
SrcuTable abstraction that could be useful in the future, for a separate =
patch
series. You can pick up the tyr conversion later, if you want.


-- Daniel

