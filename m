Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832982;
	b=gXsmadWvd3hpZgCr3U4/2Anyu9sXTzoBKtgjE6nXQUpp3mNAfuul+LH/gsGYjffVQFoG
	 fdhRXTzKFJvae6ZOWThT5TJmBkRUyWUuUdlZeSTjznBjsJSjKSM2CcCyP4VHdTDndKJ+w
	 jnFd3QiKk4U/ci91dmHjlk2Ljf6PIf+PCc1BbUF+4m3TTwNUe1teZ/lZ2ldQUVfbAnUB1
	 unnciORm/bqWki2yWmQge0QT0XlADjfwr9q1McgT0mrXKVPnYLU5gfHyahmqT+/4GUpH9
	 Kyopd4bEfbylj6Xl1m7qB8HmHdu7+pcnde0G3VkBHUMylHlOAds6n6RuiaNUsSVGXjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832982;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=C5tElYGkpQZbtPrrLkPRCUJCQH5DxjLpuQdOLYDwgkQ=;
	b=Vt54GBex1o5HM8lroaAAMELUDA/3m3br+aNyC4wZ+DgBIn+yKGxBylNOODSWTuqhkr5Y
	 ZE5F+4xfluXk1VPdD+Kaktt193CD8cBZbEBG8iIEm2OYz5YxPHtyBul9hlyOUS/2GZ8Hs
	 rir/LmPqp1zkWvK+7AU299l/DR3jRj8+JFoBxzJNU+QFm5J6RcXxn+ntaQ8ZORHLvdadt
	 eT87im7Jp5Eni2f/UYQfz+NxK6radbVC3Z9a8jQjBEq8S/wSX6ZXybTJT6u+FRHH/+JU0
	 eGN+APeYhyvh479U2JLF1OBWNxoaeO72tNY1geXf2PdVkomkGBhmSVpxtvKaHgxgUnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCol5HHj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8D4606A31D;
	Wed,  9 Dec 2026 16:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCol5HHj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34F7B1F00A11;
	Wed,  9 Dec 2026 16:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832981;
	bh=C5tElYGkpQZbtPrrLkPRCUJCQH5DxjLpuQdOLYDwgkQ=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=CCol5HHjSdCxbxZtgunGV8iVhSGdupH1DYaGWDYgYsppS4BJM6rF/U7x0DlogeVnF
	 41zWfOZGwKjB4f5P49zoV+D2kMQDUtxw8l8GXjxJBx+e1mjppOhWdeROzWGoOWl0Z0
	 IJQw5lAsJP8T4G2W1X6+nxvt3AGhDAtktRKddRcD4JwKs4DIV5tVEwRiKzDwGsx+Hi
	 66GAnvdxi0apem10a809S1/TybdfVCsui9s1x2D48YP/mbNV1irtDcI9BE8UB0uCkL
	 ybUFnoZ/ewzey/2ps9aSd8NPGX2BLTsrR9hJjPESLv7QyQEtCArX5mxlKkt/Kaho57
	 B3bxfOJbL1ZaQ==
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 17:16:15 +0100
Message-Id: <DNGC4PLQMI18.39JYY9M09JURO@kernel.org>
Subject: Re: [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
Cc: "Daniel Almeida" <daniel.almeida@collabora.com>, "Deborah Brouwer"
 <deborah.brouwer@collabora.com>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Lyude Paul"
 <lyude@redhat.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>, "Ke Sun" <sunke@kylinos.cn>,
 <rust-for-linux@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <driver-core@lists.linux.dev>
To: "Alvin Sun" <alvin.sun@linux.dev>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev>
 <1103933C-C9A7-48C8-8890-449313716EB5@collabora.com>
 <bdcd1d986e007a67.1796804438@smtp.migadu.com>
In-Reply-To: <bdcd1d986e007a67.1796804438@smtp.migadu.com>

On Wed Dec 9, 2026 at 9:20 AM CET, Alvin Sun wrote:
> I rebased the series onto drm-rust-next and it no longer builds. The DRM =
file
> private data can't store a Vm anymore: Vm now has a second lifetime, the
> MMU's resource lifetime ('iomem). It is an existential lifetime only
> reachable through with_mmu(), so it can't be named in the pool's element
> type.
>
> Danilo, you said the pool "can (and should) stay in the drm::File private
> data". What did you have in mind?

Yes, I think you are hitting a constraint in the DRM core code.
DriverFile::open() should receive Pin<&RegistrationData>, such that one can=
 use
with_project_ref(); patch in [1].

With this your code becomes:

	#[pin_data]
	pub(crate) struct TyrDrmFileData<'a> {
	    reg: &'a TyrDrmRegistrationData<'a>,
	    mmu: &'a Mmu<'a>,
	    #[pin]
	    vm_pool: VmPool<'a>,
	}

	impl<'a> drm::file::DriverFile<'a> for TyrDrmFileData<'a> {
	    type Driver =3D TyrDrmDriver;
=09
	    fn open(
	        _device: &TyrDrmDevice<Registered>,
	        reg_data: Pin<&'a TyrDrmRegistrationData<'a>>,
	    ) -> impl PinInit<Self, Error> {
	        // Project the fields together to preserve the relationship betwee=
n the MMU's resource
	        // lifetime and the registration's lifetime.
	        reg_data.with_project_ref(|registration| {
	            try_pin_init!(Self {
	                reg: reg_data.get_ref(),
	                mmu: registration.mmu.get_ref(),
	                vm_pool <- VmPool::new(registration.pdev.as_ref())?,
	            })
	        })
	    }
	}

Alternatively, this can also be

	#[pin_data]
	pub(crate) struct TyrDrmFileData<'a> {
	    reg: Pin<&'a TyrDrmRegistrationData<'a>>,
	    #[pin]
	    vm_pool: VmPool<'a>,
	}
=09
	impl<'a> drm::file::DriverFile<'a> for TyrDrmFileData<'a> {
	    type Driver =3D TyrDrmDriver;
=09
	    fn open(
	        _device: &TyrDrmDevice<Registered>,
	        reg_data: Pin<&'a TyrDrmRegistrationData<'a>>,
	    ) -> impl PinInit<Self, Error> {
	        try_pin_init!(Self {
	            reg: reg_data,
	            vm_pool <- VmPool::new(reg_data.pdev.as_ref())?,
	        })
	    }
	}

And then in vm_create() you can do the same thing.

	let ret: Result<u32, Error> =3D file.inner_with(|pfile| {
	    pfile.reg.with_project_ref(|registration| {
	        let vm =3D Arc::pin_init(
	            Vm::new_for_user(
	                pfile.reg.pdev.as_ref(),
	                ddev,
	                registration.mmu.get_ref(),
	                &pfile.reg.gpu_info,
	                UserVaRequest::from_uapi(vmcreate.user_va_range),
	                pfile.reg.coherent,
	            )?,
	            GFP_KERNEL,
	        )?;
	        let user_va_range =3D vm.layout.user.end;
	        let id =3D pfile.vm_pool.add(vm).map_err(|e| {
	            e.vm.kill();
	            e.error
	        })?;
	        vmcreate.user_va_range =3D user_va_range;
	        vmcreate.id =3D id;
=09
	        Ok(0)
	    })
	});

As Daniel mentioned in his reply, I'm also working on helpers that interact=
 with
a generalized collection type for objects managed through ioctls; this shou=
ld
simplify things a bit too.

You can find a (clanker assisted) rebase of your series in [2].

Thanks,
Danilo

[1] https://lore.kernel.org/dri-devel/20261209161032.1613851-1-dakr@kernel.=
org/
[2] https://gitlab.freedesktop.org/dakr/linux/-/tree/tyr-for-alvin
