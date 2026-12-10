Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918361;
	b=RSg5mmF/PoDP345IGZkVoyHCvf823NJvvKqwxMytzmlioAFbYyPlPAGjKPb3t81mmrzG
	 EotOJEH0Jgd7OwTk7yXLXYR8IUBEpMBUvUrKPFjEeh3VBvUGIwVr/Y61nIMh2LoTmt8L5
	 bKQtdjss2Os4D8y80I5I9S/Xc1ZzRT0oOU7hQ/JD9dUlgHp8k2ALS/UAUVgkFv5O05TGb
	 573i1eDwflV0znKIz/T9JMYcJeZeYiYX/Oqs3wfXdo6YZrZLZlp7GcBXSjDvC9VddHlbk
	 sdskUzWEPTLYmwFzChhsN4vgSfHVUV72ueROgxmg6hvuSSsZNx2Bv7JHFdFgnObA/SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918361;
	h=Received:DKIM-Signature:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer;
	bh=oW+ZUjV03JGvOEROxBjvDjhIy3i+r5vwnWMwReUkw1o=;
	b=DIPeP/ppN7nvYOOfte4rzq4zVTdMxqWDJyCWrOyMLpRqZ6AAegKc7ohQa0EW33fxoBBI
	 tbragfliKyxOrySTOMVl7l2boKqZw3xmyJOGHm/upxaTRo8ix3J1rkMOyOBplOqMY3+2h
	 WXSvxc4NpaK1hXfwNTyivLhouVe/LJHjRgR1NSwMTOV1wCRLAh9HjFBpoDtFHgPGvXmNq
	 957S0i581EO4ILwfvmNwxSE+tofNeNZ9zeV2OEKpZBqYYYAPy9Igd0HEBkhFgo3VVgu1d
	 gQ+Qem7EI1DCnBoWib9fbF81dp+ftulH8ZGzNbMTXkfb6sxy244kd62BoNWMmXk5T0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDaDB5gn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF80606A327;
	Thu, 10 Dec 2026 15:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDaDB5gn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 594471F00936;
	Thu, 10 Dec 2026 15:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918360;
	bh=oW+ZUjV03JGvOEROxBjvDjhIy3i+r5vwnWMwReUkw1o=;
	h=Subject:From:In-Reply-To:Date:Cc:References:To;
	b=NDaDB5gnbIZY+mswty7mf3jSXUQtKyZpflHYX7TJqu9Ps0v9hS3Smj0DdAG33Dgy3
	 Wjig9M+K58eneSG5TtuEbJMRnIWmS+556VYGgGrTmEUOTcwb4CpZ3DNewepzLWHewW
	 9eMV9F5GopBHWR+WFGAmpQLyCEEfsIiaQlvL3oWjjCDxXgTFdv5yR9Oy/vreKDofK/
	 8kjBwPY9VwhWx93oVyKXdq1FzhaAxwTDeQrrJTFDsUUFpKF31WyXte/AP0D2M1R8g+
	 usXg1angLKoMcwtWwVefr6v16TZZfB9IZux5MVh6w99S88C9SrCzNwITpB+CirBGTn
	 fxobnC6icBxyg==
Received: from smtpclient.apple (localhost [127.0.0.1])
	by Daniels-MacBook-Air-2.local (Postfix) with ESMTP id DE2FC69A0458;
	Thu, 10 Dec 2026 12:59:17 -0300 (-03)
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
Subject: Re: [PATCH] rust: drm: expose pinned registration data
From: Daniel Almeida <daniel.almeida@kernel.org>
In-Reply-To: <20261209161032.1613851-1-dakr@kernel.org>
Date: Thu, 10 Dec 2026 12:59:07 -0300
Cc: aliceryhl@google.com,
 airlied@gmail.com,
 simona@ffwll.ch,
 ojeda@kernel.org,
 boqun@kernel.org,
 gary@garyguo.net,
 bjorn3_gh@protonmail.com,
 lossin@kernel.org,
 a.hindborg@kernel.org,
 tmgross@umich.edu,
 tamird@kernel.org,
 acourbot@nvidia.com,
 work@onurozkan.dev,
 alvin.sun@linux.dev,
 nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <257C3E28-E247-4E66-AD03-81F4D7990561@kernel.org>
References: <20261209161032.1613851-1-dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
