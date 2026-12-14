Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259660;
	b=gIZs9iQgr6JQgvtGPWSCFZJRNF644fzUwGY1l1qUMIM4vdhrRX7/upFxj3+UbT3cuUWY
	 VAqAuKshAKG869YMzDc/Vq/wr5yBSSTxFv0ootLjiZyNtspa63XqZg1P9A1FZw6fyFlx3
	 KT9DpAqAMBNhEr8Vja7obhyDK2HkOfCA/jPBbIB/lI3COzUMKSjoQxfc23T2zJpT4nm8W
	 rkhKxUD0O2Zw/nJvRwmSkPkuwPNfmo5dCYKyJw5Pa3qP0podlKaG8r9b9pPpwIdVYgHjC
	 DO23auYhhi/sbD/3OBu1Mndgu+lEyDskRtze8S/hlBzQxQyewLprKCxJVhhGfUXi0bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6u5FKOOWx5tYNzvWXYJNg6ikAmD8cTA2jb4nhQpzTs4=;
	b=Z6+zvP6HvzzamSP6WkXkMuZOhfWupPVAwGUE8pUsohbK/rFJ/Sh4wBzEwaVE9PKTJtFV
	 WphhFrQrE/UievCNaDimdDnzSbTXbfqFSgXB3uSkzTuO8rVYzLIZP1gvLClIyKPXXbC0B
	 QHJaG6Ab13KosoBxHsobEg/s8Xqp6/C6DSTKXHkY/Z7c/JNqxqz9LDB+VO0n3cRV0OvnT
	 3D0G+e8jPs12RfoW64x5n1Qfi0uEhTvpQ13CzzNfaFO9ywrCdWNEz1qiIksG9y74uVn3a
	 JSPCsnhZjEucafyaJV3f9qDGF5ZGpTyky3s4uTsWA4hbu343JzFX6w4B02whKvKFYfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGb0U7Ts;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2C1606A6A9;
	Mon, 14 Dec 2026 14:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGb0U7Ts
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 051AA1F01566;
	Mon, 14 Dec 2026 14:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259660;
	bh=6u5FKOOWx5tYNzvWXYJNg6ikAmD8cTA2jb4nhQpzTs4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=gGb0U7TsAS4ApecTCXi9A4R/ijm6tzCiPekbevhfSHzVmvTuzK2CbDluO4aYjMGrz
	 0C6d7sASAGOTel7unSXouNtF3FM4aApi0hCDS9ULm0E41Tt2z23eZ83+AIs+jNImKJ
	 6dPCNlVaBSwDoKPHHBbzjq0WoGo2/Io1P8iNeiEi+8jvTG/YvSwzKqbW7YNbFPd/OP
	 VliM4GRz0SWnM4qZVNnJZMnB1+zmgPkgRid3wt6cIuBL27lmOA0eoUCbQwY+Y7Spln
	 MOw5ATZbWStoulE1Pj66WlKEvNAc+XAkaxrqpBVz8enQbKzMHZZknuVPfy/eUJfeG2
	 A0XrRS7qdjiuQ==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo
 <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6rn?= Roy Baron
 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, Trevor
 Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, Daniel
 Almeida <daniel.almeida@collabora.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, Onur =?utf-8?Q?=C3=96zkan?=
 <work@onurozkan.dev>,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v5 0/2] rust: impl_flags: add convenience functions
In-Reply-To: <CANiq72nY67-QtPn-L9d=BLaVYvg+dS6fyV0btCjiad3LznukzQ@mail.gmail.com>
References: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
 <CANiq72nY67-QtPn-L9d=BLaVYvg+dS6fyV0btCjiad3LznukzQ@mail.gmail.com>
Date: Mon, 14 Dec 2026 15:47:25 +0100
Message-ID: <87v74vor5u.fsf@kernel.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Miguel Ojeda <miguel.ojeda.sandonis@gmail.com> writes:

> On Fri, Dec 11, 2026 at 1:09=E2=80=AFPM Andreas Hindborg <a.hindborg@kern=
el.org> wrote:
>>
>> Add a few convenience functions that make it easier to work with the
>> `impl_flags` module and C APIs.
>>
>> These conversion functions are useful when assigning flags to C structs =
in
>> Rust abstractions:
>>
>>   let mut lim: bindings::queue_limits =3D pin_init::zeroed();
>>
>>   if self.rotational {
>>       lim.features =3D Feature::Rotational.into();
>>   }
>>
>>   if self.write_cache {
>>       lim.features |=3D Feature::WriteCache;
>>   }
>>
>> Or when providing flags from C to Rust:
>>
>>   impl<T: Operations> RequestInner<T> {
>>       pub fn flags(&self) -> Flags {
>>           // SAFETY: By C API contract and type invariant, `cmd_flags` i=
s valid for read.
>>           let flags =3D unsafe { (*self.0.get()).cmd_flags & !((1 << bin=
dings::REQ_OP_BITS) - 1) };
>>           Flags::try_from(flags).expect("Request should have valid flags=
")
>>       }
>>   }
>>
>> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
>
> Applied to `rust-next` -- thanks everyone!
>
>     [ Used `?` instead of `unwrap()` in the example. - Miguel ]
>
> By the way, while reviewing this, an LLM pointed out that `all_bits()`
> (and thus other methods too) didn't behave as one may expect with
> `cfg`s in variants. My first impression would be to expect the macro
> to behave as if the line was manually removed from the `enum`.

That is unfortunate. Did the robot give you a solution suggestion? I'm
not sure parsing the `cfg` attributes is viable.

Best regards,
Andreas Hindborg



