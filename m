Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418503;
	b=e2c52LJRV+DsAPd1JGgQJqQjjDjxXeGYi/HvIwA0s3ENpx8LXWQIkSW+KZERM9MIt8D7
	 jP03eoh4BoSFIS9H4vzqy6f8yLodxkJe/Ct0TwAjIZDFS8EX4Aj1Dea3+xrfrTqBJRguT
	 vuniPbV9VGPla1W5PvR5l42KIzscOTFD1hgfOumHXVN0F3xiHv25X4S3oh/WIr41Jv1Lr
	 yxvoh7ZdumUft7sKvqd3gOCUmSu8Ym+wByK16lKensr+LiLaEiQ0hb3i+uVC5KwDt/gJp
	 HgstvZLi6djzPw99goI3L57oRH/2NzrEfBRxLZ7uGkDdAx6z9/zmzJYlXYYDVabgrkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418503;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GZXEdWgyb1L5oZA+NjBYRtMa9pWW1UaRKH6KtZUKucE=;
	b=D2O4dfta+3RN5ASCPXaiqscL6LIMg4lWH5qzzhnTqHavSWFZU0pKQIPCDXlLiyiKspv2
	 UkO18bOIsb1OBPxwukMZVnWzNCTiBk4H/XBaSp+O7h4AEF2UP1RcbPuatlunTp6I7yw+t
	 aOS8ZPSYyR7d7iLMFvtt+YstoGsYNVTQUKkV3y9PyAT1Zzlg1USK/GR7PJv1EKFjMeNUV
	 +SwRdC/fuubhq6TCwuF8V3dsZOJu/SfBQMlUC61PIN46QbAB0u+QwuEYrfSb4hnjwmmDC
	 ekpaUrg7vC+D3+wprvXs4oN469Dm5LGcUBL/kr8hgFPjbJm825yteveXCjrrfDW0dOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNo0Y0Ur;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E605606A685;
	Wed, 16 Dec 2026 10:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNo0Y0Ur
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E8F71F01573;
	Wed, 16 Dec 2026 10:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418503;
	bh=GZXEdWgyb1L5oZA+NjBYRtMa9pWW1UaRKH6KtZUKucE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JNo0Y0UrbJbM9knuiQZloO43+EhQRNFGdOgZoqn3Oa+O29omMFFXCEsZG8AyKKh7+
	 Qnvi3KSQIQ8W1MrQmL0TRGl7qWs81vPNeD0l5B2KXVNVzd5bhDNtsINLlPwIuAxniI
	 tt4LqaBkBG20oIu+oI9sfxo5gd0qc5Es+pUX/hBWcL2ZRm1VWLiiP2DhxECq5b8xRX
	 ylhuNneJmsGJWbgVRMXlBkmA+GEDBfKtqP0ZC2bogaUmsmW25bq68ANuVLWdLZg/OZ
	 S759AapV47bjv575NyRn9oe7zZ5aXuW18FkNzXFzYZFYbUqt6D780BwHtqC6QfuPHf
	 murIH7cPn5zTg==
Date: Wed, 16 Dec 2026 11:54:59 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Albert Esteve <aesteve@redhat.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, Rob Herring <robh@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Igor Korotin <igor.korotin@linux.dev>, 
	rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, luca.ceresoli@bootlin.com
Subject: Re: [PATCH 4/7] rust: drm: add EDID abstraction
Message-ID: <ayJp7_LHLQteHGid@houat>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-4-6d6239c260c0@redhat.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
	protocol="application/pgp-signature"; boundary="lyhi4uzv6323eynb"
Content-Disposition: inline
In-Reply-To: <20261216-drm_bridge_bindings-v1-4-6d6239c260c0@redhat.com>


--lyhi4uzv6323eynb
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 4/7] rust: drm: add EDID abstraction
MIME-Version: 1.0

On Wed, Dec 16, 2026 at 09:44:22AM +0100, Albert Esteve wrote:
> Add a Rust abstraction for `struct drm_edid`, the kernel's
> wrapper around an EDID data blob.
>=20
> The `Edid` owns the underlying `struct drm_edid` and releases it
> via `drm_edid_free()` in `Drop`. Reading EDID data is supported
> over an I2C DDC adapter (`read_ddc()`), and through a custom
> transport implementing `EdidReadBlocks` trait (`read_custom()`).
> Additionally, `I2cAdapter::as_raw()` is made to `pub(create)` so
> it can be passed to the C side.
>=20
> This abstraction is needed by the DRM bridge abstractions added
> in the following patches.
>=20
> Signed-off-by: Albert Esteve <aesteve@redhat.com>
> ---
>  rust/bindings/bindings_helper.h |  1 +
>  rust/kernel/drm/edid.rs         | 96 +++++++++++++++++++++++++++++++++++=
++++++
>  rust/kernel/drm/mod.rs          |  1 +
>  rust/kernel/i2c.rs              |  2 +-
>  4 files changed, 99 insertions(+), 1 deletion(-)
>=20
> diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_hel=
per.h
> index 82e0806059bc..6e3a3044b909 100644
> --- a/rust/bindings/bindings_helper.h
> +++ b/rust/bindings/bindings_helper.h
> @@ -33,6 +33,7 @@
>  #include <drm/drm_connector.h>
>  #include <drm/drm_device.h>
>  #include <drm/drm_drv.h>
> +#include <drm/drm_edid.h>
>  #include <drm/drm_encoder.h>
>  #include <drm/drm_file.h>
>  #include <drm/drm_gem.h>
> diff --git a/rust/kernel/drm/edid.rs b/rust/kernel/drm/edid.rs
> new file mode 100644
> index 000000000000..d536f9d6a504
> --- /dev/null
> +++ b/rust/kernel/drm/edid.rs
> @@ -0,0 +1,96 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +//! DRM EDID abstraction.
> +//!
> +//! C header: [`include/drm/drm_edid.h`](srctree/include/drm/drm_edid.h)
> +
> +use crate::{
> +    bindings,
> +    drm::connector::Connector,
> +    error::Result,
> +    ffi::{c_int, c_uint, c_void},
> +    i2c,
> +};
> +use core::ptr::NonNull;
> +
> +/// Transport for reading EDID blocks, passed to [`Edid::read_custom`].
> +pub trait EdidReadBlocks {
> +    /// Reads `buf.len()` bytes from EDID `block` number `block` into `b=
uf`.
> +    fn read_block(&mut self, buf: &mut [u8], block: u32) -> Result;
> +}
> +
> +/// An EDID (`struct drm_edid`)
> +///
> +/// # Invariants
> +///
> +/// The inner pointer is always a valid, non-null pointer to an owned
> +/// `struct drm_edid`.
> +pub struct Edid(NonNull<bindings::drm_edid>);
> +
> +impl Edid {
> +    /// Creates an owned instance from a raw pointer returned by the C E=
DID
> +    /// API, taking over its ownership. Returns `None` if `ptr` is NULL.
> +    pub(crate) fn from_raw_owned(ptr: *const bindings::drm_edid) -> Opti=
on<Self> {
> +        NonNull::new(ptr.cast_mut()).map(Self)
> +    }
> +
> +    /// Read EDID using the given I2C adapter.
> +    ///
> +    /// The EDID may be overridden using debugfs override_edid or firmwa=
re EDID,
> +    /// in this priority order. Having either of them bypasses actual ED=
ID reads.
> +    pub fn read_ddc(connector: &Connector, ddc: &i2c::I2cAdapter) -> Opt=
ion<Self> {
> +        // SAFETY: `connector.as_raw()` and `ddc.as_raw()` are valid poi=
nters
> +        // by their type invariants. On success, ownership of the return=
ed
> +        // EDID is transferred to us; on failure, NULL is returned.
> +        let ptr =3D unsafe { bindings::drm_edid_read_ddc(connector.as_ra=
w(), ddc.as_raw()) };
> +        Self::from_raw_owned(ptr)
> +    }
> +
> +    /// When the I2C adapter connected to the DDC bus is hidden behind a=
 device that
> +    /// exposes a different interface to read EDID blocks this function =
can be used
> +    /// to get EDID data using a custom block read function.
> +    ///
> +    /// As in the general case the DDC bus is accessible by the kernel a=
t the I2C
> +    /// level, drivers must make all reasonable efforts to expose it as =
an I2C
> +    /// adapter instead of abusing this function.
> +    ///
> +    /// The EDID may be overridden using debugfs override_edid or firmwa=
re EDID,
> +    /// in this priority order. Having either of them bypasses actual ED=
ID reads.
> +    pub fn read_custom<R: EdidReadBlocks>(connector: &Connector, reader:=
 &mut R) -> Option<Self> {
> +        // SAFETY: `reader` is valid for the duration of the call.
> +        // `drm_edid_read_custom()` invokes `read_block` synchronously a=
nd
> +        // does not retain the context. Ownership of the returned EDID is
> +        // transferred to us on success.
> +        let ptr =3D unsafe {
> +            bindings::drm_edid_read_custom(
> +                connector.as_raw(),
> +                Some(read_block_trampoline::<R>),
> +                reader as *mut R as *mut c_void,
> +            )
> +        };
> +        Self::from_raw_owned(ptr)
> +    }

An i2c read can fail, so Result would probably be a better choice than
Option for both read functions?

> +}
> +
> +impl Drop for Edid {
> +    fn drop(&mut self) {
> +        // SAFETY: per the invariants, we own `self.0`.
> +        unsafe { bindings::drm_edid_free(self.0.as_ptr()) };
> +    }
> +}
> +
> +unsafe extern "C" fn read_block_trampoline<R: EdidReadBlocks>(
> +    ctx: *mut c_void,
> +    buf: *mut u8,
> +    block: c_uint,
> +    len: usize,
> +) -> c_int {
> +    // SAFETY: `ctx` is the `&mut R` we passed in, valid for this synchr=
onous
> +    // call; `buf` is writable for `len` bytes per the C contract.
> +    let reader =3D unsafe { &mut *(ctx as *mut R) };
> +    let slice =3D unsafe { core::slice::from_raw_parts_mut(buf, len) };
> +    match reader.read_block(slice, block) {
> +        Ok(()) =3D> 0,
> +        Err(e) =3D> e.to_errno(),
> +    }
> +}
> diff --git a/rust/kernel/drm/mod.rs b/rust/kernel/drm/mod.rs
> index 67d97915740b..954ae3c932f1 100644
> --- a/rust/kernel/drm/mod.rs
> +++ b/rust/kernel/drm/mod.rs
> @@ -5,6 +5,7 @@
>  pub mod connector;
>  pub mod device;
>  pub mod driver;
> +pub mod edid;
>  pub mod encoder;
>  pub mod file;
>  pub mod gem;
> diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
> index b4ff25c830fc..84bbbf71cd5d 100644
> --- a/rust/kernel/i2c.rs
> +++ b/rust/kernel/i2c.rs
> @@ -379,7 +379,7 @@ pub struct I2cAdapter<Ctx: device::DeviceContext =3D =
device::Normal>(
>  );
> =20
>  impl<Ctx: device::DeviceContext> I2cAdapter<Ctx> {
> -    fn as_raw(&self) -> *mut bindings::i2c_adapter {
> +    pub(crate) fn as_raw(&self) -> *mut bindings::i2c_adapter {
>          self.0.get()
>      }
>  }

This should probably be in its own patch

Maxime

--lyhi4uzv6323eynb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCayJt+QAKCRAnX84Zoj2+
dhiNAX9mQyOC0medVePQ1bPJERr/7dVjoJqgXuBBuUxJaO1lu8HjEBUBUK5afyef
BtCMEKIBf2sVxmQej0eguOyZPYNBjRWole3DyoEDjBp6L6N5YmdooZXmYm3xd5u1
c7og8d54Sw==
=Mo53
-----END PGP SIGNATURE-----

--lyhi4uzv6323eynb--
