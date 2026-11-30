Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080513;
	b=NEIx+uQUmul9f4LcJXEpIcToJjHqg4NEp/MBmx3DoSuL2QBMEld3abKWG8jFzH0m81Cs
	 oHpukv/AOQJ4IhHfkthurR9PiniDGq4D3PbfC5bDLF1tHFU+DU1PWBLCvsFblxsmNI29N
	 9lK+/XOdKxiiEIJjka8GuINVkcLZkJaFDNRVN5qY8f1IGcb+4Fzv7vONZL42+g7zesFPQ
	 WT6I/D/oSfqoESrwA4yg1SqiGCgDgx5yqwSXCerlU3wdXg9FvFeSXnPHsk5MdXrbgqHUj
	 VD4opYDJk/5JVbA6Vn8Bw+gUHtmyl7wT0LH2t9TTV42/SUMQRZfw3fRAavYKA5qBaow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080513;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:Cc:To:References:
	 In-Reply-To;
	bh=wHlKtRV+7HCI1lgGpy3RYkvN2v8/Ev3qLQFSgCQ6Yko=;
	b=gftbsR2qGJWEH0Q6fh4dwoqPMJ0TGbSgM6870EEa55SoeVpVWmdWeAOnzHRxJVMrmvk+
	 R5pa7qwRo4DP34Q8i0gZqxkxLq7NQH54RrMgR0SEx+xGEx1aEsTMHDZcomYNKgN7YzfSr
	 G+3qh2Z5nwuajgzfJff/ztESlDcf5wZN+rlHXpqK6uAjW3LASHSi0YniKfPrwpWtvkw8N
	 hRDUXIrsjVwFW27tRKD0hrSiXpwXIKIFftNaJk1ajBWtKbDo1OHsZ8vQ7qiHnjGu4QOTi
	 5YJUW8h16fXLObOmbcGb/tE3jpbsmVZjmtxYZL8rHDB/7H1euolTkijj+2PQPZ5oyIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJnUNwJ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C79606A325;
	Mon, 30 Nov 2026 23:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJnUNwJ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 287A61F000C1;
	Mon, 30 Nov 2026 23:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796080513;
	bh=wHlKtRV+7HCI1lgGpy3RYkvN2v8/Ev3qLQFSgCQ6Yko=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=dJnUNwJ3ioCqBopPvxrxt/q4NMT4oVtgvvazLVeoj1YfiWeK+OM4Bc1f4/xfnPzbh
	 bgsvqTww2U8RCO6vkR31+BH8KbXNF6fbQsuyg9lTU3ZzVxC82SByoTEe5q4EDy/kRq
	 e/jtpVVDJb1Fy7O4NFjlmkWSN9rdtCeI8Tg60nM05hdXBgtvVWsintm/xW1caVBeD9
	 8XEth1nI6UphamOc8l4vFtFVAtr1Bal+1oOtERHrLG14+8qOkJJbNgpfh8AIwBXFa/
	 9EHUiuu4IURl/uytf/XcWYqcpY3XHWzcCI4fHSPsxiExrk3jqOL7bXsMT8aZJBI10O
	 EwU+A1yO9QHuw==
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
Date: Tue, 01 Dec 2026 00:15:08 +0100
Message-Id: <DN8XEIW6QENV.2NPH2JKJNS4KY@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH 0/4] drm/tyr: use pin-init self-referential support
Cc: <aliceryhl@google.com>, <airlied@gmail.com>, <simona@ffwll.ch>,
 <lossin@kernel.org>, <gary@garyguo.net>, <ojeda@kernel.org>,
 <boqun@kernel.org>, <bjorn3_gh@protonmail.com>, <a.hindborg@kernel.org>,
 <tmgross@umich.edu>, <tamird@kernel.org>, <acourbot@nvidia.com>,
 <work@onurozkan.dev>, <dri-devel@lists.freedesktop.org>,
 <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: "Daniel Almeida" <daniel.almeida@collabora.com>
References: <20261118233727.3147222-1-dakr@kernel.org>
 <084F476A-BD3F-4FAA-B47C-E875B542AA1B@collabora.com>
 <DN2ZFO94BZMF.2XTCCKEUDLZSB@kernel.org>
 <BF029262-22D0-41EB-884B-8C64C6BAEBB8@collabora.com>
In-Reply-To: <BF029262-22D0-41EB-884B-8C64C6BAEBB8@collabora.com>

On Wed Nov 25, 2026 at 12:03 AM CET, Daniel Almeida wrote:
> You're saying this is possible under the code you're proposing? Because a=
t
> first glance this looks like a shortening of 'iomem to 'a (from
> DriverFile<'a>), which I assume the compiler would reject due to invarian=
ce?

Yes. A user VM can borrow &'a Mmu<'iomem>. The lifetime 'a bounds the borro=
w,
while the invariant 'iomem stays unchanged. That's why Vm has separate borr=
ow
and resource lifetime parameters. The invariant parameter can e.g. be hidde=
n
existentially in the file-private data (or an abstraction for a collection =
of
data associated with handles created by ioctls), as it is in Firmware.
