Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796532168;
	b=gfxkgdU0QT4QkeXvs/4536NgGgXg6DPGJeWN+SqYemei1YAiPwp0Zzf2bvI7+nh4MHff
	 FoC1/pKxpxdggQB/nR0P/8/9ZH5PHPEBp1jnhNDnwnWaHeT6WP0ARm8crKfsb1V9u+VHA
	 T0G66FW2812aX6kQm1rsU8LZHt7l2SKHq01nnA/d+ZWu3B4b6kfKEeBC2plnhr9i+5fgP
	 QpWbXctTaBfehPbqcojQxD/zGKJjsm7kSWKG1B7Iaq4NUjEAsSHFbjozVOC2PaH3aYWGP
	 LuIsQM50yYv2be5s0Nacnnhm4BsCb1FH6R0dk2SSJ+quI5kPd/1nUBoZPgUDUA46iEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+f/1ykLLaUtVeK+ArcAtOcz+BDCFi2A5nWRPplAn7Rg=;
	b=iN15jbFr9BFa7rtZc96+g1uAJkKB8iPF4AEhDPXRiwY9wqoTK4/epcIuoOLBrv/OQT2I
	 lB1AuhUM+encCmxEj5BHctgxBdqupvbSrZB0MroQ4qVK4cJUQtN+f3z7iHWU+KNiZgDC2
	 ZUQeRiXWDolVRjC60gwgHNxUpjnASa0yprr1qO67OWy0mn3CbgTIXg/X0aTFpbO34Fa3H
	 huz6WAzxtTeGjio19/nO0u+xekwang0NMYA10Y4gM6D3TRZIBAOVRJ8pd9aXIMB6cu5cN
	 pgSzYYy3pfd2356eq5Di5oMvKmd/gf66i3QJYEpunox6kTFjUV9cICY1+QvlCFVPfrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIUzYDDM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29F8606A31F
	for <rust-for-linux@vger.kernel.org>; Sun,  6 Dec 2026 04:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A29F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIUzYDDM
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-57148b8ec14so996267b6e.3
        for <rust-for-linux@vger.kernel.org>; Sat, 05 Dec 2026 20:42:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796532166; cv=none;
        d=google.com; s=arc-20260327;
        b=lneuK5qBN2BZgxztDUYewpl9VKlGTXME8IGUG+aS9yPjuDAQLD21Dt7JHx7WYaFP17
         OX8w7AEX3jnwSsivliWxI4WWB70Z58AbIDa8BIRJlSi5OODF8k0ifJvoOtWlTELOL7KC
         EcuNvb5T1RoagCiPWBRWNza8/UZVjiWOkDg4ta2BY3RyYQmyIBuFvm4WvA9kKd9n5l5m
         X28kesNxjsRxm1Q4+dKUIaxcydsWVFYp4jChncsYwT1HdUNOGCwlQhrMvhznF/HHhymX
         3AfqsY80EKmwJ0OaEao4m/dRdYfXTT71rCBIyek2XG2Mu+OjAlnl0h+Tm4dVxPKOHAO8
         iyzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+f/1ykLLaUtVeK+ArcAtOcz+BDCFi2A5nWRPplAn7Rg=;
        fh=8aT4nw3X4yBvW2CztQ2LY/TuvnxQg2Tcmo84ZamfMgk=;
        b=ZQd7R0b+vFPLM8uy3FPVyUjEKkacpcGhpq4NOdWOP6yy7Hq0FndIbajW1JFCQwWz8y
         wQWy/RkDGXjO4PJ+epmtHgGFpDQ7CCtcWLakBjIgTbtm0GwncPjRMY4F+L/MB2/in8iD
         NOWCO+x2LfxHWxbRIhaLz1hd5uHiqapfe+GrtjYHvLVvIwErQQUpHFNaf3w5FfZ6JEVO
         cEjbwrKQJVKYasuU0d8u4a2M65BzN6LCEZMyqGziJiKJKlMzGdsBTrk9dxcn/lECAQrN
         ekfxZmcBCI7vmKMtTHLA9zBNwWZpnNywOgb4d+kOJe/synkXtTs/koKlfFM8na/8SCww
         HG2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796532166; x=1797136966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+f/1ykLLaUtVeK+ArcAtOcz+BDCFi2A5nWRPplAn7Rg=;
        b=XIUzYDDMW7gKOArn+Me8cfNXB2nCQWtx7tgY1Gwk08dSuQt0VrpnWKXJrfHmfbo6nE
         GkcOhj1hDuY3kXf3lEoo28OCNz0YR/gUSxxrMS8OFWn/pginzeB7kcRAYe1iaOz0biY4
         FVMpROPHL9mZ484AQ+rg+DrWTg7KrUp3UynflRJwmp4eAaCx0DR3cmJbYtvwQUNZch4e
         zbOErwrUbMWlMU0aYLKU/0pg8UQ/Ij846hjZTSvhWayP4Ip+E8dz/eHBw79zbhkgu5rT
         1bkmoW7YV7jBV0KmU9eGFDU6sgLc0QuZvLjIFmKPep8zKvjbPMKsYWojC+QPDlTMXirs
         QeTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532166; x=1797136966;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+f/1ykLLaUtVeK+ArcAtOcz+BDCFi2A5nWRPplAn7Rg=;
        b=x0Enc56eLaeJjOlvbCEgrtq/3liLSlzJlL1zjrndlwohaeWh7OqxHQIGj3ZJ2+Ns2A
         0+6lEm2JzwKVlX5s2gZWeRStP+4EA1gp8fnOxJOdC8KEsaslcyb/f3z8e7+I/MCgElgR
         aY8OLiIUZOpID2VuR0ZYbs4e3K4yb4jV3Nje2hSzQqY8QdcYSqGlfGhkHDCEIh/hlfMg
         uBQl/t7oqfKlzdYX9d7WPKdFq17qKEwJGvXWgfD90aSfJ5ou6Yth65aguw+P1tEb+G+L
         ux1ULmb4SQ+B0oWhpto7bq1D7to1xCHVjmRGC+q9dqv4T8hSTYqoeo03WYOYXWnfadaX
         NTug==
X-Gm-Message-State: APuU4Z/SCkyn4yP7JaW0TtfUJkLUR513MDihvvkv9q21IXxsH45ckbnX
	VQg8LIhfT7ev6CtSv9eMajiKma0E2GmARO+K1jluumYrqDwGQJzd9QbVSDO88R8jsfwGZc9511c
	hWybIkPOkHt25XrThtRruH/2GW9xfYOw=
X-Gm-Gg: AZFdTZe6gno7kUhyvRiLd12pps6FvV14/qKQA3dQURgTR2W+4qoMgPJKlFSXVLPew9T
	R+lmKT9+0HaRh/TJYRgE8SA91YVl/zX4wvWATpi06IvEo16NH9k3ioqokGInhjIUL5qNlAkrRgr
	K9v3mG9Bv++/e9ZvSE3nGYWH2RTy+kqrYuwqOgM5bUNcO03dJ1poI4T78jzGg/5p0tI8gGqCshd
	sL1FS55371qaVqoozE8cWQuaVWBJTsH9vCbj5VRbwEuKd+mcr6PpG9hIbm5IDs5rJDsuhTCzVtk
	4vGbD566bZoRKmnY/G38jb9clcISN/m3I7ckSFFhV4n0+YhxIGIijPuPAqojdXnMGtua0sakbi+
	ZDf/xwBCNWWjfvvWx6g3wIvlYo9vrSKUxa58NETocMKpTlMWp5aMY9BOPx9PEwp+lOG96PQ6mIb
	JkzJQ6aPbvIVhdQMI=
X-Received: by 2002:a05:6808:4fe1:b0:572:48fd:bdb7 with SMTP id
 5614622812f47-57f203ec67amr7637519b6e.2.1796532166475; Sat, 05 Dec 2026
 20:42:46 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204034830.117532-1-michaelkongboming@gmail.com> <axQVXbwbR-U8aMIp@yury>
In-Reply-To: <axQVXbwbR-U8aMIp@yury>
From: Boming Kong <michaelkongboming@gmail.com>
Date: Sat, 5 Dec 2026 23:42:35 -0500
X-Gm-Features: Aa3M54ph6JcGOc6F5NnHvyb_jAbpg60k_peUokzkJdGQhjIdrE0PW3whyhuURl8
Message-ID: <CAPmuOwBgk9Nkvxw=oHfr9zXwzS3NWSNvSM6_5G-Q9Ji6w6D2uQ@mail.gmail.com>
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
To: Yury Norov <ynorov@nvidia.com>
Cc: rust-for-linux@vger.kernel.org, ojeda@kernel.org, acourbot@nvidia.com, 
	gary@garyguo.net, Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Yury Norov <yury.norov@gmail.com>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jakub Kicinski <kuba@kernel.org>, 
	Alex Deucher <alexander.deucher@amd.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Jens Axboe <axboe@kernel.dk>, nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(Resend due to html message)
> Unfortunately you ignored my comment in v1. Repeating it here.
>
> This is not overlap, this is embedding, and it should not require any
> annotation. If it's overlapping like
>
>           53:8    table_frame_sys =3D> Pfn;
>           32:0    table_frame_vid =3D> Pfn;
>
> then yes, it may need stricter rules.

Sorry for not addressing your comment from the v1 thread. I agree that
it is more reasonable to exempt embedding from the check, and will do
so in v3.

Regarding the choice between #[overlapping] and the #[overlaps: foo,
bar, baz] syntax you suggested in v1 thread, I'd prefer to keep the
simpler `#[overlapping]` for now. There's no place in the current
kernel tree that has real overlapping fields(the one in
mm/pagetable/ver2.rs is embedding), so I would keep the syntax simple
and extend it when a real need for it appears in future.

I will also add documentation in v3 documenting the difference between
embedding and overlapping.

Alexandre, Gary: please let me know if you disagree with exempting
embedding, otherwise I'll send v3 in a few days.

Regards,
Boming Kong

On Sat, Dec 5, 2026 at 12:59=E2=80=AFPM Yury Norov <ynorov@nvidia.com> wrot=
e:
>
> On Thu, Dec 03, 2026 at 10:48:27PM -0500, Boming Kong wrote:
> > This commit implemented compile-time bitfield! overlapping check to avo=
id
> > unintended overlaps between fields within a bitfield! and cause subtle
> > driver bug.
> >
> > This commit also introduce per-field #[allow_overlap] for user to
> > opt-out overlap checks.
> >
> > Updated nova-core's MMU ver2.rs PDE and PTE definition to adapt this ne=
w
> > function.
> >
> > As register! builds upon bitfield!, it inherits overlap checking withou=
t
> > requiring changes to it's own implementation
> >
> > Previous discussion: https://lore.kernel.org/rust-for-linux/20261130081=
359.158313-1-michaelkongboming@gmail.com/
> >
> > Signed-off-by: Boming Kong <michaelkongboming@gmail.com>
> > ---
> >
> > Changes in v2:
> > - Enable overlap checking by default.
> > - Introduce per-field #[allow_overlap]
> > - Update affected nova-core mmu v2 definitions and existing tests.
> > - Drop the separate register! patch, as register! now inherits
> >   overlap checking from bitfield!.
> >
> > Note: overlapping fields without #[allow_overlap] would fail to compile
> > as intended, but KUnit cannot reveal this case so I verified it
> > manually. Is this acceptable or are there any preferred ways to test
> > this scenario?
> >
> >  drivers/gpu/nova-core/mm/pagetable/ver2.rs |  2 ++
> >  rust/kernel/bitfield.rs                    | 38 ++++++++++++++++++++--
> >  2 files changed, 38 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/nova-core/mm/pagetable/ver2.rs b/drivers/gpu/n=
ova-core/mm/pagetable/ver2.rs
> > index d7169a0fcf..59f6f40c88 100644
> > --- a/drivers/gpu/nova-core/mm/pagetable/ver2.rs
> > +++ b/drivers/gpu/nova-core/mm/pagetable/ver2.rs
> > @@ -109,6 +109,7 @@ pub(in crate::mm) struct Pte(u64) {
> >          /// Atomic operations disabled.
> >          7:7     atomic_disable;
> >          /// Frame number for system memory.
> > +        #[allow_overlap]
> >          53:8    frame_number_sys =3D> Pfn;
> >          /// Frame number for video memory.
> >          32:8    frame_number_vid =3D> Pfn;
> > @@ -171,6 +172,7 @@ pub(in crate::mm) struct Pde(u64) {
> >          /// Disable Address Translation Services.
> >          5:5     no_ats;
> >          /// Table frame number for system memory.
> > +        #[allow_overlap]
> >          53:8    table_frame_sys =3D> Pfn;
> >          /// Table frame number for video memory.
> >          32:8    table_frame_vid =3D> Pfn;
>
> Unfortunately you ignored my comment in v1. Repeating it here.
>
> This is not overlap, this is embedding, and it should not require any
> annotation. If it's overlapping like
>
>            53:8    table_frame_sys =3D> Pfn;
>            32:0    table_frame_vid =3D> Pfn;
>
> then yes, it may need stricter rules.
>
> > diff --git a/rust/kernel/bitfield.rs b/rust/kernel/bitfield.rs
> > index 8d7d781753..fe67cfe9a4 100644
> > --- a/rust/kernel/bitfield.rs
> > +++ b/rust/kernel/bitfield.rs
> > @@ -359,7 +359,7 @@ unsafe impl $crate::mem::AsReprMut for $name {}
> >      // Definitions requiring knowledge of individual fields: private a=
nd public field accessors,
> >      // and `Debug` implementation.
> >      (@fields $vis:vis $name:ident $storage:ty {
> > -        $($(#[doc =3D $doc:expr])* $hi:literal:$lo:literal $field:iden=
t
> > +        $($(#[$attr:ident $(=3D $doc:expr)?])* $hi:literal:$lo:literal=
 $field:ident
> >              $(?=3D> $try_into_type:ty)?
> >              $(=3D> $into_type:ty)?
> >          ;
> > @@ -371,7 +371,7 @@ impl $name {
> >          $(
> >          $crate::bitfield!(@private_field_accessors $vis $name $storage=
 : $hi:$lo $field);
> >          $crate::bitfield!(
> > -            @public_field_accessors $(#[doc =3D $doc])* $vis $name $st=
orage : $hi:$lo $field
> > +            @public_field_accessors $($(#[doc =3D $doc])?)* $vis $name=
 $storage : $hi:$lo $field
> >              $(?=3D> $try_into_type)?
> >              $(=3D> $into_type)?
> >          );
> > @@ -379,6 +379,9 @@ impl $name {
> >          }
> >
> >          $crate::bitfield!(@debug $name { $($field;)* });
> > +        $crate::bitfield!(@lohi_chk $name $storage {
> > +            $($(#[$attr $(=3D $doc)?])* $field;)*
> > +        });
> >      };
> >
> >      // Private field accessors working with the exact `Bounded` type f=
or the field.
> > @@ -540,6 +543,35 @@ const fn [<__with_ $field>](
> >          );
> >      };
> >
> > +    (@allow_overlap doc =3D $doc:expr) =3D> { false };
> > +    (@allow_overlap allow_overlap) =3D> { true };
> > +
> > +    (@lohi_chk $name:ident $storage:ty {
> > +        $($(#[$attr:ident $(=3D $doc:expr)?])* $field:ident;)*
> > +    }) =3D> {
> > +        ::kernel::macros::paste!(
> > +        const _: () =3D {
> > +            let masks: &[$storage] =3D &[
> > +                $(if false $(|| $crate::bitfield!(@allow_overlap $attr=
 $(=3D $doc)?))* {
> > +                    0
> > +                } else {
> > +                    $name::[<$field:upper _MASK>]
> > +                }),*
> > +            ];
> > +            let err_msg: &[&str] =3D &[
> > +                $(concat!(stringify!($field), " overlaps a previous fi=
eld")),*
> > +            ];
> > +            let mut used: $storage =3D 0;
> > +            let mut i =3D 0;
> > +            while i < masks.len() {
> > +                ::core::assert!(used & masks[i] =3D=3D 0, "{}", err_ms=
g[i]);
> > +                used |=3D masks[i];
> > +                i +=3D 1;
> > +            }
> > +        };
> > +        );
> > +    };
> > +
> >      // `Debug` implementation.
> >      (@debug $name:ident { $($field:ident;)* }) =3D> {
> >          impl ::kernel::fmt::Debug for $name {
> > @@ -637,6 +669,7 @@ struct TestU64(u64) {
> >          struct TestU16(u16) {
> >              15:8      field_15_8;
> >              7:4       field_7_4; // Partial overlap with `field_5_4`.
> > +            #[allow_overlap]
> >              5:4       field_5_4 =3D> Priority;
> >              3:1       field_3_1;
> >              0:0       field_0;
> > @@ -645,6 +678,7 @@ struct TestU16(u16) {
> >
> >      bitfield! {
> >          struct TestU8(u8) {
> > +            #[allow_overlap]
> >              7:0       field_7_0; // Full byte overlap.
> >              7:4       field_7_4;
> >              3:2       field_3_2;
> > --
> > 2.56.1
