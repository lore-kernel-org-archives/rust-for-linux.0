Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934658;
	b=3nmSd5LSNL5uOa7g49yQMXxNTE0E7N6EnQLgS2Qq8pHLyHbusiKuK30f2j3bRoZ0cOFk
	 va4++7WGTLCux/QEo0ygEstAN9CNMgD7s7p3/S7R7iA8VozoSRY4/yCUzPFBOJZ3T5l2X
	 13UNvSpc/lEskWP7Abg5GQNkBB8aAwXY9wYFMDd81qsGs9qCPhw8dU9ckZgnnL3N+7E1p
	 KPeV9iHc+7sRq9to5tCwhW47A4/iEISQS3B+z3wJh36cG0PBNGhmompODJ10BKqgHvqbo
	 OOyJHzjOBF7EQrAT93Q92eMWeRpx8ujNWzZ+5lqKUfiekA7OSRc8QLlTEyEDNcMF2rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934658;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=H0GfGVGFMQaJFGqEPQvWbC76ne3vf0G0cgLVeGbxOrM=;
	b=aoj5C4cOYvRV9ahAc/mGWv+MNgLEuSd1eXG5DgCjWzIpNwGC8+Atsj6UWzKZ0KVeTec8
	 JbKym3jMQVi5fKmjy3+SXrOOBO+01dB079oxdff5I9chgqMAW6MC6UwRVrnNHkZBwf73j
	 4bvwZJ9LQpydV8yykfu3uJ4XEJBBKp7IVOPiSpb7Dbk8Gr+XvWGsISQm8MQumweu5c1SD
	 DvNAtoJdAcYLh2FvLBWP2Poip97MKcRJq6/LhBFPLY4CYtjINoHHAF2TKgGVaMaaZWJdc
	 pC1OGIvXxrPLGsqv6LyRufUmj3uyXFQDlJCYb3clyGRB8aHSho22CdGr+9aFbktEM0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onurozkan.dev;
	spf=pass smtp.mailfrom=onurozkan.dev;
	dkim=pass header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b="SB8/3umG";
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B903606A31A
	for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 10:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B903606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=onurozkan.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onurozkan.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b=SB8/3umG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onurozkan.dev;
	s=protonmail2; t=1797934655; x=1798193855;
	bh=H0GfGVGFMQaJFGqEPQvWbC76ne3vf0G0cgLVeGbxOrM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=SB8/3umGB7/3cwh7Ez2SX4fIRHrEnNlc/CGiUOD0GcXkYrHRYQ5x5mrwetPOp0oJ7
	 +PNSUZ1zRwMxNBAaMxU1SoOY8hY2uRGnC0EvukkTXx4sJJ92vDN5xvifltSKJ+NB3d
	 qAhcoQAwSd+u3gOkaEYjJowODmsSn/cBoIlYtOQYyrus3llYSuvfxov7WnCc2XMd8o
	 15ixmyYzfTMYoLHVsMIMiX3SNnBvZt+jE+xGY33gL/tG5djIiw6mL3EWtIiULBep/Q
	 VAo8oDWpfnqbzRkGJclycYHnMPVdRCWjJsvv/IachJcOKFy11B8KDy0KrhfXNmUYYL
	 Sd0zebJuUgbyA==
X-Pm-Submission-Id: 4jtrfL2tGlz2SchF
From: =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
To: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Cc: dakr@kernel.org,
	aliceryhl@google.com,
	daniel.almeida@collabora.com,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	tamird@kernel.org,
	acourbot@nvidia.com,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] rust: io: restrict resource request flags
Date: Tue, 22 Dec 2026 13:17:24 +0300
Message-ID: <20261222101729.161665-1-work@onurozkan.dev>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261222063310.614883-1-georgeandrout13@gmail.com>
References: <20261222063310.614883-1-georgeandrout13@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 22 Dec 2026 01:33:10 -0500=0D
Georgios Androutsopoulos <georgeandrout13@gmail.com> wrote:=0D
=0D
> Resource::request_region() passes arbitrary resource flags to=0D
> __request_region(). This allows safe Rust code to incorrectly mark=0D
> non-RAM resources as System RAM.=0D
> =0D
> Consequently, memremap() can return an invalid direct-map address.=0D
> =0D
> Mask out flags other than IORESOURCE_MUXED and IORESOURCE_EXCLUSIVE=0D
> to prevent callers from overriding the resource type.=0D
> =0D
> Fixes: 493fc33ec252 ("rust: io: add resource abstraction")=0D
> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>=0D
> ---=0D
>  rust/kernel/io/resource.rs | 8 +++++++-=0D
>  1 file changed, 7 insertions(+), 1 deletion(-)=0D
> =0D
> diff --git a/rust/kernel/io/resource.rs b/rust/kernel/io/resource.rs=0D
> index 29771355cfce..78ead20bb06a 100644=0D
> --- a/rust/kernel/io/resource.rs=0D
> +++ b/rust/kernel/io/resource.rs=0D
> @@ -98,6 +98,9 @@ impl Resource {=0D
>      /// Exclusive access will be given and the region will be marked as =
busy.=0D
>      /// Further calls to [`Self::request_region`] will return [`None`] i=
f=0D
>      /// the region, or a part of it, is already in use.=0D
> +    ///=0D
> +    /// Only `IORESOURCE_MUXED` and `IORESOURCE_EXCLUSIVE` are used.=0D
> +    /// All other flags are ignored, and the resource type is inherited =
from the parent.=0D
>      pub fn request_region(=0D
>          &self,=0D
>          start: PhysAddr,=0D
> @@ -105,6 +108,9 @@ pub fn request_region(=0D
>          name: CString,=0D
>          flags: Flags,=0D
>      ) -> Option<Region> {=0D
> +        let flags =3D flags.0=0D
> +            & (bindings::IORESOURCE_MUXED | bindings::IORESOURCE_EXCLUSI=
VE) as c_ulong;=0D
=0D
Can you use Flags instead of the raw bindings here? I think you would just =
need=0D
to add Flags::IORESOURCE_EXCLUSIVE.=0D
=0D
- Onur=0D
=0D
> +=0D
>          // SAFETY:=0D
>          // - Safe as per the invariant of `Resource`.=0D
>          // - `__request_region` will store a reference to the name, but =
that is=0D
> @@ -116,7 +122,7 @@ pub fn request_region(=0D
>                  start,=0D
>                  size.into_raw(),=0D
>                  name.as_char_ptr(),=0D
> -                flags.0 as c_int,=0D
> +                flags as c_int,=0D
>              )=0D
>          };=0D
>  =0D
> -- =0D
> 2.47.3=0D
> =0D
