Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858325;
	b=nYH+JkdE3YjiwgGZTDpcQt9kc8tVcWV97kQWqIRkMd0BZGa4a+TNgL9SeMMRyfpFTNZa
	 n9y1uFciax1sBHx5psxFEc2VVJZOJrpd7r6zcm3FQBFrmsrdcVOSw1iUIIU2L+E6rZIKw
	 O+I54TFs498KeMBnlK3W0Ez3NlkXlov5WOs7uAQoITQ+C0U3ztECE/Me4hDJPIrGMDFb4
	 VSkI6SWGk4ymdr+wdblVTN4ovYoVqGlolmxFF0wN2bGi06oq9w0Pz28ZBwNIUcdPdIAdq
	 TLknsaRzdR6N7BUkkzLPNEV/5LP2XCr1UErMWVK5+BBHVYLLEy2KUq45crsCgQidtKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858325;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=r80MQB0pwzA+xI7amE+Ifc5uHVQDwu+JPSvg8Fk/QDU=;
	b=eXAlP6vq9x6RzPRjb294Vtl/n/beaUrmgKl/use4jUL304kfTU7ntHocRjUTqFrIzbfN
	 CHc2gxoAN+Lhg77j+XydsbVMudCbvDBDSapRd9dvRAYTPuskxJATH6ArJJ7qoztPJSx3l
	 dslK7gd0Toa3dT3SwbphQeiNDyDN7cec7D09ExSaY2eXdUfSwxQC+AdnU82U5UsDDwp2O
	 hh2yB/AFdo5XYevuJuJePyZDH9XeFX6Sfe5HcMz5qN7eHL+9jRtPOI+G5A+WgCkfTpM7q
	 8z1TkXiDY8c8gzcjAtTGVT5/0iKj6VNFR8YoEFD90PkIg0GQoaJ0rSh1xyuaEHxgKtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKwwWmRq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B849606A31D;
	Wed,  9 Dec 2026 23:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKwwWmRq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 899971F0092B;
	Wed,  9 Dec 2026 23:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858324;
	bh=r80MQB0pwzA+xI7amE+Ifc5uHVQDwu+JPSvg8Fk/QDU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QKwwWmRq0IZYHOoSDayKjG7HOZE4pDCRiQfHuG3sOQqz5WC14nfIaW6UGwE0n4HN2
	 OsfOp+ryvIckKnjrjR9JLdnZhY9YVgfyW7YPoRdjqXAznkFfQy5NoqHaSjOIC6Qaou
	 RBx+vZ+Gz7sRGycrrxLBODdzSMElgfNuxpTuds8QZjpuUzuMdnprw5MI24o2kp9T93
	 6fI7QGQrccZR92l3wy1+36Tfo75m0uSW5DrX1HWOcagdKR4V7DDxbhtgBe3oa4Cv/g
	 LjzVPLdGwSWVjBmc2z6wbzvQfj+XSRzyvcu5bMngTX2ZcGUas/m+LTnBBNRCmc70KG
	 NC1l4Ou2rClvQ==
From: Mark Brown <broonie@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Liam Girdwood <lgirdwood@gmail.com>, 
 Daniel Almeida <daniel.almeida@kernel.org>
Cc: Jaemyung Lee <jaemyung.lee@samsung.com>, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261209-regulator-remove-devm-v1-1-2d9187c4ec2b@kernel.org>
References: <20261209-regulator-remove-devm-v1-1-2d9187c4ec2b@kernel.org>
Subject: Re: [PATCH] rust: regulator: remove devm_enable() and
 devm_enable_optional()
Message-Id: <179685598107.65207.16467935184292290210.b4-ty@b4>
Date: Wed, 09 Dec 2026 22:39:41 +0000
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1156; i=broonie@kernel.org;
 h=from:subject:message-id; bh=2c1Vl66/+9ow5Y2xCpvKEysjlV+NqMhdsmn8vWK+c4A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlH54/eNbi2jyts8fs3h06o1lbu7hZUKBtwSXl9RlPO
 N13ch2c21HKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJXAxi+M2u6GXydAJ366sU
 W4eDc/yytd+8v3x4373thTbXuIz2/J3F8D/jZ33+LVdFVsFdsvUHD3Fqx1g9X3NCSOrgTE313tJ
 78jwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 18:12:01 -0300, Daniel Almeida wrote:
> rust: regulator: remove devm_enable() and devm_enable_optional()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] rust: regulator: remove devm_enable() and devm_enable_optional()
      https://git.kernel.org/broonie/regulator/c/3d3591fe322f

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

