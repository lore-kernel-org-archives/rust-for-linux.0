Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248496;
	b=To/cuChHqUY2e5L844tmIYz4dMuYPnbWrT41hUh/2YjXFF+qAabt+O5px3FqSTuTm1eq
	 vOdmqpDcZLvMDZu2XwOn1LfTCOp/VRpuQZRF2EtEvrWnphRCFQVU6Gr5e+y7e/lbEJpT7
	 1V9IcD0W+PwccrHFLy+LHB3Nfetlsjk+f/kCLGU/FKMfpgEuwfqyYADAoZ0EcjReP4H+B
	 /nQop8Osa9TQG5GLKTZunNBF57tSQGV/DVPFg0y3NIfiJfl7BviWBReBvQulfRdjJL/pz
	 O0J4aVZ+inoFrjCf59e4y/Kmb0HPUr8A3oQsszSnWh/20fl+XfPjy65UFacLoZhoYXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248496;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8KbhQlCctCXxDv0NDIsxqKxDVwA5fmKylUgARPZUvzA=;
	b=vllyKJlhNrcviWSYLX4Rwn50QhWqkoqmlNO6hC9OsltZysCnegCIDqSebVzjmT9gfQUU
	 y+m3KzC0PghBtzIlFambtvRHjBO7yCZd59LewzTpTrXf/CWpeJxo4VVRy6+jvQc/K7paL
	 bokdR9izFAcBP6SrzkEkeYShuTL56WAlIadvfSbxOuu/5jwZQgO6Ep4Sakk7RzmmQbnmW
	 nqXKUjIq5Hbt+rUaacDApJ6utvDtsmMZIO1pDj+q1ak+sGUUJiGmiAp/tx+rt0cf4cA74
	 hrYeS7TPLoMwsUbMIHKCC1f4iLU4J0iilUcXzTuvcwRqZA7mb3PKf3+8cS2m+8VLr6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YF4a8QUF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1211F60A381C;
	Wed,  2 Dec 2026 21:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YF4a8QUF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF681F02812;
	Wed,  2 Dec 2026 21:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248495;
	bh=8KbhQlCctCXxDv0NDIsxqKxDVwA5fmKylUgARPZUvzA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YF4a8QUFBzTrKaXdW3PwzXIVgbLQFOWB4fCcrPMQwzXEZXjt7JPQdg8IlEVFCxxO9
	 7w+Ynr7/NJD/BdlDLQdvJYTIwGCXXPat7ChzZw9BVKWZvjPUOufRPi6fIJGg/BW5jq
	 eKI6JmQncjResLAl8V3m37BQX1uiaxjcL5UBUpaC2UjAGbwUj+QRxsUTgqXvopQp9u
	 O35vgpp4AYhpc7nOeC53i3dRKoAtj3XeyexhH/m998CU0zv4biDh6H1vdWIatVcqV3
	 cEAHShvJ3cvBv4F0G3zlWTYuBCTtoyzdofvT/jd23DNjhQZJ8H3m5QQfpx0WsKHVue
	 LfqwhUT1aKWoQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 3DFDC198003A;
	Wed,  2 Dec 2026 16:54:53 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 16:54:53 -0500
X-ME-Sender: <xms:rJMQa-TGU-nB2m0fpTjzy0swDxU-fUGCmS9wjRHFHuiCdVxbOf624w>
    <xme:rJMQa7s9g7P2ek4t6muWGWO5PzPd6b1KSsBIRMMUyEk6yfTT8nUweTX2Derh_Fcrm
    1kBtimD9W1c28HqwQdlSClDrOFCcY-8RuWEhrLXwZuMVoSPHIsdFgc>
X-ME-Received: <xmr:rJMQazBUYYC1TOk-xlPMDgE-jBmy5GhmqMEkfIBhVszd_smVLuXe99ceT3JbIAyTAtod>
X-ME-Proxy-Cause: dmFkZTEK8S1rAz1y/t62U12VZ/TmwdPd1tzNWwYoOeyDkfFZ/qKVWEmIMpTfMt09zarEQA
    te/8c1F6Bas1ltvYNVUbAKKiPM6v7zv67hjm0+DYGZogq094bFXWHdA6JvbcABdK2KrNuP
    QF8CCF1zkqpqB8yI7j598W+xq20WIFl+Lb9eAxIvwEyps7cafHu7W5Oi0eiywxM1kZtcP2
    r4CZrNeFoweVaevhWf2Tht5n/xSDhplYnLKCecm1pPGtd74eFd6A8mV0Cbada/h9+Mmax4
    +7reXiC2ITTXZNdW0vwjhK8tS5de8/dwLEUCpSNeOMdQ1vujTMsIs7TyKWPWsJ4vtcaYaR
    vccRvjGCbA4OZ/OHgJw5I5PsXbKzrAWPrTCGul5RElp8i5ma8nZyEQCLlOLMfQII2ei2ra
    QkLX5GC55iT//8YGoOqLCiUBkGXqoDkivxX1TRIfF+5tltUbxH4jDLdbiUJcCJH69VhbvD
    h66UVShzt63sd5jGUPDzgTLNqZrnWVzWBAB2NVH6Ot8llE2QjPmjWo1IMt6bv5+Hgj1CIT
    Y3TCoOkD030aN8/QN+mz4AZ4xnki5g/CnxVoL0bO+wGbJysz8USLnVxcMGSNQODq4wjrx3
    y4IUBCwtNlz9F6wNJu1ahuXa+bX7YvGGU5RRi17u23aekqlD6W0X2AGfiC2A
X-ME-Proxy: <xmx:rZMQawdWN2wcNio4ykT-q0OzUS58lM8WCVysdTVVUQQcTuUYWwmnYQ>
    <xmx:rZMQazo9Pd3wyZ4q2HwL5RnnNKL_TfzY4BIjv-8OHTajOz7EJvxHsA>
    <xmx:rZMQa85lQxq-Q3OJwJP2dzjGqkQxhqWdz92KMqxIVZUHFZsKkGebQw>
    <xmx:rZMQazBhcFQQcJm_caWSolgg8r_NDzxF1t_mCX4Pwx3F4ym9UleXOg>
    <xmx:rZMQa-ZYPKCd-C_Iep3HdOlBwvlDGXonfgI9To4ESxLlnylSmEc3tLh8>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 16:54:49 -0500 (EST)
Message-ID: <f6a22ced-2505-49f7-935b-18cca1358df5@kernel.org>
Date: Wed, 2 Dec 2026 22:54:48 +0100
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] rust: io: convert to use `#[macro_export_scoped]`
To: Gary Guo <gary@garyguo.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Breno Leitao <leitao@debian.org>, Luis Chamberlain <mcgrof@kernel.org>,
 Russ Weight <russ.weight@linux.dev>, Lyude Paul <lyude@redhat.com>,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
 driver-core@lists.linux.dev
References: <20260811-macro_export_scoped-v1-0-e7782b102819@garyguo.net>
 <20260811-macro_export_scoped-v1-4-e7782b102819@garyguo.net>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <20260811-macro_export_scoped-v1-4-e7782b102819@garyguo.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 8/11/26 2:25 PM, Gary Guo wrote:
> Convert I/O macros that use `#[macro_export]` + `#[doc(hidden)]` trick to
> use the `#[macro_export_scoped]` macro.
> 
> Signed-off-by: Gary Guo <gary@garyguo.net>
Acked-by: Danilo Krummrich <dakr@kernel.org>
